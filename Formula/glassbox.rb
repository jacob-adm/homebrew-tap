class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.9.0/glassbox-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "a3e510f430cd2d76ac468d041f35634b8c6dc8f3e6d9703bbdc6dc52867f7f5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.9.0/glassbox-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cef426a3ecfd1ba602fbf4091454e07a76aeb6d87480007d285310f60f17d172"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.9.0/glassbox-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b7b1197184fc2d02627bcf5b1c9d55ad987a59a8a3fef629f13970d94bf2edc"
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
    (testpath/"t.jsonl").write "{\"type\":\"assistant\",\"message\":{\"content\":[]}}\n"
    system bin/"glassbox", "watch", testpath/"t.jsonl", "--once", "--home", testpath
  end
end
