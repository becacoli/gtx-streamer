#!/bin/bash
set -e

export GST_DEBUG=0

RTSP_HOST="${GSTREAMER_RTSP_HOST:-127.0.0.1}"
RTSP_PORT="${GSTREAMER_RTSP_PORT:-8554}"

echo "Waiting for MediaMTX at ${RTSP_HOST}:${RTSP_PORT}..."
sleep 5

  
for video in /videos/*.mp4; do
    if [ -f "$video" ]; then
        filename=$(basename "$video" .mp4)
        ts_file="/tmp/${filename}.ts"
        
        if [ ! -f "$ts_file" ]; then
            echo "Converting ${filename}.mp4 to MPEG-TS..."
            gst-launch-1.0 -q \
                filesrc location="$video" ! \
                qtdemux name=d d.video_0 ! h264parse ! \
                mpegtsmux ! filesink location="$ts_file" 2>&1 | grep -v -E "(GStreamer-WARNING|GST_PLUGIN_LOADING)" || true
        fi
        
        echo "Starting streams for: $filename"
        
        # Publish to a simple path: /live/<filename>
        src_url="rtsp://${RTSP_HOST}:${RTSP_PORT}/live/${filename}"
        (
            gst-launch-1.0 -q \
                multifilesrc location="$ts_file" loop=true ! \
                tsdemux ! h264parse ! \
                rtspclientsink location="${src_url}" protocols=tcp 2>&1 | grep -v -E "(GStreamer-WARNING|GST_PLUGIN_LOADING)" || true
        ) &
    fi
done

echo "All streams started, keeping container alive..."
wait