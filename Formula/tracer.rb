class Tracer < Formula
  desc "TUI for browsing, inspecting, resuming, and deleting Claude Code sessions"
  homepage "https://github.com/TheDokT0r/tracer"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TheDokT0r/tracer/releases/download/v0.11.0/tracer-darwin-arm64.tar.gz"
      sha256 "7b18f973f4a55cf7c1e00c18252b36e967b5168b116ad8ec10f47026abfbaba3"
    end
    on_intel do
      url "https://github.com/TheDokT0r/tracer/releases/download/v0.11.0/tracer-darwin-amd64.tar.gz"
      sha256 "04a6b27edeef20539164ad734bfe361b5b352d7227f1e5fe11abe63d6e4f7521"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TheDokT0r/tracer/releases/download/v0.11.0/tracer-linux-arm64.tar.gz"
      sha256 "ef198266399ab1dcef571cd08ef9fb81b66fc21c05e5955dda8ec419b1245a1c"
    end
    on_intel do
      url "https://github.com/TheDokT0r/tracer/releases/download/v0.11.0/tracer-linux-amd64.tar.gz"
      sha256 "93d610e808dc01cbfd427e73f9aec47222b5fe761829060fa1ff9d96a4e9be7a"
    end
  end

  def install
    bin.install "tracer"
    man1.install "tracer.1"
  end

  test do
    assert_match "tracer", shell_output("#{bin}/tracer --version")
  end
end
