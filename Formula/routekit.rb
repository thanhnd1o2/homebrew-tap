class Routekit < Formula
  desc "Route internal DNS suffixes and backend networks through a macOS network service"
  homepage "https://github.com/thanhnd1o2/routekit"
  url "https://github.com/thanhnd1o2/routekit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d2e009800156dc917653202dc606d5ed27abc33561ecf9920494664b8fbe3014"
  license "MIT"

  depends_on "go" => :build

  def install
    cd "routekit-0.1.0" do
      system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/routekit"
    end
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/routekit unknown-command", 2)
  end
end
