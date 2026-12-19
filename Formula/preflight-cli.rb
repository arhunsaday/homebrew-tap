class PreflightCli < Formula
  desc "Inspect, scope, share and verify AI coding setups (CLI and terminal UI)"
  homepage "https://preflight.arhun.fr"
  url "https://github.com/arhunsaday/preflight/releases/download/v0.3.1/arhunsaday-preflight-0.3.1.tgz"
  sha256 "23a5c2003162dada62c447df2cb324ce20cf699249890e13631cb313b3a8b036"
  license "MIT"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/preflight --version")
    assert_match "doctor", shell_output("#{bin}/preflight --help")
  end
end
