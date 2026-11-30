class ConcordTeam < Formula
  desc "See what your teammates' AIs are changing, while they change it"
  homepage "https://github.com/lucas-rus/concord/blob/teams/team/README.md"
  url "https://github.com/lucas-rus/concord/releases/download/team-v0.8.0/concord-team-0.8.0.tar.gz"
  sha256 "9e47f22d9138b7bff17fec9e05d35c2a8a62381ecd9ea59d8933fb8ba7dfb16f"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "lucas-rus/tap/concordmcp"
  uses_from_macos "python"

  def install
    bin.install "team/concord_team.py" => "concord-team"
  end

  def caveats
    <<~EOS
      concord-team reaches your teammates over Tailscale:
        brew install --cask tailscale   (then open it and log in)

      Start a team in your clone:   concord-team init
      Or join one:                  concord-team join <invite>
      Then:                         concord-team setup claude && concord-team up
    EOS
  end

  test do
    assert_match "concord-team #{version}", shell_output("#{bin}/concord-team --version")
  end
end
