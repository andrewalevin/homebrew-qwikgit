class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/@TAG@.tar.gz"
  sha256 "@SHA256@"
  version "@VERSION@"
  license "MIT"

  depends_on "python"

  resource "setup" do
    url "@SETUP_URL@"
    sha256 "@SETUP_SHA256@"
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