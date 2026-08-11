class AudioTranscribe < Formula
  desc "Transcribe audio files or YouTube videos locally using whisper.cpp"
  homepage "https://github.com/wimdetroyer/audio-transcribe"
  url "https://github.com/wimdetroyer/audio-transcribe/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "0863d692aa44a13f2c63f4e02c81bae2d2923ff652899c8dd8b23c985feafe50"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  def install
    bin.install "bin/audio-transcribe"
  end

  def caveats
    <<~EOS
      Before first use, download the whisper large-v3 model (~3 GB):
        audio-transcribe setup

      The model is stored in ~/.whisper/models/ and only needs to be
      downloaded once. whisper-cpp (whisper-cli) is installed automatically
      as a dependency, so `setup` only fetches the model.
    EOS
  end

  test do
    assert_match "audio-transcribe #{version}", shell_output("#{bin}/audio-transcribe --version")
  end
end
