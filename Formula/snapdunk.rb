class Snapdunk < Formula
  desc "Snapshot an install and package the changes as a macOS .pkg or .dmg"
  homepage "https://github.com/jessejwatson/snapdunk"
  url "https://github.com/jessejwatson/snapdunk/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "c7c756a14a066aa13f0d18f02cd465f319da2a0572e9886aa7fed95077a00580"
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
