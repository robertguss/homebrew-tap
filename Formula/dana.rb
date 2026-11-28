class Dana < Formula
  desc "Fast, private, database-native data language with PII/FERPA tracking"
  homepage "https://github.com/robertguss/dana"
  version "0.7.1"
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
      url "https://github.com/robertguss/dana/releases/download/v0.7.1/dana-v0.7.1-aarch64-macos.tar.gz"
      sha256 "93c971e85cb2b45b92099c89d07d177813363ee4914c0752804ba7264764c171"
    end

    on_intel do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.7.1.tar.gz"
      sha256 "346847673b027419eae052b228be7f5c79388527467c405ae71836e0875e2535"
      depends_on "pkg-config" => :build
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/dana/releases/download/v0.7.1/dana-v0.7.1-x86_64-linux.tar.gz"
      sha256 "9fc6d9863a38cfb457413cf2905f912e8f0e99770833c86dbba0434ac15324c6"
    end

    on_arm do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.7.1.tar.gz"
      sha256 "346847673b027419eae052b228be7f5c79388527467c405ae71836e0875e2535"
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
