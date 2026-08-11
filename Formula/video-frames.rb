class VideoFrames < Formula
  desc "Extract evenly-spaced still frames from a video file or YouTube URL"
  homepage "https://github.com/wimdetroyer/video-frames"
  url "https://github.com/wimdetroyer/video-frames/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "985be7cbb5e3a69b4c1ff731f1736abe72be3baa240479363062b3e917fc6a93"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"

  def install
    bin.install "bin/video-frames"
  end

  test do
    assert_match "video-frames #{version}", shell_output("#{bin}/video-frames --version")
  end
end
