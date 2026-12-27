class Qwikgit < Formula
  desc "Lightweight Git automation CLI"
  homepage "https://github.com/andrewalevin/qwikgit"
  url "https://github.com/andrewalevin/qwikgit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "28f528c739599c4c100db440b723cde6a1d0a41174812780045ebde4e2cc401c"
  license "MIT"

depends_on "python"

  def install
	  libexec.install "qwikgit.sh", "bin", "lib"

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

	    (bin/"qwikgit").chmod 0755
        (bin/"12").chmod 0755
        (bin/"23").chmod 0755
	end

  test do
    assert_match "QwikGit", shell_output("#{bin}/qwikgit 2>&1", 1)
  end
end
