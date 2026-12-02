class Seamlock < Formula
  desc "Contract-level coherence and smart merging for parallel AI coding agents"
  homepage "https://github.com/lucas-rus/seamlock"
  version "0.3.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "004023a68eb5e769e3caed970c232d236ca954837ebcc61159f6453abc1fb512"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "b22725739c965f061a00f8e5cc6556d82a133f0da407f9dfbf42603b2086c864"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f55baf1b8cd19a316547b9065c10b51215b1c52b4b380a20e7d7bc422816783"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b1e1dc36ffb560d7b19a837999337fffe7d14efe23519e5e5530f17d93f4fc5"
    end
  end

  def install
    bin.install "seamlock"
  end

  def caveats
    <<~EOS
      Connect Seamlock to your coding agents automatically:
        seamlock setup

      Or configure it as an MCP server manually:
        "mcp": { "seamlock": { "type": "local", "command": ["seamlock", "mcp"] } }

      See https://github.com/lucas-rus/seamlock#mcp-integration
    EOS
  end

  test do
    assert_match "seamlock #{version}", shell_output("#{bin}/seamlock --version")
  end
end
