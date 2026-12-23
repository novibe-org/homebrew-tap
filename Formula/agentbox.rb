class Agentbox < Formula
  desc "One container per coding-agent session on a remote Docker host"
  homepage "https://github.com/novibe-org/agentbox"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.9.0/agentbox-darwin-arm64"
      sha256 "143effe2cf4af5aa6a224f7a26899bb2180534c047df2a7413647ae62a349b73"
    end
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.9.0/agentbox-darwin-x64"
      sha256 "f0017189167dab089137aeadf7210d4c64d6a5c68ad38ad17f26580e2662309a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.9.0/agentbox-linux-x64"
      sha256 "a75e290e20859d12a00c34f1616fe1a7439c4093b9ebebc524e5feda09fddeea"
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
