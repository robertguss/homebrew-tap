class Dana < Formula
  desc "Fast, private, database-native data language with PII/FERPA tracking"
  homepage "https://github.com/robertguss/dana"
  version "0.6.8"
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
      url "https://github.com/robertguss/dana/releases/download/v0.6.8/dana-v0.6.8-aarch64-macos.tar.gz"
      sha256 "3e429eb269a218b53458f6c24565a085f8920ba94025cbbf2e014476a135af74"
    end

    on_intel do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.6.8.tar.gz"
      sha256 "1af8d3d0aacd8854292f09790303edbdf01e468fe4e7dad5dde2efdbf00bff9b"
      depends_on "pkg-config" => :build
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/dana/releases/download/v0.6.8/dana-v0.6.8-x86_64-linux.tar.gz"
      sha256 "0b4202b2d56e0f4e606f9d1c5bcdf446b862bd4466b09eaf80f92475dab18c59"
    end

    on_arm do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.6.8.tar.gz"
      sha256 "1af8d3d0aacd8854292f09790303edbdf01e468fe4e7dad5dde2efdbf00bff9b"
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
