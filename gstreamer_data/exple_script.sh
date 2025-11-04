#!/bin/sh
# =======================================================
#  author     : P. FOUBERT
#  date       : 09/01/2019
#  description: exemple d'utilisation d'un script
# ======================================================="

MEDIA_PATH="/data/gstreamer_data/"
DATA_FILM=$MEDIA_PATH"The_Flying_Deuces_512kb.mp4"
BIN_FILM="filesrc location=$DATA_FILM ! decodebin ! videoconvert"

gst-launch-1.0 $BIN_FILM ! \
                   autovideosink
