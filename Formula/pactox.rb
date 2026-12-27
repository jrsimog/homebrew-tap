class Pactox < Formula
  desc "All-in-one Rust auditor for MCP contracts, schema compatibility, token budgets, and security"
  homepage "https://jrsimog.github.io/pactox/"
  version "0.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jrsimog/pactox/releases/download/v#{version}/pactox-aarch64-apple-darwin.tar.gz"
      sha256 "a4c957081017b13406aea35678438ab4a904de55dcc4e76943a605b8bef52579"
    else
      url "https://github.com/jrsimog/pactox/releases/download/v#{version}/pactox-x86_64-apple-darwin.tar.gz"
      sha256 "f5ff8d0a231bb878ea9c3681313cd1b5168ce7a0e32ee53149fd0b1c16bdba58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jrsimog/pactox/releases/download/v#{version}/pactox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "723b720a045a860c1ef209b09c946b8d4488efd496e280958b89c5d3d96c5c8e"
    else
      url "https://github.com/jrsimog/pactox/releases/download/v#{version}/pactox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3528bbd74354ed76d45e483f065b6f40aaf7229ed5ba20827ab02c4c0a8b518"
    end
  end

  def install
    bin.install "pactox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pactox --version")
  end
end
