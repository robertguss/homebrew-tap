class Dana < Formula
  desc "Regulated ETL language with PII/FERPA tracking, grain proofs, and zero-live-data MCP"
  homepage "https://github.com/robertguss/dana"
  version "0.12.2-beta"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/dana.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/dana/releases/download/v0.12.2-beta/dana-v0.12.2-beta-aarch64-macos.tar.gz"
      sha256 "af4d619bee5d9e52c945e8fde7313e42a89e77e9838c88a255a1ee8c8f78b544"
    end

    on_intel do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.12.2-beta.tar.gz"
      sha256 "743023fccd383374ef86d58b3570b1fd39280625f83aaaf67196258b167d3d00"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/dana/releases/download/v0.12.2-beta/dana-v0.12.2-beta-x86_64-linux.tar.gz"
      sha256 "185b5bb313bc06f0229fa50c5c4898b47ebd66c9628da5f1e2ab993661174522"
    end

    on_arm do
      url "https://github.com/robertguss/dana/archive/refs/tags/v0.12.2-beta.tar.gz"
      sha256 "743023fccd383374ef86d58b3570b1fd39280625f83aaaf67196258b167d3d00"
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
