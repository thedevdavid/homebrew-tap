class Sage < Formula
  desc "Local-only LLM usage tracker (API keys + subscriptions)"
  homepage "https://github.com/thedevdavid/sage"
  url "https://github.com/thedevdavid/sage/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "75a0f1ffc346353f8d0ac80e11a3811733e8dc33493db8b85191f6afe164d1fd"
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
