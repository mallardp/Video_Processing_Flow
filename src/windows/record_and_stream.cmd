SET MEDIA_PATH=gstreamer_data/
SET DATA_FILM=%MEDIA_PATH%The_Flying_Deuces_512kb.mp4
SET DATA_SUB=%MEDIA_PATH%The.Flying.Deuces.French.srt
SET DATA_SUB_SP=%MEDIA_PATH%The.Flying.Deuces.Spanish.srt

SET STREAMING=filesrc location=%DATA_FILM% ! decodebin ! videoconvert ! ^
    textoverlay name=overlay ! textoverlay name=overlay2 ! videoscale ! video/x-raw,width=1408,height=1152 ! avenc_h263 ! rtph263pay ! udpsink port=5000 host=127.0.0.1 ^
    filesrc location=%DATA_SUB% ! subparse ! overlay.text_sink ^
    filesrc location=%DATA_SUB_SP% ! subparse ! overlay2.text_sink


echo receiving RTP stream, depayloading, decoding and displaying
SET RECEIVING=udpsrc port=5000 caps="application/x-rtp, media=(string)video, encoding-name=(string)H263" ! rtph263depay ! avdec_h263 ! videoconvert ! autovideosink

start cmd /k gst-launch-1.0 %RECEIVING%
start cmd /k gst-launch-1.0 %STREAMING%