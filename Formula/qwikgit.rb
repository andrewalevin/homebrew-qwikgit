
class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/v0.1.22.tar.gz"
  sha256 "5b051631149df2fc91a8193b1f0642a27c4c4a6f52919d6a0f0dbf8d78d438eb"
  version "0.1.22"
  license "MIT"

  depends_on "python"

  def install
    libexec.install "qwikgit.sh", "bin", "lib"

    # Ensure Core scripts are executable
    # ADD 🟢️
    (libexec/"qwikgit.sh").chmod 0755
    (libexec/"bin/git-add-commit-push.sh").chmod 0755
    (libexec/"bin/git-add-commit-push-tag.sh").chmod 0755
    (libexec/"bin/git-add-commit-push-tag-release.sh").chmod 0755


    (bin/"qwikgit").write <<~BASH
      #!/bin/bash
      exec "#{libexec}/qwikgit.sh" "$@"
    BASH

    (bin/"12").write <<~BASH
      #!/bin/bash
      exec "#{bin}/qwikgit" 12 "$@"
    BASH

    (bin/"23").write <<~BASH
      #!/bin/bash
      exec "#{bin}/qwikgit" 23 "$@"
    BASH
  end

  test do
    assert_match "QwikGit", shell_output("#{bin}/qwikgit 2>&1", 1)
  end
end
