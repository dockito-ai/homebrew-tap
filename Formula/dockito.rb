# Written by apps/cli/scripts/release-brew.mjs in dockito-ai/dockito. Don't edit by hand.
class Dockito < Formula
  desc "Publish and share docs and sheets with Dockito from the terminal"
  homepage "https://dockito.ai"
  version "1.0.20"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/dockito-ai/homebrew-tap/releases/download/v1.0.20/dockito-darwin-arm64.tar.gz"
      sha256 "127943e4a0b79772471713dc67de0428ae14669be38d8dcf52b3ca14afacc877"
    end
    on_intel do
      url "https://github.com/dockito-ai/homebrew-tap/releases/download/v1.0.20/dockito-darwin-x64.tar.gz"
      sha256 "cef13beab90e4feff1cbb5bbb69539100f666c10780982a50660d4e51dcb2eed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dockito-ai/homebrew-tap/releases/download/v1.0.20/dockito-linux-arm64.tar.gz"
      sha256 "fe4d685acb44d693b7a087e828164d6a508fc9205e034affca2a5e8363394c7e"
    end
    on_intel do
      url "https://github.com/dockito-ai/homebrew-tap/releases/download/v1.0.20/dockito-linux-x64.tar.gz"
      sha256 "d74f803de53bed4c9d2da026d81d2c889b9606159a8a33bfd6e0338508cf92af"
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
