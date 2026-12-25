"""Probe video devices and build wf-recorder / ffmpeg commands."""

from __future__ import annotations

import subprocess

CORNER_MAP = {
    "tl": "{m}:{m}",
    "tr": "W-w-{m}:{m}",
    "bl": "{m}:H-h-{m}",
    "br": "W-w-{m}:H-h-{m}",
}
RES_MAP = {"720p": (1280, 720), "1080p": (1920, 1080)}
MODPROBE_HINT = (
    "sudo modprobe v4l2loopback devices=1 video_nr=10 "
    'card_label="Desktop Virtual Cam" exclusive_caps=1'
)


def probe_cam_mode(dev: str, want_small: bool) -> tuple[str, str]:
    """Pick (input_format, size) supported by the webcam."""
    try:
        out = subprocess.check_output(
            ["v4l2-ctl", "-d", dev, "--list-formats-ext"],
            text=True,
            stderr=subprocess.DEVNULL,
        )
    except (OSError, subprocess.CalledProcessError):
        return ("yuyv422", "640x480")
    fmt = "mjpeg" if "MJPG" in out else "yuyv422"
    size = "320x240" if (want_small and "320x240" in out) else "640x480"
    return (fmt, size)


def needs_ffmpeg(cfg: dict) -> bool:
    """Bypass ffmpeg when streaming raw 1080p desktop without cam or flip."""
    if cfg["capture"] == "kmsgrab" or cfg["backend"] == "gpu":
        return True
    return not (cfg["no_cam"] and cfg["mirror"] == "none" and cfg["res"] == "1080p")


def build_wf_cmd(cfg: dict, direct: bool) -> list[str]:
    """Build the wf-recorder command for pipe or direct v4l2 output."""
    cmd = ["wf-recorder", "-o", cfg["output"], "-r", str(cfg["fps"])]
    if cfg["region"]:
        cmd += ["-g", cfg["region"]]
    cmd += ["--codec=rawvideo", "--pixel-format=yuv420p"]
    if direct:
        return cmd + ["--muxer=v4l2", "-f", cfg["vcam_dev"]]
    return cmd + ["--muxer=rawvideo", "-f", "pipe:1"]


def _cam_filter(cfg: dict, gpu: bool) -> str:
    """Build filter chain for the corner webcam stream."""
    w = cfg["cam_width"]
    flip = ",hflip" if cfg["mirror"] == "cam" else ""
    if gpu and cfg["cam_style"] != "circle":
        return f"[1:v]hwupload,scale_vulkan=w={w}:h=-2:format=nv12{flip}[cam]"
    chain = f"[1:v]scale={w}:-2,format=yuv420p{flip}"
    if cfg["cam_style"] == "circle":
        expr = "if(lte(hypot(X-W/2,Y-H/2),min(W,H)/2-2),255,0)"
        chain += f",format=yuva420p,geq=lum='p(X,Y)':a='{expr}'"
    return f"{chain}[cam]"


def build_ffmpeg_cmd(cfg: dict) -> list[str]:
    """Build the ffmpeg command for CPU or Vulkan GPU compositing."""
    gpu = cfg["backend"] == "gpu" and cfg["cam_style"] != "circle"
    ow, oh = RES_MAP[cfg["res"]]
    fps = str(cfg["fps"])
    cmd = ["ffmpeg", "-hide_banner", "-loglevel", "warning"]
    cmd += ["-fflags", "nobuffer", "-flags", "low_delay", "-sws_flags", "fast_bilinear"]
    if gpu:
        cmd += ["-init_hw_device", "vulkan=vk", "-filter_hw_device", "vk"]
    else:
        cmd += ["-threads", "2"]
    if cfg["capture"] == "kmsgrab":
        cmd += [
            "-thread_queue_size",
            "16",
            "-f",
            "kmsgrab",
            "-framerate",
            fps,
            "-i",
            "-",
        ]
    else:
        cmd += [
            "-thread_queue_size",
            "16",
            "-f",
            "rawvideo",
            "-pixel_format",
            "yuv420p",
        ]
        cmd += ["-video_size", "1920x1080", "-framerate", fps, "-i", "pipe:0"]
    if not cfg["no_cam"]:
        fmt, size = probe_cam_mode(cfg["cam_dev"], cfg["cam_width"] <= 320)
        cmd += ["-thread_queue_size", "16", "-f", "v4l2", "-input_format", fmt]
        cmd += ["-video_size", size, "-framerate", fps, "-i", cfg["cam_dev"]]
    parts = [
        f"[0:v]hwupload,scale_vulkan=w={ow}:h={oh}:format=nv12[bg]"
        if gpu
        else f"[0:v]scale={ow}:{oh}[bg]"
    ]
    cur = "[bg]"
    if not cfg["no_cam"]:
        pos = CORNER_MAP[cfg["corner"]].format(m=cfg["margin"])
        parts.append(_cam_filter(cfg, gpu))
        op = f"overlay_vulkan={pos}" if gpu else f"overlay={pos}:format=yuv420"
        parts.append(f"{cur}[cam]{op}[ov]")
        cur = "[ov]"
    if cfg["mirror"] == "out":
        parts.append(f"{cur}hflip[fl]")
        cur = "[fl]"
    tail = "hwdownload,format=nv12,format=yuv420p" if gpu else "format=yuv420p"
    parts.append(f"{cur}{tail}[out]")
    return cmd + [
        "-filter_complex",
        ";".join(parts),
        "-map",
        "[out]",
        "-f",
        "v4l2",
        cfg["vcam_dev"],
    ]
