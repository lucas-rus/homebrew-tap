class Seamlock < Formula
  desc "Contract-level coherence and smart merging for parallel AI coding agents"
  homepage "https://github.com/lucas-rus/seamlock"
  version "0.4.55"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "67eaa5256cbf1b879da1ff6d502439d6ec8f81da874ca8e1a599e8426cd4cd03"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "144bf118a0f3efcfaa0c9ca254fee3744209e5f12464bfcd218eb84e97d79452"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "593cc4896f083a22992cc3090c1cb98de5209b379027ef45ff6a0516babbc14c"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "697dc640d32977d577f2847f218e468bab94e1f3a42f0de5e00d306c6435b51c"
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
