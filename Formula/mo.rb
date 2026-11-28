class Mo < Formula
  desc "AI-first systems programming language with built-in capabilities, testing, and web server"
  homepage "https://github.com/robertguss/mo"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/mo.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/mo/releases/download/v0.4.1/mo-v0.4.1-aarch64-macos.tar.gz"
      sha256 "9f426d4da06cf0fda639ef26f9568156fb66a68a26c39e1e231b828b51938f0f"
    end

    on_intel do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.4.1.tar.gz"
      sha256 "1a5766c393f7f0c066a0b6e5bb58b6b7e5a89273c38f6cbbe0bfc23a90e92d10"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/mo/releases/download/v0.4.1/mo-v0.4.1-x86_64-linux.tar.gz"
      sha256 "8afaf032fe2098b997b202bb09929403e032874ed0b0b4a00d8fef8b7604e5c9"
    end

    on_arm do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.4.1.tar.gz"
      sha256 "1a5766c393f7f0c066a0b6e5bb58b6b7e5a89273c38f6cbbe0bfc23a90e92d10"
      depends_on "rust" => :build
    end
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args(path: "crates/mo-cli")
    else
      bin.install "mo"
    end
    doc.install "README.md", "LICENSE-MIT", "LICENSE-APACHE"
  end

  test do
    if build.head?
      assert_match(/\Amo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
    else
      assert_match "mo #{version}", shell_output("#{bin}/mo --version")
    end

    (testpath/"hello.mo").write <<~MO
      module Hello

      fn double(x: Int) : Int
        x * 2
      end

      test "smoke"
        assert double(21) == 42
      end
    MO

    system bin/"mo", "test", testpath/"hello.mo"
  end
end
