
@echo off

REM PATH to media files
SET MEDIA_PATH=C:/Users/pmall/Documents/ESIEE/E5/Video_Flow_Processing/gstreamer_data
SET VIDEO=%MEDIA_PATH%/The_Flying_Deuces_512kb.mp4
SET SRT_FR=%MEDIA_PATH%/The.Flying.Deuces.French.srt
SET SRT_ES=%MEDIA_PATH%/The.Flying.Deuces.Spanish.srt

REM Configure text overlays
SET OVERLAY1=textoverlay name=overlay1 shaded-background=true halignment=center font-desc="Sans Bold 20"
SET OVERLAY2=textoverlay name=overlay2 shaded-background=true ypad=10 halignment=center font-desc="Sans Bold 20"

REM BINS de la Pipeline
SET VIDEO_BIN=qtdemux name=demux ^
    demux.video_0 ! queue ! decodebin ! videoconvert ! %OVERLAY1% ! %OVERLAY2% ! videoconvert ! tee name=t 
SET AUDIO_BIN=demux.audio_0 ! queue ! decodebin ! audioconvert ! audioresample

echo Starting emitter with 3 branches: recording, display, streaming...

gst-launch-1.0 -v ^ 
	filesrc location="%VIDEO%" ! ^
		%VIDEO_BIN% ^
		t. ! queue ! x264enc ! mp4mux name=mux ! filesink location="output_recorded.mp4" ^
		t. ! queue ! autovideosink ^
		t. ! queue ! videoscale ! video/x-raw,width=1408,height=1152 ! avenc_h263 ! rtph263pay ! udpsink port=5000 host=127.0.0.1 ^
    	%AUDIO_BIN% ! tee name=audio_t ^
		audio_t. ! queue ! mux. ^
		audio_t. ! queue ! autoaudiosink ^
    filesrc location="%SRT_FR%" ! subparse ! overlay1.text_sink ^
    filesrc location="%SRT_ES%" ! subparse ! overlay2.text_sink