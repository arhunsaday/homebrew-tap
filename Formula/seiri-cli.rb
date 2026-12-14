class SeiriCli < Formula
  desc "Capture to Seiri from the terminal (bd) and its local MCP server"
  homepage "https://seiri.cc"
  url "https://github.com/arhunsaday/seiri-releases/releases/download/v0.1.0/seiri-cli-0.1.0.tar.gz"
  sha256 "cde2b8fef20a54ede5005d3d2e004b80dd27fca17ad68bc3721b05a66a882422"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on "node"

  def install
    libexec.install "cli", "mcp"
    node = Formula["node"].opt_bin/"node"
    (bin/"bd").write <<~SH
      #!/bin/bash
      exec "#{node}" "#{libexec}/cli/bd.mjs" "$@"
    SH
    (bin/"seiri-mcp").write <<~SH
      #!/bin/bash
      exec "#{node}" "#{libexec}/mcp/main.mjs" "$@"
    SH
  end

  def caveats
    <<~EOS
      Sign in once with:
        bd login
      The local MCP server reads a personal token from SEIRI_TOKEN.
      The remote MCP server needs no install: https://mcp.seiri.cc/mcp
    EOS
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/bd --version")
    assert_match "Seiri", shell_output("#{bin}/bd --help")
  end
end
