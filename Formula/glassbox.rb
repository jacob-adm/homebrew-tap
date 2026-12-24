class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.11.0/glassbox-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "13557485590680bd9704cf180f27306eede4232a17514cea6ddc9924dc46b6b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.11.0/glassbox-0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83301214008851ac775595ef3d448641d9b8bd37b4f2f7a46aa5c88bd27a043d"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.11.0/glassbox-0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "45885835a22d356e32d2c17623fd1b78d845977219a652f3edffb90e46b57cec"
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
