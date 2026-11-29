class Mo < Formula
  desc "AI-first systems programming language with built-in capabilities, testing, and web server"
  homepage "https://github.com/robertguss/mo"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/mo.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/mo/releases/download/v0.6.1/mo-v0.6.1-aarch64-macos.tar.gz"
      sha256 "2b46ce58e9140606c48fe7e01b87ea725522bf1404650c626c9ce8c4850dc87c"
    end

    on_intel do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.6.1.tar.gz"
      sha256 "9054f620ae32f68f41140d6ab376ceb95a46cb624a53dc57dbe207285847fc28"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/mo/releases/download/v0.6.1/mo-v0.6.1-x86_64-linux.tar.gz"
      sha256 "148428c80f42972baf80fbed47451274225e267dd80fdb9e2060a383cbb365f8"
    end

    on_arm do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.6.1.tar.gz"
      sha256 "9054f620ae32f68f41140d6ab376ceb95a46cb624a53dc57dbe207285847fc28"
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
