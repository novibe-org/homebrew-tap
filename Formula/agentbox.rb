class Agentbox < Formula
  desc "One container per coding-agent session on a remote Docker host"
  homepage "https://github.com/novibe-org/agentbox"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.11.0/agentbox-darwin-arm64"
      sha256 "925079029d21fa9407ee9087878447a9698db3d5a9829dbdd27415470dba0679"
    end
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.11.0/agentbox-darwin-x64"
      sha256 "6584b15864c07c3098e79c0407f4670b331a8c62e044a9792ff9785eef26b022"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.11.0/agentbox-linux-x64"
      sha256 "72e1674e2e42c224922d83e7dff3e5264845e28c70df22384a2702701bfa03e6"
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
