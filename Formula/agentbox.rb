class Agentbox < Formula
  desc "One container per coding-agent session on a remote Docker host"
  homepage "https://github.com/novibe-org/agentbox"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.8.0/agentbox-darwin-arm64"
      sha256 "fdeca3170aab311bfa4799f1a6eabe19ff6e98efc24ac6b7315169893dfae76c"
    end
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.8.0/agentbox-darwin-x64"
      sha256 "69314100004242c325f308db96cd8519752c032361e15ecc78ca0001ae72bb86"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/novibe-org/agentbox/releases/download/v0.8.0/agentbox-linux-x64"
      sha256 "22a43409336a5a5149ce022b1649fff021de9b2e0581a7dce5eda346dfefdd92"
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
