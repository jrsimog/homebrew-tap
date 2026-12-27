class WhatsappMcpRs < Formula
  desc "High-performance native Rust WhatsApp daemon and MCP server"
  homepage "https://jrsimog.github.io/whatsapp-mcp-rs/"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jrsimog/whatsapp-mcp-rs/releases/download/v#{version}/whatsapp-mcp-rs-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "7a11324dc4220b08c6fc7e18764557620af56de5569bc51d393c4a8d39cef6c1"
    else
      url "https://github.com/jrsimog/whatsapp-mcp-rs/releases/download/v#{version}/whatsapp-mcp-rs-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "08a06be2ba8b39aa7e002c28db07fcf4b532cf4f037a9a2decde500d0d3ad1cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jrsimog/whatsapp-mcp-rs/releases/download/v#{version}/whatsapp-mcp-rs-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46c4ea2e5c416d8950ceb51a3a448cb0618f0a7639e225e0ec11f9fa9299cdf6"
    else
      url "https://github.com/jrsimog/whatsapp-mcp-rs/releases/download/v#{version}/whatsapp-mcp-rs-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c23f187eb1ed604733dd3a0182fbe97741d5219ab4215ee9174ae67ffc5fb0c8"
    end
  end

  def install
    bin.install "whatsapp-mcp-rs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whatsapp-mcp-rs --version")
  end
end
