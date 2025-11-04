SET MY_PATTERN=smpte
SET HORIZONTAL_SPEED=1
SET MIRE=videotestsrc pattern=%MY_PATTERN% horizontal-speed=%HORIZONTAL_SPEED%
SET VIDEO_DISPLAY=videoconvert ! autovideosink
SET SIZE=video/x-raw,width=320,height=256


gst-launch-1.0.exe ^
	%MIRE% ! %SIZE% ! %VIDEO_DISPLAY%

