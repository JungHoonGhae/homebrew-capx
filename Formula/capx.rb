class Capx < Formula
  desc "Unofficial CLI for Capacities.io"
  homepage "https://github.com/JungHoonGhae/capx"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/capx/releases/download/v0.1.1/capx-aarch64-apple-darwin.tar.gz"
      sha256 "86ecdcb63c1d99f9c648d1f557bc8e2a0ef025dfada72608d28fa4ad6d39d802"
    else
      url "https://github.com/JungHoonGhae/capx/releases/download/v0.1.1/capx-x86_64-apple-darwin.tar.gz"
      sha256 "562e0c9d23490e768913c00079d698462e3afb192f65650836d9d4a13be50c55"
    end
  end

  on_linux do
    url "https://github.com/JungHoonGhae/capx/releases/download/v0.1.1/capx-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8d40c3ac6616576c7e3664c68bd42e42ce062599c00408fdef009d82c63e939a"
  end

  def install
    bin.install "capx"
  end

  test do
    assert_match "capx", shell_output("#{bin}/capx --version")
  end
end
