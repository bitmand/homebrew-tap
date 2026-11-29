class TapToLatest < Formula
  desc "Generates a Homebrew formula from the latest GitHub release of a repo"
  homepage "https://github.com/bitmand/tap-to-latest"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitmand/tap-to-latest/releases/download/v#{version}/tap-to-latest-v#{version}-darwin-arm64.tar.gz"
      sha256 "63f2524c2ea1e8d31a3767b371ccf5374a64a31bc91548671e828d2ccca650a2"
    end

    on_intel do
      url "https://github.com/bitmand/tap-to-latest/releases/download/v#{version}/tap-to-latest-v#{version}-darwin-x86_64.tar.gz"
      sha256 "fa4744df58151e666d6079f58ab6f037d3e4677c010ffb602bf75e491433dc40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitmand/tap-to-latest/releases/download/v#{version}/tap-to-latest-v#{version}-linux-arm64.tar.gz"
      sha256 "0570f396d3e0e93eca6e189966da95ff49bba38f4cd6e84777b5062f3577c5a0"
    end

    on_intel do
      url "https://github.com/bitmand/tap-to-latest/releases/download/v#{version}/tap-to-latest-v#{version}-linux-x86_64.tar.gz"
      sha256 "60ac565a6e443ed7460eec0e1d55d48437e309cc67bb191631098837aa4833e1"
    end
  end

  def install
    bin.install "tap-to-latest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tap-to-latest --version")
  end
end
