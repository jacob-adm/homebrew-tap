class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.12.2/glassbox-0.12.2-aarch64-apple-darwin.tar.gz"
      sha256 "bfffcf8a2e3e6aa84c275286f6cf6ef8538d291a4af9fe74ce76e7e99bcae689"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.12.2/glassbox-0.12.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49eace9abfbe8c1ae6a6f745fcbd9f356c58d2eb85f41e176ffa259c04ede08c"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.12.2/glassbox-0.12.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17fe64d9c375c8ff7a7ea4d4fed9a7be639a119b64d5e520a4a8a946e8a41ec6"
    end
  end

  def install
    bin.install "glassbox"
  end

  test do
    assert_match "usage: glassbox", shell_output("#{bin}/glassbox 2>&1", 2)
    assert_equal "glassbox #{version}", shell_output("#{bin}/glassbox --version").strip
    assert_match "\"findings\":", shell_output("#{bin}/glassbox reach --json --home #{testpath}")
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
