class PreflightCli < Formula
  desc "Inspect, scope, share and verify AI coding setups (CLI and terminal UI)"
  homepage "https://preflight.arhun.fr"
  url "https://github.com/arhunsaday/preflight/releases/download/v0.2.0/arhunsaday-preflight-0.2.0.tgz"
  sha256 "61a3abe7b8104870e7ca23133019e396d068bc9d1b7e25e9af84491f7fbad40e"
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
