
class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit-core"
  url "https://github.com/andrewalevin/qwikgit-core/archive/refs/tags/v0.1.39.tar.gz"
  sha256 "7191d464431c39be0a4f59fdcbe1fc868ab51124e777d3a2147623a5788f63f0"
  version "0.1.39"
  license "MIT"

  depends_on "python"

  def install
    libexec.install "qwikgit.sh"
    libexec.install "bin"
    libexec.install "lib"

    %w[
      command-commit.sh
      command-release.sh
      command-tag.sh
    ].each do |script|
      path = libexec/"bin"/script
      raise "Missing required script: #{script}" unless path.file?
      path.chmod 0755
    end

    # Ensure Core scripts are executable
    # ADD 🟢️
    (libexec/"qwikgit.sh").chmod 0755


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
