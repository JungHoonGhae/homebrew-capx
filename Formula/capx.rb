class Capx < Formula
  desc "Unofficial CLI for Capacities.io"
  homepage "https://github.com/JungHoonGhae/capx"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/capx/releases/download/v#{version}/capx-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/JungHoonGhae/capx/releases/download/v#{version}/capx-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    url "https://github.com/JungHoonGhae/capx/releases/download/v#{version}/capx-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "PLACEHOLDER"
  end

  def install
    bin.install "capx"
  end

  test do
    assert_match "capx", shell_output("#{bin}/capx --version")
  end
end
