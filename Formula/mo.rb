class Mo < Formula
  desc "AI-first systems programming language with built-in capabilities, testing, and web server"
  homepage "https://github.com/robertguss/mo"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  head do
    url "https://github.com/robertguss/mo.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/mo/releases/download/v0.6.0/mo-v0.6.0-aarch64-macos.tar.gz"
      sha256 "68e8db27e83ec6380023ce715d8648e91c7b8f4bbae91bab8c739e891ea34add"
    end

    on_intel do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.6.0.tar.gz"
      sha256 "0df82cec69fb75fafd411d0b9ac1cd15ccb3ec155d562b5d7a36565f925e7321"
      depends_on "rust" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/mo/releases/download/v0.6.0/mo-v0.6.0-x86_64-linux.tar.gz"
      sha256 "52a8479b84f9e721849ed94129bc5a1e3366054002be30409f51856a415ececd"
    end

    on_arm do
      url "https://github.com/robertguss/mo/archive/refs/tags/v0.6.0.tar.gz"
      sha256 "0df82cec69fb75fafd411d0b9ac1cd15ccb3ec155d562b5d7a36565f925e7321"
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
