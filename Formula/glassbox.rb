class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.7.1/glassbox-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "4c43164be20b1aac90c64aae040857d7ebf9c5feeddb446efc35a91866c72c76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.7.1/glassbox-0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b7d03e8592ad96d12ccd462fc67a4675a526224720159ed0200fe8742e16ee8"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.7.1/glassbox-0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9dee3b2af55565e0e374aefa8c517ac89dedbd85f3642976da95a5882b78932"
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
