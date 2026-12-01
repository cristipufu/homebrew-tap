class Acpee < Formula
  desc "Coordinate coding agents over MCP and ACP"
  homepage "https://github.com/cristipufu/acpee"
  url "https://github.com/cristipufu/acpee/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "9406414c79ec08736a66ca2ce26eb0b47c27c03fc535ee3afa57735a1199821a"
  license "MIT"

  bottle do
    root_url "https://github.com/cristipufu/homebrew-tap/releases/download/acpee-v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "7d6c1988886ce2a98ca9d09d9ebc2f563f731a8bb93ed514e4e130f52fc9d567"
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
