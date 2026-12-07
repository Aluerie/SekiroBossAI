"""Start and stop an OBS recording, and store when its first frame was captured on the system clock."""

import json
import statistics
import sys
import time

import obsws_python as obs

from gamedata.paths import OBS_PASSWORD_FILE

HOST, PORT = "localhost", 4455
# How long to keep sampling the recording's duration after it starts, to pin down its start time.
SYNC_SECONDS = 2.0


def now_ms():
    """The system clock in milliseconds since 1970; SekiroTool's animation logs use the same clock."""
    return time.time_ns() / 1e6


def connect():
    if not OBS_PASSWORD_FILE.exists():
        sys.exit(f"Put the OBS WebSocket password in {OBS_PASSWORD_FILE} (Tools → WebSocket Server Settings).")
    password = OBS_PASSWORD_FILE.read_text(encoding="utf-8").strip()
    try:
        return obs.ReqClient(host=HOST, port=PORT, password=password, timeout=3)
    except Exception as e:  # obsws-python raises plain exceptions for refused connections and bad passwords
        sys.exit(f"Can't reach OBS on {HOST}:{PORT}: {e}")


def measure_start(client, seconds=SYNC_SECONDS):
    """Return (start, spread) in ms: when the recording's first frame was captured, and how far the samples
    disagree (the 10th to 90th percentile).

    Each sample asks OBS how long the recording has run and subtracts that from the clock. OBS's answer jitters by
    a frame or more, so the median of the samples is taken."""
    estimates, end = [], time.monotonic() + seconds
    while time.monotonic() < end:
        t0 = now_ms()
        status = client.get_record_status()
        t1 = now_ms()
        if status.output_active and status.output_duration > 0:
            estimates.append((t0 + t1) / 2 - status.output_duration)
        time.sleep(0.02)
    if not estimates:
        sys.exit("OBS reported no recording time; is it recording?")
    estimates.sort()
    n = len(estimates)
    return statistics.median(estimates), estimates[n * 9 // 10] - estimates[n // 10]


def record():
    """Record until Enter is pressed, then write <video>.sync.json next to the video."""
    client = connect()
    if client.get_record_status().output_active:
        sys.exit("OBS is already recording; stop it first.")
    client.start_record()
    while not client.get_record_status().output_active:
        time.sleep(0.02)
    start, spread = measure_start(client)
    print(f"Recording. Start known to ±{spread / 2:.0f} ms. Press Enter to stop.")
    try:
        input()
    finally:
        # Measure again just before stopping: a big difference means OBS dropped or duplicated time.
        check, _ = measure_start(client, 0.5)
        video = client.stop_record().output_path
    sync = {
        "video": video,
        "start_unix_ms": round(start, 1),
        "uncertainty_ms": round(spread, 1),
        "end_unix_ms": round(now_ms(), 1),
        "drift_ms": round(check - start, 1),
    }
    with open(f"{video}.sync.json", "w", encoding="utf-8", newline="\n") as f:
        json.dump(sync, f, indent=2)
    print(f"Saved {video}")
    if abs(sync["drift_ms"]) > 50:
        print(
            f"Warning: the recording drifted {sync['drift_ms']:.0f} ms from the clock; clips near its end may be off."
        )
