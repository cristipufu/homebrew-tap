class Acpee < Formula
  desc "Coordinate coding agents over MCP and ACP"
  homepage "https://github.com/cristipufu/acpee"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cristipufu/acpee/releases/download/v0.2.2/acpee-homebrew-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "d6e2af3e1b814f19d4299f541ebf1ec56fb2aafaff17cbeabfc59c3f05c55ed9"

      resource "claude-agent-acp" do
        url "https://github.com/agentclientprotocol/claude-agent-acp/releases/download/v0.113.0/claude-agent-acp-darwin-arm64.zip"
        sha256 "68064a101b35cb4b671861270909435c083fdcd35701043394d6e376b192b482"
      end
    end

    on_intel do
      url "https://github.com/cristipufu/acpee/releases/download/v0.2.2/acpee-homebrew-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "9bb7208347d677720e07684ac75d8cd09569535b2c08978c4d1c193e7377e775"

      resource "claude-agent-acp" do
        url "https://github.com/agentclientprotocol/claude-agent-acp/releases/download/v0.113.0/claude-agent-acp-darwin-x64.zip"
        sha256 "3ecfe12daa3171bc9a2dbdb07b616ac053e360aa548f69c61f051b8450d9078b"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cristipufu/acpee/releases/download/v0.2.2/acpee-homebrew-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7982cdb0d2fdb0d05221bfec06653f4553dfbbd4a2e5f9814a2a94a48e761d9a"

      resource "claude-agent-acp" do
        url "https://github.com/agentclientprotocol/claude-agent-acp/releases/download/v0.113.0/claude-agent-acp-linux-arm64.tar.gz"
        sha256 "b695145e2ef07bb8ff9ce8aa9277e5538ff834a6c625fc4b5710116ded228abf"
      end
    end

    on_intel do
      url "https://github.com/cristipufu/acpee/releases/download/v0.2.2/acpee-homebrew-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b66842642fe73c1c530e5a2929f140855db7e58d2e0cebee0053cb21f9a58ab"

      resource "claude-agent-acp" do
        url "https://github.com/agentclientprotocol/claude-agent-acp/releases/download/v0.113.0/claude-agent-acp-linux-x64.tar.gz"
        sha256 "493595c4caef6dfb5d20f187ae96f887188262a281b0db95bb794d1977ddaf02"
      end
    end
  end

  deny_network_access!

  def install
    bin.install "bin/acpee"
    libexec.install "libexec/acpee"
    pkgshare.install "share/acpee/licenses"
    resource("claude-agent-acp").stage do
      # Keep the forwarder to the user's Claude CLI supplied by acpee.
      (libexec/"acpee").install "claude-agent-acp"
    end
  end

  test do
    assert_equal "acpee #{version}", shell_output("#{bin}/acpee --version").strip
    status = JSON.parse(shell_output("#{bin}/acpee --state-dir #{testpath}/state status"))
    assert_equal "stopped", status.fetch("daemon")

    ENV["PATH"] = testpath.to_s
    ENV.delete("CODEX_PATH")
    ENV.delete("CLAUDE_CODE_EXECUTABLE")
    profiles = -> { JSON.parse(shell_output("#{bin}/acpee profiles")).to_h { |row| [row.dig("profile", "id"), row] } }
    missing = profiles.call
    %w[codex claude].each do |cli|
      assert_equal false, missing.fetch(cli).fetch("available")
      assert_match cli, missing.fetch(cli).fetch("unavailable_reason")
      (testpath/cli).write "#!/bin/sh\necho local-#{cli}\n"
      chmod 0755, testpath/cli
    end

    installed = profiles.call
    { "codex" => "codex-acp", "claude" => "claude-agent-acp" }.each do |cli, adapter|
      assert_equal true, installed.fetch(cli).fetch("available")
      assert_equal (libexec/"acpee"/adapter).realpath.to_s, installed.fetch(cli).fetch("resolved_binary")
      assert_equal (testpath/cli).to_s, installed.fetch(cli).fetch("resolved_cli")
    end
    ENV["CODEX_PATH"] = (testpath/"codex").to_s
    ENV["ACPEE_CLAUDE_CLI"] = (testpath/"claude").to_s
    assert_equal "local-codex", shell_output("#{libexec}/acpee/codex-acp cli --help").strip
    assert_equal "local-claude", shell_output("#{libexec}/acpee/claude-agent-acp --cli --version").strip
  end
end
