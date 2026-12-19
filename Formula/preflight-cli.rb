class PreflightCli < Formula
  desc "Inspect, scope, share and verify AI coding setups (CLI and terminal UI)"
  homepage "https://preflight.arhun.fr"
  url "https://github.com/arhunsaday/preflight/releases/download/v0.2.1/arhunsaday-preflight-0.2.1.tgz"
  sha256 "6df2fefaebd09cd4d7a2c3d906d8cd3b28ec054eaa06fbf782e2163b6b3968eb"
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
