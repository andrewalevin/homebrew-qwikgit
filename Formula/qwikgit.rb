class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/v0.1.62.tar.gz"
  sha256 "87cf5b422201b9d316dd309b8f1e0a52b1b61a91d37308e77f13eaf350ef7462"
  version "0.1.62"
  license "MIT"

  depends_on "python"

  resource "setup" do
    url "https://raw.githubusercontent.com/andrewalevin/homebrew-qwikgit/d9f1ed0f09ceecb6a9fc26709e01d0e6ba04e0cf/Formula/setup.sh"
    sha256 "c84deee70623346aeefca429b5b517726edbc095263f3d046e57c91ca303b46a"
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