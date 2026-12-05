class Dana < Formula
  desc "Fast, private, database-native data language with PII/FERPA tracking"
  homepage "https://github.com/robertguss/dana"
  version "0.7-archive"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/dana.git", branch: "main"
    depends_on "pkg-config" => :build
    depends_on "rust" => :build
  end

  depends_on "openssl@3"
  depends_on "zstd"
  uses_from_macos "sqlite"
  uses_from_macos "zlib"

  on_macos do
    on_arm do
      url "https://github.com/robertguss/dana/releases/download/v0.7-archive/dana-v0.7-archive-aarch64-macos.tar.gz"
      sha256 "76457cca5555379f2e41808d2c203cd1b3b6f474b894a03f8ecd0737e601a64f"
    end

    on_intel do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.7-archive.tar.gz"
      sha256 "4dd467d483e7a0407698778ba0f42f60ef462e7e1bbbcf0d98416c8c97ac25a0"
      depends_on "pkg-config" => :build
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/dana/releases/download/v0.7-archive/dana-v0.7-archive-x86_64-linux.tar.gz"
      sha256 "9268b4c7c758ca4c8ccc10b56b1cba4c174d991b66546a953af5da3c55beeed3"
    end

    on_arm do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.7-archive.tar.gz"
      sha256 "4dd467d483e7a0407698778ba0f42f60ef462e7e1bbbcf0d98416c8c97ac25a0"
      depends_on "pkg-config" => :build
      depends_on "rust" => :build
    end
  end

  def install
    if File.exist?("Cargo.toml")
      ENV.prepend_path "PKG_CONFIG_PATH", Formula["openssl@3"].opt_lib/"pkgconfig"
      ENV.prepend_path "PKG_CONFIG_PATH", Formula["zstd"].opt_lib/"pkgconfig"
      system "cargo", "install", *std_cargo_args
    else
      bin.install "dana"
    end
    doc.install "README.md", "LICENSE-MIT", "LICENSE-APACHE"
  end

  test do
    if build.head?
      assert_match(/\Adana v\d+\.\d+\.\d+/, shell_output("#{bin}/dana --version"))
    else
      assert_match "dana v#{version}", shell_output("#{bin}/dana --version")
    end

    (testpath/"hello.dana").write <<~DANA
      module Hello

      fn double(x: Int) : Int
        x * 2
      end

      test "smoke"
        assert double(21) == 42
      end
    DANA

    system bin/"dana", "test", testpath/"hello.dana"
  end
end
