class Mo < Formula
  desc "AI-first systems programming language with built-in capabilities, testing, and web server"
  homepage "https://github.com/robertguss/mo"
  version "0.9.5"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/mo.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/mo/releases/download/v0.9.5/mo-v0.9.5-aarch64-macos.tar.gz"
      sha256 "6fffc57ae6f6327ac18b26a02449cec7a234419d5c3921f6d4b7d359c870f0c6"
    end

    on_intel do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.9.5.tar.gz"
      sha256 "4a19b374893743d21a282189539707dae3bf4677b32b31fd7e0eab78920e942e"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/mo/releases/download/v0.9.5/mo-v0.9.5-x86_64-linux.tar.gz"
      sha256 "756f23586135b106ad52d0814088c2d93a92caa017fc32ba57c344d27ba4efa5"
    end

    on_arm do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.9.5.tar.gz"
      sha256 "4a19b374893743d21a282189539707dae3bf4677b32b31fd7e0eab78920e942e"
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
