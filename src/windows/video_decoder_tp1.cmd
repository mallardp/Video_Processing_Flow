
@echo off

SET MEDIA_PATH=C:/Users/pmall/Documents/ESIEE/E5/Video_Flow_Processing/gstreamer_data
SET VIDEO=%MEDIA_PATH%/The_Flying_Deuces_512kb.mp4
SET SRT_FR=%MEDIA_PATH%/The.Flying.Deuces.French.srt
SET SRT_ES=%MEDIA_PATH%/The.Flying.Deuces.Spanish.srt

echo Playing video: %VIDEO% with subtitles

REM NOTE: playbin expects file URIs. On Windows the following often works
REM because GStreamer accepts file:///C:/path style URIs. If you have issues,
REM run this script from the GStreamer Shell provided by the installer.

REM Use an explicit pipeline that overlays subtitles on the decoded video.
REM This avoids cases where playbin+suburi does not render subtitles on some systems.
echo Launching explicit pipeline with subtitles...

REM Configure text overlays with padding and positioning
SET OVERLAY1=textoverlay name=overlay1 shaded-background=true halignment=center font-desc="Sans Bold 20"
SET OVERLAY2=textoverlay name=overlay2 shaded-background=true ypad=10 halignment=center font-desc="Sans Bold 20"

echo French subtitles (bottom): %SRT_FR%
echo Spanish subtitles (above): %SRT_ES%

gst-launch-1.0 -v filesrc location="%VIDEO%" ! qtdemux name=demux ^
    demux.video_0 ! queue ! decodebin ! videoconvert ! %OVERLAY1% ! %OVERLAY2% ! videoconvert ! autovideosink ^
    demux.audio_0 ! queue ! decodebin ! audioconvert ! audioresample ! autoaudiosink ^
    filesrc location="%SRT_FR%" ! subparse ! overlay1.text_sink ^
    filesrc location="%SRT_ES%" ! subparse ! overlay2.text_sink