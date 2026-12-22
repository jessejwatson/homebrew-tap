class QuaverBeta < Formula
  desc "Sync a Navidrome library to a Quaver music player (beta channel)"
  homepage "https://github.com/jessejwatson/rockbox"
  url "https://github.com/jessejwatson/rockbox/releases/download/v0.2.0-beta.694/quaver-companion-0.2.0-beta.694.tar.gz"
  version "0.2.0-beta.694"
  sha256 "1b85f638b2aa50ba48df0841418ff0fa2eb8a9b7e9556f71c737bf5371ff2dd2"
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
      After `brew upgrade quaver-beta`, the background agent restarts itself as
      the new version within 5 minutes, or before its next sync (never in
      the middle of one). To restart it at once (and once after the upgrade
      that brings this, since an older agent doesn't restart itself):
        brew services restart quaver-beta
      On a Linux server without a desktop (over SSH), run instead
        quaver agent install
      which also keeps the agent running after you log out, and see
      "Linux server (headless)" in docs/quaver/INSTALL.md.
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
