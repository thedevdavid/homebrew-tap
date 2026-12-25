class Sage < Formula
  desc "Local-only LLM usage tracker (API keys + subscriptions)"
  homepage "https://github.com/thedevdavid/sage"
  url "https://github.com/thedevdavid/sage/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "f51ba41ff01ce8c1e18b6029b9d759fa22541a02d93833695cfca9ec95f9071b"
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
