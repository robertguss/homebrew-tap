class Mosh < Formula
  desc "Minimal, deterministic-first AI coding agent harness built natively in Mo, MoDB, Arvo, and Rust"
  homepage "https://github.com/robertguss/mosh"
  version "0.1.0"
  license "MIT"

  head do
    url "https://github.com/robertguss/mosh.git", branch: "main"
    depends_on "node" => :build
    depends_on "rust" => :build
  end

  depends_on "robertguss/tap/arvo"
  depends_on "robertguss/tap/mo"
  depends_on "robertguss/tap/modb"

  on_macos do
    on_arm do
      url "https://github.com/robertguss/mosh/releases/download/v0.1.0/mosh-v0.1.0-aarch64-macos.tar.gz"
      sha256 "3585d9f54dc1e4d384cb3924db9d35fd28de00c94556fbd1be6299d0b417d3c6"
    end

    on_intel do
      url "https://github.com/robertguss/mosh/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "2e91ca2b25659ee1d1a9df0d8251aaaef779eb6b5a8c23609601fc24e155cffd"
      depends_on "node" => :build
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/mosh/releases/download/v0.1.0/mosh-v0.1.0-x86_64-linux.tar.gz"
      sha256 "43406c8005096746995da666bbdcbe559f828904e05637c4057396f5a50479fb"
    end

    on_arm do
      url "https://github.com/robertguss/mosh/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "2e91ca2b25659ee1d1a9df0d8251aaaef779eb6b5a8c23609601fc24e155cffd"
      depends_on "node" => :build
      depends_on "rust" => :build
    end
  end

  def install
    if File.exist?("tui/Cargo.toml")
      system "cargo", "install", *std_cargo_args(path: "tui", root: libexec)
      cd "web/frontend" do
        system "npm", "ci"
        system "npm", "run", "build"
      end
    else
      (libexec/"bin").install "mosh"
    end

    libexec.install "mo.toml", "src"
    if File.directory?("web/frontend/dist")
      (libexec/"web/frontend").install "web/frontend/dist"
    end

    inreplace libexec/"mo.toml",
              'modb = { path = "../modb" }',
              %(modb = { path = "#{Formula["modb"].opt_libexec}" })
    inreplace libexec/"mo.toml",
              'arvo = { path = "../../Projects/arvo" }',
              %(arvo = { path = "#{Formula["arvo"].opt_libexec}" })

    (bin/"mosh").write_env_script libexec/"bin/mosh",
      MOSH_HOME: libexec,
      MO: Formula["mo"].opt_bin/"mo"

    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match "mosh", shell_output("#{bin}/mosh --version")
    assert_match "Mosh Doctor Report", shell_output("#{bin}/mosh doctor")
    system Formula["mo"].opt_bin/"mo", "check", opt_libexec/"src/main.mo"
  end
end
