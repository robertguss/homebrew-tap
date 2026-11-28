class Arvo < Formula
  desc "Calm, batteries-included Inertia v2 web framework for Mo with native Auth and SQLite/MoDB"
  homepage "https://github.com/robertguss/arvo"
  url "https://github.com/robertguss/arvo/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "3d95c147e5d133c81d52e14452451ba4cce16344a9cd2fe664fda9977e12c888"
  version "0.2.0"
  license "MIT"

  head "https://github.com/robertguss/arvo.git", branch: "main"

  depends_on "robertguss/tap/mo"
  depends_on "robertguss/tap/modb"

  def install
    libexec.install "mo.toml", "lib", "cmd", "packages", "bin"
    chmod 0755, libexec/"bin/arvo"

    inreplace libexec/"packages/arvo-modb/mo.toml",
              'modb = { path = "../../../modb" }',
              %(modb = { path = "#{Formula["modb"].opt_libexec}" })
    inreplace libexec/"packages/arvo-modb/cmd/backup/mo.toml",
              'modb = { path = "../../../../../modb" }',
              %(modb = { path = "#{Formula["modb"].opt_libexec}" })

    (bin/"arvo").write_env_script libexec/"bin/arvo",
      ARVO_ROOT: libexec,
      MO: Formula["mo"].opt_bin/"mo",
      MODB_PATH: Formula["modb"].opt_libexec

    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match "Arvo Verification & Testing CLI", shell_output("#{bin}/arvo --help")
    system bin/"arvo", "new", "smoke-app", "--dir", testpath/"smoke-app"
    assert_match Formula["modb"].opt_libexec.to_s, (testpath/"smoke-app/mo.toml").read
    system Formula["mo"].opt_bin/"mo", "check", testpath/"smoke-app/main.mo"
  end
end
