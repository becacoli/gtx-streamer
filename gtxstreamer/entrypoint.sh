#!/bin/bash
set -e

echo "Starting MediaMTX..."
/usr/local/bin/mediamtx /mediamtx.yml &
MEDIAMTX_PID=$!

sleep 3

echo "Starting GStreamer streams..."
/usr/local/bin/run_streams.sh &
GSTREAMER_PID=$!

cleanup() {
    echo "Stopping services..."
    kill $GSTREAMER_PID 2>/dev/null || true
    kill $MEDIAMTX_PID 2>/dev/null || true
    exit 0
}

trap cleanup SIGTERM SIGINT

wait $MEDIAMTX_PID $GSTREAMER_PID