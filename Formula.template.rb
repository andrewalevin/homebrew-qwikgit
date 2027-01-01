class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/@TAG@.tar.gz"
  sha256 "@SHA256@"
  version "@VERSION@"
  license "MIT"

  depends_on "python"

  resource "setup" do
    url "https://raw.githubusercontent.com/andrewalevin/homebrew-qwikgit/main/Formula/setup.sh"
    sha256 "@SETUP_SHA256@"
  end

  def install
    libexec.install "qwikgit.sh"
    libexec.install "bin"
    libexec.install "lib"

    resource("setup").stage do
      libexec.install "setup.sh"
    end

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