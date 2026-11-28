class Modb < Formula
  desc "Embedded, single-file, crash-safe pure-Mo CoW B+Tree & multi-agent database"
  homepage "https://github.com/robertguss/modb"
  url "https://github.com/robertguss/modb/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "3e0302cfbcbf12c96fd899e8a8a83ba5074ab65842e392274f1ede4ca4f74ba5"
  version "0.9.0"

  head "https://github.com/robertguss/modb.git", branch: "main"

  depends_on "robertguss/tap/mo"

  def install
    libexec.install "mo.toml", "src", "tools", "examples"
    doc.install "README.md"

    (bin/"modb").write <<~SH
      #!/bin/sh
      exec "#{Formula["mo"].opt_bin}/mo" run "#{libexec}/src/modb/cli.mo" "$@"
    SH
    chmod 0755, bin/"modb"

    (bin/"modb-mcp").write <<~SH
      #!/bin/sh
      exec python3 "#{libexec}/tools/modb_mcp_server.py" "$@"
    SH
    chmod 0755, bin/"modb-mcp"
  end

  test do
    assert_match "modb - pure-Mo CoW B+Tree", shell_output("#{bin}/modb --help")

    (testpath/"mo.toml").write <<~TOML
      [package]
      name = "modb-smoke"
      version = "0.1.0"

      [dependencies]
      modb = { path = "#{opt_libexec}" }
    TOML

    (testpath/"smoke.mo").write <<~MO
      module Smoke
      use Modb

      fn main() : Int
        0
      end
    MO

    system Formula["mo"].opt_bin/"mo", "check", testpath/"smoke.mo"
  end
end
