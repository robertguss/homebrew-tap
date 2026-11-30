class Codeknife < Formula
  desc "Swiss Army Knife for deterministic code quality, autofix, security, and MCP"
  homepage "https://github.com/robertguss/codeknife"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/codeknife.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/codeknife/releases/download/v0.2.0/codeknife-v0.2.0-aarch64-macos.tar.gz"
      sha256 "7de2b3f2a7b8b97830dc981162cae7ca3d1f328a552872a41e8d5b26dbd80c08"
    end

    on_intel do
      url "https://github.com/robertguss/codeknife/archive/refs/tags/v0.2.0.tar.gz"
      sha256 "78ef86c9bee6f4f6fae15758f07677c9e624d5db745f66e58eb567dc844719f4"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/codeknife/releases/download/v0.2.0/codeknife-v0.2.0-x86_64-linux.tar.gz"
      sha256 "02bb76919054b9fee94e9687c3e0ebbd3b49442eee77dfe1d9d7143f043bbe69"
    end

    on_arm do
      url "https://github.com/robertguss/codeknife/archive/refs/tags/v0.2.0.tar.gz"
      sha256 "78ef86c9bee6f4f6fae15758f07677c9e624d5db745f66e58eb567dc844719f4"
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
