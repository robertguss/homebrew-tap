class Mirage < Formula
  desc "Unified living application environment with App Memory, UI, and Z3 kernel"
  homepage "https://github.com/robertguss/mirage"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/mirage.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "z3"

  on_macos do
    on_arm do
      url "https://github.com/robertguss/mirage/releases/download/v#{version}/mirage-v#{version}-aarch64-macos.tar.gz"
      sha256 "da87ea6e769f11d19b54bf2f499f68ade2670a1bb6ede46531800d7996f45313"
    end

    on_intel do
      url "https://github.com/robertguss/mirage/archive/refs/tags/v#{version}.tar.gz"
      sha256 "c6c80e2f41bce85bea40d85f93e9c1778e4987fac8b0091b0796da495406d4d6"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/mirage/releases/download/v#{version}/mirage-v#{version}-x86_64-linux.tar.gz"
      sha256 "e504e8f979d375b9344c6a6cd2715efcc226b913eb030d48e842f03c4ef5b9be"
    end

    on_arm do
      url "https://github.com/robertguss/mirage/archive/refs/tags/v#{version}.tar.gz"
      sha256 "c6c80e2f41bce85bea40d85f93e9c1778e4987fac8b0091b0796da495406d4d6"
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

    app_dir = testpath/"app"
    assert_match(/"facts_count": 0/, shell_output("#{bin}/mirage memory init #{app_dir}"))
    assert_match(/"active_nodes": 0/, shell_output("#{bin}/mirage memory status #{app_dir}"))
  end
end
