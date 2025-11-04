
@echo off

echo Starting receiver: getting RTP stream from localhost:5000...

SET RECEIVING=udpsrc port=5000 caps="application/x-rtp, media=(string)video, encoding-name=(string)H263" ! rtph263depay ! avdec_h263 ! videoconvert