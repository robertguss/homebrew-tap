class Raindb < Formula
  desc "Crash-safe PostgreSQL-wire SQL database written from scratch in pure Rain"
  homepage "https://github.com/robertguss/raindb"
  version "0.1.0"
  license "MIT"

  head do
    url "https://github.com/robertguss/raindb.git", branch: "main"
    depends_on "robertguss/tap/rain" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/raindb/releases/download/v0.1.0/raindb-v0.1.0-aarch64-macos.tar.gz"
      sha256 "ca48638acf8e8479a85c904acab72c24d8d921a07d4f33413d7abb4107856bfc"
    end

    on_intel do
      url "https://github.com/robertguss/raindb/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "3f3d09b1c7ab8a525011a24966b50f0e584c8932c54a997931a36f8015ce7585"
      depends_on "robertguss/tap/rain" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/raindb/releases/download/v0.1.0/raindb-v0.1.0-x86_64-linux.tar.gz"
      sha256 "cc22f9ee261114c9f51521d8c2c7ef206f0db00cac4072f338c3304f126d3f55"
    end

    on_arm do
      url "https://github.com/robertguss/raindb/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "3f3d09b1c7ab8a525011a24966b50f0e584c8932c54a997931a36f8015ce7585"
      depends_on "robertguss/tap/rain" => :build
    end
  end

  def install
    if File.exist?("rain.toml")
      ENV["RAIN_CACHE_DIR"] = (buildpath/"cache").to_s
      system Formula["robertguss/tap/rain"].opt_bin/"rain", "build", "--release", "-o", "raindb"
    end
    bin.install "raindb"
    doc.install "README.md", "LICENSE"
  end

  test do
    if build.head?
      assert_match(/\Araindb 0\.\d+\.\d+/, shell_output("#{bin}/raindb --version"))
    else
      assert_match "raindb #{version}", shell_output("#{bin}/raindb --version")
    end
    assert_match "usage: raindb", shell_output("#{bin}/raindb --help")
  end
end
