class ClaudeStatusline < Formula
  desc "Claude Code statusline with model, effort and context, usage bars"
  homepage "https://github.com/bitmand/claude-statusline"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitmand/claude-statusline/releases/download/v#{version}/claude-statusline-v#{version}-darwin-arm64.tar.gz"
      sha256 "f4d43d615f0b57219ec9d433bcf2638579dafed0e897fc64bb728ee654e89066"
    end

    on_intel do
      url "https://github.com/bitmand/claude-statusline/releases/download/v#{version}/claude-statusline-v#{version}-darwin-x86_64.tar.gz"
      sha256 "b38683f050c1c0bf09bf5a3d718f50778767419bbe9b1baab31f515a4561798d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitmand/claude-statusline/releases/download/v#{version}/claude-statusline-v#{version}-linux-arm64.tar.gz"
      sha256 "2abf0a248860c71b641a913ec3ed7a09cfad4229448e7adab510be77cf15a918"
    end

    on_intel do
      url "https://github.com/bitmand/claude-statusline/releases/download/v#{version}/claude-statusline-v#{version}-linux-x86_64.tar.gz"
      sha256 "5a15ea16f4bcbbe94b99687bf97c666b7e31a36bd7a2afd1592b1a91aba9eff8"
    end
  end

  def install
    bin.install "claude-statusline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-statusline --version")
  end
end
