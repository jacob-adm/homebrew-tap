class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.9.0/glassbox-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "9aab5b5207cb89b3bec7108747ab0f7fb7bed0d95dda0872d4d480314479c5c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.9.0/glassbox-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "731dfa78c1c7e8d56a48b4dd17845e055a630bb048ad7fa0c3de5907648e4e04"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.9.0/glassbox-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b88aea4cae45fa0f8fc1d09b1e7a014e21f03e5fa57270e737556d7e66a1e07"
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
