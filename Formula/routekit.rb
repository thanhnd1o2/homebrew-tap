class Routekit < Formula
  desc "Route internal DNS suffixes and backend networks through a macOS network service"
  homepage "https://github.com/thanhnd1o2/routekit"
  url "https://github.com/thanhnd1o2/routekit/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "812b01cfd27c5a3710c0b1a54566aa0b761a040d9d49be98c735f43d8428038d"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/routekit"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/routekit unknown-command 2>&1", 2)
  end
end
