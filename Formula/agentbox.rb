class Agentbox < Formula
  desc "One container per coding-agent session on a remote Docker host"
  homepage "https://github.com/novibe-org/agentbox"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.5.0/agentbox-darwin-arm64"
      sha256 "f4e4b5950af6b5ae529ab671403e9ca96b29fe3874492dc3ad9abe59aecd19c9"
    end
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.5.0/agentbox-darwin-x64"
      sha256 "b553c6dd5b7813f048dfceb6b71b43d77da0adb7200c3b3fdb030c3db229211b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.5.0/agentbox-linux-x64"
      sha256 "3631792e12743d102b188762e6ea62957465ba769525e1e7806a98bf5d70f2b5"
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
