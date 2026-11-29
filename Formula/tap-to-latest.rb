class TapToLatest < Formula
  desc "Generates a Homebrew formula from the latest GitHub release of a repo"
  homepage "https://github.com/bitmand/tap-to-latest"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitmand/tap-to-latest/releases/download/v#{version}/tap-to-latest-v#{version}-darwin-arm64.tar.gz"
      sha256 "51677900d90415dae5c432ecd07a734790064c1b3d65c4c24393ac4183d6eaa0"
    end

    on_intel do
      url "https://github.com/bitmand/tap-to-latest/releases/download/v#{version}/tap-to-latest-v#{version}-darwin-x86_64.tar.gz"
      sha256 "2b02f61add99b12c6254320b78143f5487736fca1df2827db7468de0671dc67f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitmand/tap-to-latest/releases/download/v#{version}/tap-to-latest-v#{version}-linux-arm64.tar.gz"
      sha256 "3378fa8c3b5dd38fc4b717c2b8065cd044349b35e7ae48b19c401aefd1a3eee6"
    end

    on_intel do
      url "https://github.com/bitmand/tap-to-latest/releases/download/v#{version}/tap-to-latest-v#{version}-linux-x86_64.tar.gz"
      sha256 "6b4632028dd7333d459ef57ad202a39157ef8991818d52d946163a03a752aacc"
    end
  end

  def install
    bin.install "tap-to-latest"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tap-to-latest --version")
  end
end
