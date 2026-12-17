class Routekit < Formula
  desc "Route internal DNS suffixes and backend networks through a macOS network service"
  homepage "https://github.com/thanhnd1o2/routekit"
  url "https://github.com/thanhnd1o2/routekit/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "6ef9c4bef8d6699bb7d6e6342e530c0d47dda6d506788245a524f26c5e0d8fc9"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/routekit"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/routekit unknown-command 2>&1", 2)
  end
end
