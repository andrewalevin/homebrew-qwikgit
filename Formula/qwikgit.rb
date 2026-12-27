
class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/v0.1.17.tar.gz"
  sha256 "3c8e90abf624dc8dc33b81839012e073584d100bbc6b5ac0570576483725ed10"
  version "0.1.17"
  license "MIT"

  depends_on "python"

  def install
    libexec.install "qwikgit.sh", "bin", "lib"

    # Ensure Core scripts are executable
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
