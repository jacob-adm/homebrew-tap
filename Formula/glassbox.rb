class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.13.0/glassbox-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "21e18b7fe1a46ed7386ae7b92f9248a3ef1a445ecdb07057788ddd16635cbe7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.13.0/glassbox-0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ec71ef6c2b0f2339ecdb07ec831c9cddfb43be04f76eb98dca2589efa42e660"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.13.0/glassbox-0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f808a1dde84f48243b80c9ec497b7e8fb0c5f02bb2e3b92801c4b28716fbb1d3"
    end
  end

  def install
    bin.install "glassbox"
  end

  test do
    assert_match "usage: glassbox", shell_output("#{bin}/glassbox 2>&1", 2)
    assert_equal "glassbox #{version}", shell_output("#{bin}/glassbox --version").strip
    assert_match "\"findings\":", shell_output("#{bin}/glassbox reach --json --home #{testpath}")
    # A coding agent's key file is listed; its contents are not.
    (testpath/".codex/.env").write "OPENAI_API_KEY=made-up"
    keys = shell_output("#{bin}/glassbox reach --home #{testpath}")
    assert_match %r{readable .*/\.codex/\.env}, keys
    refute_match "made-up", keys
    # Missing startup files in the writable test home can be created: a high finding, exit 1.
    audit = shell_output("#{bin}/glassbox reach --audit-json --home #{testpath}", 1)
    assert_match "glassbox.reach.write.creatable", audit
    # A folder named as off limits can be read here: a finding, exit 1.
    denied = shell_output("#{bin}/glassbox workload --deny #{testpath}", 1)
    assert_match "#{testpath} can be reached", denied
    ENV["DB_PASS"] = "Xk29fjq81mz"
    assert_match "DB_PASS looks like a secret", shell_output("#{bin}/glassbox workload", 1)
    (testpath/"t.jsonl").write "{\"type\":\"assistant\",\"message\":{\"content\":[]}}\n"
    system bin/"glassbox", "watch", testpath/"t.jsonl", "--once", "--home", testpath
  end
end
