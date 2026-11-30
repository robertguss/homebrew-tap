class Codeknife < Formula
  desc "Swiss Army Knife for deterministic code quality, autofix, security, and MCP"
  homepage "https://github.com/robertguss/codeknife"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/codeknife.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/codeknife/releases/download/v0.1.0/codeknife-v0.1.0-aarch64-macos.tar.gz"
      sha256 "5435289f8679759af2820b4a4c24aae502493067cb47c684a4d77890c319de03"
    end

    on_intel do
      url "https://github.com/robertguss/codeknife/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "06f0a90ce2c8edeb374118838a45434a816d5fdc3d70dbbf2eede2a752dbb64a"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/codeknife/releases/download/v0.1.0/codeknife-v0.1.0-x86_64-linux.tar.gz"
      sha256 "f2b3d561711a2872fc5b07854bb01530431f10845ce4ba66637ba977892a8a0b"
    end

    on_arm do
      url "https://github.com/robertguss/codeknife/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "06f0a90ce2c8edeb374118838a45434a816d5fdc3d70dbbf2eede2a752dbb64a"
      depends_on "rust" => :build
    end
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args(path: "crates/codeknife-cli")
    else
      bin.install "codeknife"
    end
    doc.install "README.md", "LICENSE-MIT", "LICENSE-APACHE"
  end

  test do
    if build.head?
      assert_match(/\Acodeknife \d+\.\d+\.\d+/, shell_output("#{bin}/codeknife --version"))
    else
      assert_match "codeknife #{version}", shell_output("#{bin}/codeknife --version")
    end

    (testpath/"src").mkpath
    (testpath/"src/app.py").write "def add(a: int, b: int) -> int:\n    return a + b\n"
    system bin/"codeknife", "--no-cache", "--path", testpath, "check"
  end
end
