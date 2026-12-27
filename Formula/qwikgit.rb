
class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "78a79b1938d2ac24e9bdfaf33ab1bec8100db2d3d73c2e4496c6916fec607cf2"
  version "0.1.1"
  license "MIT"

  depends_on "git"
  depends_on "python"

  def install
    # Install QwikGit Core
    libexec.install "qwikgit.sh", "bin", "lib"

    # Ensure Core scripts are executable
    (libexec/"qwikgit.sh").chmod 0755
    (libexec/"bin/git-add-commit-push.sh").chmod 0755
    (libexec/"bin/git-add-commit-push-tag.sh").chmod 0755

    # Main command: qwikgit
    (bin/"qwikgit").write <<~BASH
      #!/bin/bash
      exec "#{libexec}/qwikgit.sh" "$@"
    BASH

    # Alias: qw
    (bin/"qw").write <<~BASH
      #!/bin/bash
      exec "#{bin}/qwikgit" "$@"
    BASH

    # Alias: 12 -> qwikgit commit
    (bin/"12").write <<~BASH
      #!/bin/bash
      exec "#{bin}/qwikgit" commit "$@"
    BASH

    # Alias: 23 -> qwikgit tag
    (bin/"23").write <<~BASH
      #!/bin/bash
      exec "#{bin}/qwikgit" tag "$@"
    BASH

    # Set executable permissions
    %w[qwikgit qw 12 23].each do |command|
      (bin/command).chmod 0755
    end
  end

  test do
    assert_match "QwikGit", shell_output("#{bin}/qwikgit --help")
    assert_match "QwikGit", shell_output("#{bin}/qw --help")

    assert_predicate bin/"qwikgit", :executable?
    assert_predicate bin/"qw", :executable?
    assert_predicate bin/"12", :executable?
    assert_predicate bin/"23", :executable?
  end
end
