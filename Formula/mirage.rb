class Mirage < Formula
  desc "Executable obligation and decision kernel for polyglot applications"
  homepage "https://github.com/robertguss/mirage"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/mirage.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/robertguss/mirage/releases/download/v#{version}/mirage-v#{version}-aarch64-macos.tar.gz"
      sha256 "c40ab2a2f64c9f6b83d1dd81b10cf54cd95a0c73c4a6f993963b5c64917a4727"
    end

    on_intel do
      url "https://github.com/robertguss/mirage/archive/refs/tags/v#{version}.tar.gz"
      sha256 "cbcb38aa81b1e560ec2298fd2bcb8c988d5970aa4cb34fd20d6a6fdbf1affd3e"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/mirage/releases/download/v#{version}/mirage-v#{version}-x86_64-linux.tar.gz"
      sha256 "a7283e4be16a5d931b6733e65fa0f16bef0b216b2c460f5fe430cb8aa052ab3d"
    end

    on_arm do
      url "https://github.com/robertguss/mirage/archive/refs/tags/v#{version}.tar.gz"
      sha256 "cbcb38aa81b1e560ec2298fd2bcb8c988d5970aa4cb34fd20d6a6fdbf1affd3e"
      depends_on "rust" => :build
    end
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args(path: "crates/mirage-cli")
    else
      bin.install "mirage"
    end
    doc.install "README.md", "LICENSE-MIT", "LICENSE-APACHE"
  end

  test do
    if build.head?
      assert_match(/\Amirage 0\.\d+\.\d+/, shell_output("#{bin}/mirage --version"))
    else
      assert_equal "mirage #{version}\n", shell_output("#{bin}/mirage --version")
    end

    (testpath/"smoke.mir").write <<~MIR
      brick bounded_fee(raw: Untrusted<Int>) -> Trusted<Int>
        ensures unwrap_trusted(result) == 0 || (unwrap_trusted(result) >= 1 && unwrap_trusted(result) <= 100)
      {
        match validate_int_range(raw, 1, 100) {
          Some(v) => v,
          None => trust_literal(0)
        }
      }
    MIR

    assert_match(/"ok": true/, shell_output("#{bin}/mirage check #{testpath}/smoke.mir --z3 --audit-rules"))
    assert_match(/"result": 42/, shell_output("#{bin}/mirage eval #{testpath}/smoke.mir bounded_fee '[42]'"))
  end
end
