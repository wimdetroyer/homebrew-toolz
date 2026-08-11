# homebrew-toolz

Homebrew tap for [@wimdetroyer](https://github.com/wimdetroyer)'s command-line tools.

## Usage

```bash
brew tap wimdetroyer/toolz
```

Then install any of the tools below.

## Tools

### video-frames

Extract evenly-spaced still frames from a video file or YouTube URL.

```bash
brew install wimdetroyer/toolz/video-frames
```

Repo: https://github.com/wimdetroyer/video-frames

### audio-transcribe

Transcribe audio files or YouTube videos locally using whisper.cpp with Apple Silicon acceleration.

```bash
brew install wimdetroyer/toolz/audio-transcribe
```

All dependencies (ffmpeg, whisper-cpp, yt-dlp) are installed automatically.
Before first use, download the whisper model (~3 GB):

```bash
audio-transcribe setup
```

Repo: https://github.com/wimdetroyer/audio-transcribe
