class Agentbox < Formula
  desc "One container per coding-agent session on a remote Docker host"
  homepage "https://github.com/novibe-org/agentbox"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.10.0/agentbox-darwin-arm64"
      sha256 "132e1bf61b61e2b402d311c76d8d6ffbc85a99b9e8606ab69f9295e0a831bd33"
    end
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.10.0/agentbox-darwin-x64"
      sha256 "f228505d361abec40224af1079c16e2b0e2c5e471fde525344dde4eb9518671b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.10.0/agentbox-linux-x64"
      sha256 "bca7c9d60eea829f4e54b293f7282261080cfa93c6dbd42731e6f63975fc2deb"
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
