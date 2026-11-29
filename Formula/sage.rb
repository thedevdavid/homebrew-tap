class Sage < Formula
  desc "Local-only LLM usage tracker (API keys + subscriptions)"
  homepage "https://github.com/thedevdavid/sage"
  url "https://github.com/thedevdavid/sage/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "7335fc95600ad1fde129b3a19c92b71b7e46a4096fde6b378d4075ae03621ab0"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "cli/bin", "cli/src", "skills", "cli/package.json"
    (bin/"sage").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/bin/sage.js" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sage version")
    assert_match "reset day", shell_output("#{bin}/sage cycle")
  end
end
