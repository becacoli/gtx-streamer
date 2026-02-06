# GTX Streamer

Simple RTSP server using MediaMTX + GStreamer in a single Docker container.

## Requirements

- Docker
- VLC (to test the stream)

## Run from Docker Hub

Pull and run the published image:

```powershell
docker pull rebecaocq/gtx-streamer:latest
docker run --rm -p 8554:8554 rebecaocq/gtx-streamer:latest
```

If you want to keep your own videos, mount a local folder into the container:

```powershell
docker run --rm -p 8554:8554 -v ${PWD}\video:/videos rebecaocq/gtx-streamer:latest
```

## Use the published image in your own Dockerfile

Create a Dockerfile that starts from the Docker Hub image:

```dockerfile
FROM rebecaocq/gtx-streamer:latest

COPY video/ /videos/
```

Then build and run:

```powershell
docker build -t my-rtsp .
docker run --rm -p 8554:8554 my-rtsp
```

## Docker Hub (publish)

Repository: `https://hub.docker.com/repository/docker/rebecaocq/gtx-streamer/`

Build and push:

```powershell
docker build -t rebecaocq/gtx-streamer:latest .
docker push rebecaocq/gtx-streamer:latest
```

## Run locally (build from source)

1. Put your .mp4 files in `video/`.

2. Build the image:

```powershell
docker build -t gtx-streamer .
```

3. Run the container:

```powershell
docker run --rm -p 8554:8554 gtx-streamer
```

## RTSP URL

The stream path is simple: `/live/<filename>`.

Example (file `video/demo.mp4`):

```
rtsp://127.0.0.1:8554/live/demo
```

If you use another external port (ex.: 8555), adjust the URL:

```
rtsp://127.0.0.1:8555/live/demo
```

## Test with VLC

1. Open VLC
2. Media -> Open Network Stream
3. Paste the RTSP URL (ex.: `rtsp://127.0.0.1:8554/live/demo`)

## Configuration

- MediaMTX: `mediamtx.yml`
- Streaming script: `run_streams.sh`
