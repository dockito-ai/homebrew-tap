# Written by apps/cli/scripts/release-brew.mjs in dockito-ai/dockito. Don't edit by hand.
class Dockito < Formula
  desc "Publish and share docs and sheets with Dockito from the terminal"
  homepage "https://dockito.ai"
  version "1.0.21"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/dockito-ai/homebrew-tap/releases/download/v1.0.21/dockito-darwin-arm64.tar.gz"
      sha256 "6beefb808bc98e0a92d36d7dc5bf50cc4ff27cab75659a13064bc92d1887b536"
    end
    on_intel do
      url "https://github.com/dockito-ai/homebrew-tap/releases/download/v1.0.21/dockito-darwin-x64.tar.gz"
      sha256 "716e5de5c65fdf5ed8ebff60bb59d239f66e862458b27ff40c091202247db951"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dockito-ai/homebrew-tap/releases/download/v1.0.21/dockito-linux-arm64.tar.gz"
      sha256 "e67700a0e6885fd9d3bcf3658308c244498ff5c51da97b51bef933d61cf433d3"
    end
    on_intel do
      url "https://github.com/dockito-ai/homebrew-tap/releases/download/v1.0.21/dockito-linux-x64.tar.gz"
      sha256 "347098225a1cf14b75f72968fd66dbe67ac06c1fe3a48cd31043ba2daa2e5b56"
    end
  end

  def install
    bin.install "dockito"
  end

  def caveats
    <<~EOS
      Run `dockito init` to sign in and teach your AI tools Dockito.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dockito --version")
  end
end
