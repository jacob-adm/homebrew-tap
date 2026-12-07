class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.8.0/glassbox-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "79f5ddb43f3ebd7d15fb6ee99c21f40b29a4504510de14efc661900addaad09a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.8.0/glassbox-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a4ad5b9762ed7717e8291774e1ca4253858135855ee77b4a56a6cb5d2f0a38e"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.8.0/glassbox-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97b10d98c09884aaa1f9c19dea4ff3ca7af83c45a4c1f096475c6b85a8aa46e8"
    end
  end

  def install
    bin.install "glassbox"
  end

  test do
    assert_match "usage: glassbox", shell_output("#{bin}/glassbox 2>&1", 2)
    assert_equal "glassbox #{version}", shell_output("#{bin}/glassbox --version").strip
    assert_match "\"findings\":", shell_output("#{bin}/glassbox reach --json --home #{testpath}")
    assert_match "audit-result/1", shell_output("#{bin}/glassbox reach --audit-json --home #{testpath}")
    (testpath/"t.jsonl").write "{\"type\":\"assistant\",\"message\":{\"content\":[]}}\n"
    system bin/"glassbox", "watch", testpath/"t.jsonl", "--once", "--home", testpath
  end
end
