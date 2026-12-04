class Snapdunk < Formula
  desc "Snapshot an install and package the changes as a macOS .pkg or .dmg"
  homepage "https://github.com/jessejwatson/snapdunk"
  url "https://github.com/jessejwatson/snapdunk/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "e63799ec7993ceef37b07f4e16d07940c701b00e4a26a6e58bbd8d28546d15b6"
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
