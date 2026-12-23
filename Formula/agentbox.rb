class Agentbox < Formula
  desc "One container per coding-agent session on a remote Docker host"
  homepage "https://github.com/novibe-org/agentbox"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.7.0/agentbox-darwin-arm64"
      sha256 "45cb498d07d5935343ac1f5c10b5b39e6c62c8c7c2d2af118682388f1c723381"
    end
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.7.0/agentbox-darwin-x64"
      sha256 "6304ef8e45f2559778befb5adc906de0a2c790ddb8ae4ebb9530ffafaaa3fb0d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.7.0/agentbox-linux-x64"
      sha256 "814822dd7838796361d1200bbdf96eb73c97973a6326a85a326062cbd9c72b47"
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
