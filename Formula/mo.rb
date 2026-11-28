class Mo < Formula
  desc "AI-first systems programming language with built-in capabilities, testing, and web server"
  homepage "https://github.com/robertguss/mo"
  version "0.4.2"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/mo.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/mo/releases/download/v0.4.2/mo-v0.4.2-aarch64-macos.tar.gz"
      sha256 "8dd83ba74498b7dba372ff90a46d67c2883e4b83b6bf6097445c98a0c2b2a789"
    end

    on_intel do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.4.2.tar.gz"
      sha256 "9a16fc324b0ef8f82e3d5fc4c446ded04d0a50fd75295826aa97cb06c8339791"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/mo/releases/download/v0.4.2/mo-v0.4.2-x86_64-linux.tar.gz"
      sha256 "ef975c7ea1a9580479e11446ad6d0d0e8e18caf197f894308e7c2632f9a9300e"
    end

    on_arm do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.4.2.tar.gz"
      sha256 "9a16fc324b0ef8f82e3d5fc4c446ded04d0a50fd75295826aa97cb06c8339791"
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
