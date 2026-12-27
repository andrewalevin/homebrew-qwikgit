
class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit"
  url "https://github.com/andrewalevin/qwikgit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "REPLACE_WITH_ARCHIVE_SHA256"
  license "MIT"

  depends_on "bash"

  def install
    libexec.install "qwikgit.sh", "bin", "lib"

    (bin/"qwikgit").write <<~BASH
      #!/bin/bash
      exec "#{libexec}/qwikgit.sh" "$@"
    BASH
  end

  test do
    assert_match "QwikGit", shell_output("#{bin}/qwikgit 2>&1", 1)
  end
end
