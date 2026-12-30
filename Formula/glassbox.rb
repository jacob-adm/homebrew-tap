class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.12.0/glassbox-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "0de134313c026e5075001fbda1d2465cc2646ef5037cc0f46267e2c3c847ab0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.12.0/glassbox-0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf2416b784958bed26b4f89952bec63bf93021f785f0522f00710a90e98178a7"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.12.0/glassbox-0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65b541e1077c37288605238efa2320d91366b231a02b7b5cb839486df9ed99ea"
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
    (testpath/"t.jsonl").write "{\"type\":\"assistant\",\"message\":{\"content\":[]}}\n"
    system bin/"glassbox", "watch", testpath/"t.jsonl", "--once", "--home", testpath
  end
end
