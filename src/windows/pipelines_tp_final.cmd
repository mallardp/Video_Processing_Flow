SET GST_DEBUG_DUMP_DOT_DIR=./debug

REM BINS des Pipelines
SET VIDEO_BIN=d3d12screencapturesrc ! videorate ! video/x-raw,framerate=5/1 ! videoscale ! video/x-raw,width=800,height=600 ! ^
timeoverlay valignment=top halignment=center ! videoconvert ! video/x-raw,format=I420 ! tee name=t !
@REM SET AUDIO_BIN= ! decodebin ! audioconvert ! audioresample

SET PIPELINE1=%VIDEO_BIN% ^
	queue ! avenc_mjpeg ! rtpgstpay ! udpsink port=5000 host=127.0.0.1 ^
    t. ! queue ! avimux ! filesink location=output.avi

SET PIPELINE2=udpsrc port=5000 caps="application/x-rtp" ! rtpgstdepay ! avdec_mjpeg ! videoconvert ! autovideosink

SET PIPELINE3=filesrc location=output.avi ! avidemux ! videoconvert ! autovideosink

echo Starting recording and streaming
start "PIPELINE 1" cmd /k gst-launch-1.0 %PIPELINE1%
echo Starting display of the streaming
start "PIPELINE 2" cmd /k gst-launch-1.0 %PIPELINE2%
echo Starting display of the recorded file
start "PIPELINE 3" cmd /k gst-launch-1.0 %PIPELINE3%