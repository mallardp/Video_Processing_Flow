#!/bin/sh
# TP1 - Play MP4 with external SRT subtitle using GStreamer playbin
# Usage: run from repository root so the relative gstreamer_data/ path is correct

# -----------------------------------------------------------------------------
# Configuration
# Adjust MEDIA_PATH if you keep media in a custom location
MEDIA_PATH="$(pwd)/gstreamer_data"
VIDEO="$MEDIA_PATH/The_Flying_Deuces_512kb.mp4"
# Choose the subtitle file you want to display
SRT_FR="$MEDIA_PATH/The.Flying.Deuces.French.srt"
SRT_ES="$MEDIA_PATH/The.Flying.Deuces.Spanish.srt"

# Which subtitle to use by default? Change to SRT_ES for Spanish
SUBTITLE="$SRT_FR"

# Subtitle font size (Pango font size in points). Change as needed.
# Example: 24, 32, 40
SUB_FONT_SIZE=${SUB_FONT_SIZE:-32}

echo "TP1: playing video: $VIDEO"
echo "TP1: subtitle file: $SUBTITLE"

# Use an explicit pipeline so subtitles are overlayed on top of video.
# This pipeline uses two filesrc elements: one for the video (mp4) and one for
# the subtitle (.srt). The subtitle file is parsed with `subparse` and sent to
# `subtitleoverlay` which draws subtitles on the decoded video frames.
# This approach is robust if playbin+suburi does not show subtitles on your system.

echo "Launching pipeline with subtitleoverlay (manual pipeline)"

gst-launch-1.0 -v \
  filesrc location="$VIDEO" ! decodebin name=dec \
    dec. ! queue ! videoconvert ! subtitleoverlay name=ov font-desc="Sans $SUB_FONT_SIZE" ! autovideosink \
    dec. ! queue ! audioconvert ! autoaudiosink \
  filesrc location="$SUBTITLE" ! subparse ! queue ! ov.# If you prefer to use playbin instead, uncomment the block below (playbin may
# automatically render subtitles if the platform has the appropriate plugins):
#
# file_uri() {
#   path="$1"
#   escaped=$(printf '%s' "$path" | sed -e 's/ /%20/g')
#   printf 'file://%s' "$escaped"
# }
# VIDEO_URI=$(file_uri "$VIDEO")
# SUB_URI=$(file_uri "$SUBTITLE")
# gst-launch-1.0 playbin uri="$VIDEO_URI" suburi="$SUB_URI"

# End of script
