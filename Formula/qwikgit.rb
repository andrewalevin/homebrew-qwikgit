class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/v0.1.64.tar.gz"
  sha256 "8738af8850e0d2e35beac99ffd8f1172ab4a3fdf9b72e165d8fc8e935297886a"
  version "0.1.64"
  license "MIT"

  depends_on "python"

  resource "setup" do
    url "https://raw.githubusercontent.com/andrewalevin/homebrew-qwikgit/6933da97ba4c4194227010322d323f7bea2045ca/Formula/magic-setup.sh"
    sha256 "c84deee70623346aeefca429b5b517726edbc095263f3d046e57c91ca303b46a"
  end

  def install
    libexec.install "qwikgit.sh"
    libexec.install "bin"
    libexec.install "lib"

    resource("setup").stage do
      libexec.install "magic-setup.sh"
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
    (libexec/"magic-setup.sh").chmod 0755

    (bin/"qwikgit").write <<~BASH
      #!/bin/bash
      exec "#{libexec}/qwikgit.sh" "$@"
    BASH

    (bin/"qw").write <<~BASH
      #!/bin/bash
      exec "#{bin}/qwikgit" "$@"
    BASH

    (bin/"qwikgit-magic-setup").write <<~BASH
      #!/bin/bash
      exec "#{libexec}/magic-setup.sh" "$@"
    BASH
  end

  def caveats
    <<~EOS
      QwikGit is installed!

      To configure magic commands:

        qwikgit-magic-setup
    EOS
  end

  test do
    assert_match "QwikGit", shell_output("#{bin}/qwikgit 2>&1", 1)
    assert_predicate bin/"qw", :executable?
    assert_predicate bin/"qwikgit-magic-setup", :executable?
  end
end