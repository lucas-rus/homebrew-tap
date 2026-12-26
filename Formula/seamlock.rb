class Seamlock < Formula
  desc "Contract-level coherence and smart merging for parallel AI coding agents"
  homepage "https://github.com/lucas-rus/seamlock"
  version "0.4.54"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b5e38ec7f9816510db6b2c4f2fb0fb8dd939a84de6b6cee825b1b6d0fa706425"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "da3c32f8e9f4f9dcad9a2e3693ebb01b33f6c832d5ec773b3c02225d6cece517"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b570991afdb254e8ae7ded8d2b073b7e735b8f3619ae939b63e1df50c36bcef"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6943453cc65ead5adc2de1ac1a79ab18665d31cc1249ea3b240413acc08966e2"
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
