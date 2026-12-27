class WhatsappMcpRs < Formula
  desc "High-performance native Rust WhatsApp daemon and MCP server"
  homepage "https://jrsimog.github.io/whatsapp-mcp-rs/"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jrsimog/whatsapp-mcp-rs/releases/download/v#{version}/whatsapp-mcp-rs-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "8dce3b76dabe59e20150c9db0b9c81599235d791b674d508f0bb674c3b6bdde8"
    else
      url "https://github.com/jrsimog/whatsapp-mcp-rs/releases/download/v#{version}/whatsapp-mcp-rs-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "16c887c76d5199a3486e493d9f429f9122750f5629a634ba51f17218a6e534d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jrsimog/whatsapp-mcp-rs/releases/download/v#{version}/whatsapp-mcp-rs-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82d1a7a78ec414850a71114e9d61bef1dc3064fba00f97f88b78c1c03ed4ba4d"
    else
      url "https://github.com/jrsimog/whatsapp-mcp-rs/releases/download/v#{version}/whatsapp-mcp-rs-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06a786b62416011d2da2cd92afc834826c0504ca8c5156188d4e1e3f2c2ec932"
    end
  end

  def install
    bin.install "whatsapp-mcp-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whatsapp-mcp-rs --version")
  end
end
