class Glassbox < Formula
  desc "Security and systems auditing for AI agents and local workloads"
  homepage "https://github.com/jacob-adm/glassbox"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.10.0/glassbox-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "1d3805629d1d6f2d2b8209477139c680c567ef47ccb4a0f706ef290d1c440f9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.10.0/glassbox-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8801ca1dce570507c0e2bc420f9c8df2882ddfebc24b1b74966d0403a724f0cc"
    end
    on_intel do
      url "https://github.com/jacob-adm/glassbox/releases/download/v0.10.0/glassbox-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66340ea0a5ac5b4b344cfea5296f889584769d512f618768e7f8dfab434f891e"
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
