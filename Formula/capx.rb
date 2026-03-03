class Capx < Formula
  desc "Unofficial CLI for Capacities.io"
  homepage "https://github.com/JungHoonGhae/capx"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/capx/releases/download/v#{version}/capx-aarch64-apple-darwin.tar.gz"
      sha256 "66c1e050d24cb8fbcdc7a161cc98793002031c649394d642e5508b3c802fd761"
    else
      url "https://github.com/JungHoonGhae/capx/releases/download/v#{version}/capx-x86_64-apple-darwin.tar.gz"
      sha256 "b36aa2e635fac66cb293353968de7045309b6f0293c0db38fbad488e356127d8"
    end
  end

  on_linux do
    url "https://github.com/JungHoonGhae/capx/releases/download/v#{version}/capx-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ae8a6b875f745cece25d50070016cb4731ee6f6f7a120de1a1407205f375242a"
  end

  def install
    bin.install "capx"
  end

  test do
    assert_match "capx", shell_output("#{bin}/capx --version")
  end
end
