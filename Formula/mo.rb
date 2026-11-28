class Mo < Formula
  desc "AI-first systems programming language with built-in capabilities, testing, and web server"
  homepage "https://github.com/robertguss/mo"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/mo.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/mo/releases/download/v0.5.0/mo-v0.5.0-aarch64-macos.tar.gz"
      sha256 "981d5b1bdcbfe2d5fa47b91fa9700012641a3a5aee6e4a253427a37c8758f278"
    end

    on_intel do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.5.0.tar.gz"
      sha256 "6d40085c47239af8cf112673317d218a21b08f2a9da0f8feb7c37319e8bcab22"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/mo/releases/download/v0.5.0/mo-v0.5.0-x86_64-linux.tar.gz"
      sha256 "20bd1e42407dd74810a5af35af7b5c2fbaf07648c77e56d759645a84344c1cbe"
    end

    on_arm do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.5.0.tar.gz"
      sha256 "6d40085c47239af8cf112673317d218a21b08f2a9da0f8feb7c37319e8bcab22"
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
