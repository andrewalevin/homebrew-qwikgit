class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/v0.1.66.tar.gz"
  sha256 "2a49137530bb0df87cc0b954a806205f8c64a5e5225e8158239789a246398e9e"
  version "0.1.66"
  license "MIT"

  depends_on "python"

  resource "setup" do
    url "https://raw.githubusercontent.com/andrewalevin/homebrew-qwikgit/71a35b7845e474fa0d816d4b5901a086993b9e18/Formula/magic-setup.sh"
    sha256 "374fc482ef2fea7ff3e542cd8a763df6995c797e1dff3d8bbd0ee5248e1699d6"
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
      command-pull.sh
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