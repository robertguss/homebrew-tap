class Dana < Formula
  desc "Fast, private, database-native data language with PII/FERPA tracking"
  homepage "https://github.com/robertguss/dana"
  version "0.7.2"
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
      url "https://github.com/robertguss/dana/releases/download/v0.7.2/dana-v0.7.2-aarch64-macos.tar.gz"
      sha256 "afdbc84ffab67690acdf1451afb1f8acad794dc6f06edcc086af2f83d24b47fe"
    end

    on_intel do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.7.2.tar.gz"
      sha256 "32f2b1efe6d71ed7966626e7e50cebf50c2d3fad074c695f8542b25acf2b59c2"
      depends_on "pkg-config" => :build
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/dana/releases/download/v0.7.2/dana-v0.7.2-x86_64-linux.tar.gz"
      sha256 "ac7f13dead2477fc4e900732cf2241704514d6d6d52df67d83468bd83f79bb0f"
    end

    on_arm do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.7.2.tar.gz"
      sha256 "32f2b1efe6d71ed7966626e7e50cebf50c2d3fad074c695f8542b25acf2b59c2"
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
