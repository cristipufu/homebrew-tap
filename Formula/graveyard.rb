class Graveyard < Formula
  desc "Coordinate coding agents in native Ghostty terminals"
  homepage "https://github.com/cristipufu/graveyard"
  url "https://github.com/cristipufu/graveyard/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "3971b1bbed599fb7b0ef1d50abb0a4491138152bd462b626932933308e5cd915"
  license "MIT"

  bottle do
    root_url "https://github.com/cristipufu/homebrew-tap/releases/download/graveyard-v0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "d6a124ee77399958b5e353ec18ca138422a3848b33ff7a7b0d310dd122ee8062"
  end

  depends_on "rust" => :build
  depends_on :macos

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
    system "cargo", "run", "--offline", "--locked", "--example", "notices", "--", "THIRD_PARTY_NOTICES.txt"
    pkgshare.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
    doc.install "README.md", "CONTRIBUTING.md", "docs"
  end

  def caveats
    <<~EOS
      Enable recovery for your account:
        graveyard setup --dry-run
        graveyard setup

      Open a new Ghostty tab and allow Automation access when prompted.
      Inspect capture with: graveyard status

      After upgrading, rerun graveyard setup.

      Before removing Graveyard, remove its account integration:
        graveyard uninstall
        brew uninstall graveyard

      Saved conversation state is retained.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/graveyard --version")
    %w[
      ZDOTDIR XDG_CONFIG_HOME CODEX_HOME CLAUDE_CONFIG_DIR GROK_HOME
      OPENCODE_CONFIG_DIR OPENCODE_TUI_CONFIG
    ].each { |key| ENV.delete(key) }
    system bin/"graveyard", "--state-dir", testpath/"state", "setup", "--dry-run", "--no-launch"
    refute_path_exists testpath/"state"
  end
end
