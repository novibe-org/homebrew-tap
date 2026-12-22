class Agentbox < Formula
  desc "One container per coding-agent session on a remote Docker host"
  homepage "https://github.com/novibe-org/agentbox"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.6.0/agentbox-darwin-arm64"
      sha256 "d627466f7fd729561cc19dadcdf0b6dd337b608a94a57c1486211a057dea073a"
    end
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.6.0/agentbox-darwin-x64"
      sha256 "ba42ed31d51669622f77d17c3d078a5ba6c940c06bc2f99e41582ec6b37036da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.6.0/agentbox-linux-x64"
      sha256 "943318a26fd59b04b3c4024ed932543a5c0cdfbc6f3a91b0af29574b2e86f20d"
    end
  end

  depends_on "opentofu"

  def install
    bin.install Dir["agentbox-*"].first => "agentbox"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbox --version").strip
  end
end
