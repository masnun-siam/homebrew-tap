class Amail < Formula
  desc "Apple Mail from the terminal: a JXA CLI, no daemon"
  homepage "https://github.com/masnun-siam/amail"
  # amail is a private repo: fetched over git with your GitHub credentials (gh auth setup-git).
  url "https://github.com/masnun-siam/amail.git",
      tag:      "v0.2.0",
      revision: "b98bc4f271684e8509fdce73031ff12875fbdd00"
  head "https://github.com/masnun-siam/amail.git", branch: "main"

  depends_on :macos

  def install
    # The shim finds its script at ../libexec/amail.js relative to its resolved path.
    bin.install "bin/amail"
    libexec.install "libexec/amail.js"
  end

  def caveats
    <<~EOS
      amail drives Mail.app over Apple Events. The first command prompts for
      Automation permission for the app that runs it (your terminal, or the
      Workbench daemon's launcher). Check with:
        amail doctor
    EOS
  end

  test do
    # Pure-helper self-test and version only: never touches Mail.app.
    assert_equal version.to_s, shell_output("#{bin}/amail --version").strip
    assert_match "selftest ok", shell_output("#{bin}/amail __selftest")
  end
end
