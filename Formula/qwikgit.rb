class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/v0.1.60.tar.gz"
  sha256 "900599e9fe9aa9fbe3a288b1b33c1fce53a19360c2643e6cef89c5adff380d9e"
  version "0.1.60"
  license "MIT"

  depends_on "python"

  def install
    libexec.install "qwikgit.sh"
    libexec.install "bin"
    libexec.install "lib"
    libexec.install "Formula/setup.sh"

    %w[
      command-commit.sh
      command-release.sh
      command-tag.sh
    ].each do |script|
      path = libexec/"bin"/script
      raise "Missing required script: #{script}" unless path.file?
      path.chmod 0755
    end

    (libexec/"qwikgit.sh").chmod 0755
    (libexec/"setup.sh").chmod 0755

    (bin/"qwikgit").write <<~BASH
      #!/bin/bash
      exec "#{libexec}/qwikgit.sh" "$@"
    BASH

    (bin/"qw").write <<~BASH
      #!/bin/bash
      exec "#{bin}/qwikgit" "$@"
    BASH

    (bin/"qwikgit-setup").write <<~BASH
      #!/bin/bash
      exec "#{libexec}/setup.sh" "$@"
    BASH
  end

  test do
    assert_match "QwikGit", shell_output("#{bin}/qwikgit 2>&1", 1)
    assert_predicate bin/"qw", :executable?
    assert_predicate bin/"qwikgit-setup", :executable?
  end
end