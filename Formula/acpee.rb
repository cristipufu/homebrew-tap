class Acpee < Formula
  desc "Coordinate coding agents over MCP and ACP"
  homepage "https://github.com/cristipufu/acpee"
  url "https://github.com/cristipufu/acpee/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "63e1a2d8577dafc64fca03f052d325c03697c30315fe28c13338d2f6d5a96de3"
  license "MIT"

  bottle do
    root_url "https://github.com/cristipufu/homebrew-tap/releases/download/acpee-v0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "ae864922484d45fa7d034969f81a3fe342645633213362991bbec5b5830eb53d"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_equal "acpee #{version}", shell_output("#{bin}/acpee --version").strip
    status = JSON.parse(shell_output("#{bin}/acpee --state-dir #{testpath}/state status"))
    assert_equal "stopped", status.fetch("daemon")
  end
end
