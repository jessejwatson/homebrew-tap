class Snapdunk < Formula
  desc "Snapshot an install and package the changes as a macOS .pkg or .dmg"
  homepage "https://github.com/jessejwatson/snapdunk"
  url "https://github.com/jessejwatson/snapdunk/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c0569394d5a0945e871531e57fa86dfc2cf1b1d9482d7e4d82a35d432b928a02"
  license "MIT"

  livecheck do
    url :stable
    strategy :git
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "go" => :build
  depends_on :macos

  def install
    ldflags = "-s -w -X github.com/jessejwatson/snapdunk/internal/version.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/snapdunk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snapdunk --version")
  end
end
