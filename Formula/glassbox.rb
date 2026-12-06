class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.7.2/glassbox-0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "e6823ef771d2959cf1aaffb8f4e610d8278c3e8df7b72098b8092bf2385e4987"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.7.2/glassbox-0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5696dbfc2b9794f3d0141adba9f164b98d5af4e74985fed5a5b303f51aee979"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.7.2/glassbox-0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fedfa3e99cbce346ecb90a3caf189767357663f262f591edc2cff2c8f94e417"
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
