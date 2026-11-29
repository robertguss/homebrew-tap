class Arvo < Formula
  desc "Calm, batteries-included Inertia v2 web framework for Mo with native Auth and SQLite/MoDB"
  homepage "https://github.com/robertguss/arvo"
  url "https://github.com/robertguss/arvo/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "316543a71556d504baed44f84af9e901905827c56244c2520e7f328bb945341c"
  version "0.7.2"
  license "MIT"

  head "https://github.com/robertguss/arvo.git", branch: "main"

  depends_on "robertguss/tap/mo"
  depends_on "robertguss/tap/modb"
  depends_on "robertguss/tap/mobrowse"

  def install
    libexec.install "mo.toml", "lib", "cmd", "packages", "bin"
    chmod 0755, libexec/"bin/arvo"

    inreplace libexec/"packages/arvo-modb/mo.toml",
              'modb = { path = "../../../modb" }',
              %(modb = { path = "#{Formula["modb"].opt_libexec}" })
    inreplace libexec/"packages/arvo-modb/cmd/backup/mo.toml",
              'modb = { path = "../../../../../modb" }',
              %(modb = { path = "#{Formula["modb"].opt_libexec}" })
    inreplace libexec/"packages/arvo-mobrowse/mo.toml",
              'mobrowse = { path = "../../../mobrowse" }',
              %(mobrowse = { path = "#{Formula["mobrowse"].opt_libexec}" })
    inreplace libexec/"packages/arvo-mobrowse/tests/mo.toml",
              'mobrowse = { path = "../../../../mobrowse" }',
              %(mobrowse = { path = "#{Formula["mobrowse"].opt_libexec}" })

    (bin/"arvo").write_env_script libexec/"bin/arvo",
      ARVO_ROOT: libexec,
      MO: Formula["mo"].opt_bin/"mo",
      MODB_PATH: Formula["modb"].opt_libexec,
      MOBROWSE_PATH: Formula["mobrowse"].opt_libexec

    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match "Arvo Verification & Testing CLI", shell_output("#{bin}/arvo --help")
    system bin/"arvo", "new", "smoke-app", "--dir", testpath/"smoke-app"
    assert_match Formula["modb"].opt_libexec.to_s, (testpath/"smoke-app/mo.toml").read
    system Formula["mo"].opt_bin/"mo", "check", testpath/"smoke-app/main.mo"
    system bin/"arvo", "studio", "--app", "smoke-app", "--dry-run"
    system bin/"arvo", "new", "bp-smoke", "--blueprint", "client-portal", "--db", "sqlite", "--dir", "bp-smoke"
    system Formula["mo"].opt_bin/"mo", "check", testpath/"bp-smoke/main.mo"
    system bin/"arvo", "new", "mobrowse-smoke", "--mobrowse", "--dir", testpath/"mobrowse-smoke"
    assert_match Formula["mobrowse"].opt_libexec.to_s, (testpath/"mobrowse-smoke/mo.toml").read
    assert_predicate testpath/"mobrowse-smoke/test-mobrowse-e2e.mo", :exist?
  end
end
