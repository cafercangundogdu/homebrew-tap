class Ccaccounts < Formula
  desc "Run several Claude Code accounts side by side with a shared setup you choose"
  homepage "https://github.com/cafercangundogdu/ccaccounts"
  url "https://github.com/cafercangundogdu/ccaccounts.git",
      tag:      "v0.3.0",
      revision: "7cbe50af3dd56ef72e46671b5c54f87cb618a27a"
  license "MIT"
  head "https://github.com/cafercangundogdu/ccaccounts.git", branch: "main"

  depends_on "jq"

  def install
    bin.install "ccaccounts"
    pkgshare.install "plugin/skills"
  end

  def caveats
    <<~EOS
      Let Claude Code manage your accounts for you (optional):
        ccaccounts install-skill
      Then add your accounts:
        ccaccounts setup
    EOS
  end

  test do
    assert_match "ccaccounts #{version}", shell_output("#{bin}/ccaccounts version")
  end
end
