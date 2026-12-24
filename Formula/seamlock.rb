class Seamlock < Formula
  desc "Contract-level coherence and smart merging for parallel AI coding agents"
  homepage "https://github.com/lucas-rus/seamlock"
  version "0.4.53"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "59f525f9ad2b8e7ad592b53b8098f0361ce6829478b3d17ebca32015364fc3d3"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "7f203ca7d1e70cad10015b98b61d8399f3a902968291804a9e68bbd027c7926e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4ee1b89beb957456f66e046aeee9fea4a4490424f0fbcca9f6a0ae02dc8ec4e"
    end
    on_intel do
      url "https://github.com/lucas-rus/seamlock/releases/download/v#{version}/seamlock-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3590f6dae9535b36d9752c7a0996be0c76c9b41861f75463cd41960e0304c7d"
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
