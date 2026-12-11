class QuaverBeta < Formula
  desc "Sync a Navidrome library to a Quaver music player (beta channel)"
  homepage "https://github.com/jessejwatson/rockbox"
  url "https://github.com/jessejwatson/rockbox/releases/download/v0.2.0-beta.4/quaver-companion-0.2.0-beta.4.tar.gz"
  version "0.2.0-beta.4"
  sha256 "70f5bd0a0311bb55fb280d9bd7937ae1a4e5969868cb34316441197f9fbef57b"
  license "GPL-2.0-or-later"

  depends_on "go" => :build

  conflicts_with "quaver", because: "both install the `quaver` binary"

  def install
    ldflags = %W[
      -s -w
      -X main.Version=#{version}
      -X quaver/internal/config.DefaultUpdateFeed=https://api.github.com/repos/jessejwatson/rockbox/releases/latest
      -X quaver/internal/config.DefaultChannel=beta
    ]
    system "go", "build", *std_go_args(output: bin/"quaver", ldflags:), "./cmd/quaver"
  end

  def caveats
    <<~EOS
      Run `quaver` to add your Navidrome server and set up your card.
      Beta channel: `quaver install` and the Updates screen install the
      newest firmware release, including prereleases.
      To sync automatically whenever the card is plugged in:
        brew services start quaver-beta
    EOS
  end

  service do
    run [opt_bin/"quaver", "agent"]
    keep_alive true
    log_path var/"log/quaver-beta-agent.log"
    error_log_path var/"log/quaver-beta-agent.log"
  end

  test do
    assert_match "quaver #{version} (channel beta)", shell_output("#{bin}/quaver version")
  end
end
