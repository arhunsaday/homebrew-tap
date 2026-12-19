class PreflightCli < Formula
  desc "Inspect, scope, share and verify AI coding setups (CLI and terminal UI)"
  homepage "https://preflight.arhun.fr"
  url "https://github.com/arhunsaday/preflight/releases/download/v0.3.0/arhunsaday-preflight-0.3.0.tgz"
  sha256 "7ef72fee4219aae8a71bb809fc0369f8e1925ad61cb171a316f218d61fc15825"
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
