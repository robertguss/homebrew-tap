class Mobrowse < Formula
  desc "Pure-Mo web browser engine, CLI/REPL, live canvas viewer, MCP server, and Arvo E2E driver"
  homepage "https://github.com/robertguss/mobrowse"
  url "https://github.com/robertguss/mobrowse/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "80ac596f9cf42428ac2a62c99a10e30c1fae8d0f785383d9bfc4c257a0fddd00"
  version "0.7.0"
  license "MIT"

  head "https://github.com/robertguss/mobrowse.git", branch: "main"

  depends_on "robertguss/tap/mo"

  def install
    libexec.install "mo.toml", "src", "cmd", "viewer", "examples"
    doc.install "README.md", "LICENSE"

    (bin/"mobrowse").write <<~SH
      #!/bin/sh
      exec "#{Formula["mo"].opt_bin}/mo" run "#{libexec}/cmd/mobrowse.mo" "$@"
    SH
    chmod 0755, bin/"mobrowse"

    (bin/"mobrowse-viewer").write <<~SH
      #!/bin/sh
      exec "#{Formula["mo"].opt_bin}/mo" serve "#{libexec}/viewer/main.mo" "$@"
    SH
    chmod 0755, bin/"mobrowse-viewer"
  end

  test do
    assert_match "MoBrowse", shell_output("#{bin}/mobrowse --help")

    (testpath/"mo.toml").write <<~TOML
      [package]
      name = "mobrowse-smoke"
      version = "0.1.0"

      [dependencies]
      mobrowse = { path = "#{opt_libexec}" }
    TOML

    (testpath/"smoke.mo").write <<~MO
      module Smoke
      use Mobrowse.Arvo

      test "smoke"
        b = Arvo.new()
        assert Arvo.url(b) == "about:mobrowse"
      end
    MO

    system Formula["mo"].opt_bin/"mo", "check", testpath/"smoke.mo"
  end
end
