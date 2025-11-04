#!/bin/bash

# Dossier pour les dumps de debug GStreamer
export GST_DEBUG_DUMP_DOT_DIR=./debug

# ==== Définition des pipelines ====

# Capture vidéo (remplace d3d12screencapturesrc par ximagesrc pour Linux)
VIDEO_BIN="ximagesrc use-damage=0 ! videorate ! video/x-raw,framerate=5/1 ! \
videoscale ! video/x-raw,width=800,height=600 ! \
timeoverlay valignment=top halignment=center ! videoconvert ! video/x-raw,format=I420 ! tee name=t"

# Pipeline 1 : Capture + enregistrement + envoi UDP
PIPELINE1="$VIDEO_BIN \
    t. ! queue ! avenc_mjpeg ! rtpgstpay ! udpsink port=5000 host=127.0.0.1 \
    t. ! queue ! avimux ! filesink location=output.avi"

# Pipeline 2 : Réception UDP + affichage
PIPELINE2="udpsrc port=5000 caps=\"application/x-rtp\" ! rtpgstdepay ! avdec_mjpeg ! videoconvert ! autovideosink"

# Pipeline 3 : Lecture du fichier enregistré
PIPELINE3="filesrc location=output.avi ! avidemux ! videoconvert ! autovideosink"

# ==== Exécution des pipelines ====

echo "Starting recording and streaming..."
gnome-terminal -- bash -c "gst-launch-1.0 $PIPELINE1; exec bash"

echo "Starting display of the streaming..."
gnome-terminal -- bash -c "gst-launch-1.0 $PIPELINE2; exec bash"

echo "Starting display of the recorded file..."
gnome-terminal -- bash -c "gst-launch-1.0 $PIPELINE3; exec bash"
