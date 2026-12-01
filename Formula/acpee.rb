class Acpee < Formula
  desc "Coordinate coding agents over MCP and ACP"
  homepage "https://github.com/cristipufu/acpee"
  url "https://github.com/cristipufu/acpee/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "fbd161d0bc186da95bf69584a9c4d728548b552fa1dcafa6656485cf6b346997"
  license "MIT"

  bottle do
    root_url "https://github.com/cristipufu/homebrew-tap/releases/download/acpee-v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "9b22ec2056625234c877a07fb735e5232c0d7a6e83ed244d7eea2cf3d08b1882"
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
