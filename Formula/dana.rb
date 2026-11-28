class Dana < Formula
  desc "Fast, private, database-native data language with PII/FERPA tracking"
  homepage "https://github.com/robertguss/dana"
  version "0.7.3"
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
      url "https://github.com/robertguss/dana/releases/download/v0.7.3/dana-v0.7.3-aarch64-macos.tar.gz"
      sha256 "a917e913177a1119317e5058f60ca49eb4a539cf00af6e55f3fcadaa0ae71945"
    end

    on_intel do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.7.3.tar.gz"
      sha256 "6affcf82015562080df41f38b0e40781d3e0e3554a9a6ba0294ce9c17b773fad"
      depends_on "pkg-config" => :build
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/dana/releases/download/v0.7.3/dana-v0.7.3-x86_64-linux.tar.gz"
      sha256 "a1566d472660dd391c5348987dd9e67f73aaf938e8178aada9ea43514a9622cd"
    end

    on_arm do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.7.3.tar.gz"
      sha256 "6affcf82015562080df41f38b0e40781d3e0e3554a9a6ba0294ce9c17b773fad"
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
