class SeiriCli < Formula
  desc "Capture to Seiri from the terminal (seiri) and its local MCP server"
  homepage "https://seiri.cc"
  url "https://github.com/arhunsaday/seiri-releases/releases/download/v0.2.0/seiri-cli-0.2.0.tar.gz"
  sha256 "0a10784ab86337a588c490cdd0dcac8f411c556ca288db9cd60fdab518219afe"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on "node"

  def install
    libexec.install "cli", "mcp"
    node = Formula["node"].opt_bin/"node"
    (bin/"seiri").write <<~SH
      #!/bin/bash
      exec "#{node}" "#{libexec}/cli/seiri.mjs" "$@"
    SH
    (bin/"seiri-mcp").write <<~SH
      #!/bin/bash
      exec "#{node}" "#{libexec}/mcp/main.mjs" "$@"
    SH
  end

  def caveats
    <<~EOS
      Sign in once with:
        seiri login
      The local MCP server reads a personal token from SEIRI_TOKEN.
      The remote MCP server needs no install: https://mcp.seiri.cc/mcp
    EOS
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/seiri --version"))
    assert_match "Seiri", shell_output("#{bin}/seiri --help")
  end
end
