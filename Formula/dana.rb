class Dana < Formula
  desc "Regulated ETL language with PII/FERPA tracking, grain proofs, and zero-live-data MCP"
  homepage "https://github.com/robertguss/dana"
  version "0.12.1-beta"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/dana.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/dana/releases/download/v0.12.1-beta/dana-v0.12.1-beta-aarch64-macos.tar.gz"
      sha256 "3c03d4e101a40f7a045336cdbc13cecafaaeb3ee63dc4c9a9be5e762bba0a40f"
    end

    on_intel do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.12.1-beta.tar.gz"
      sha256 "b5e65fe75d69bdedf5f8db9cd6bcee8eed896c620bc2402d40f21a68eb0188cf"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/dana/releases/download/v0.12.1-beta/dana-v0.12.1-beta-x86_64-linux.tar.gz"
      sha256 "1ba61979195e27be5576c58e7b38823723b0f96d98f11467360cf204e526236d"
    end

    on_arm do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.12.1-beta.tar.gz"
      sha256 "b5e65fe75d69bdedf5f8db9cd6bcee8eed896c620bc2402d40f21a68eb0188cf"
      depends_on "rust" => :build
    end
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args(path: "crates/dana-exec")
    else
      bin.install "dana"
    end
    doc.install "README.md", "LICENSE-MIT", "LICENSE-APACHE"
  end

  test do
    if build.head?
      assert_match(/\Adana \d+\.\d+\.\d+/, shell_output("#{bin}/dana --version"))
    else
      assert_match "dana #{version}", shell_output("#{bin}/dana --version")
    end

    (testpath/"hello.dana").write <<~DANA
      fn double(x: Int) -> Int { x * 2 }
      test "smoke" { assert double(21) == 42 }
    DANA

    system bin/"dana", "test", testpath/"hello.dana"
  end
end
