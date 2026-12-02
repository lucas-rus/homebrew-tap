class Seamlock < Formula
  desc "Contract-level coherence and smart merging for parallel AI coding agents"
  homepage "https://github.com/lucas-rus/seamlock"
  version "0.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b55ab5dce464e615cebe05992e321182066df0b8618d01e51fa3fbc9d30c4960"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "54c10d11070b85dea4455def45f9bd05e6f50b4bb2c0eb80b1dea2d06afebb99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5227eea4d4fe08aba9c7c2a71007ef4b36844b01f5fe8e41a14f11d2b3075744"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "185dc8b6d6051075c8b06b62c8de5acee93cb496e1c7fd1de634cd5329d809f6"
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
