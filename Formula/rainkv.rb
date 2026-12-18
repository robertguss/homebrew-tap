class Rainkv < Formula
  desc "Zero-GC distributed Raft consensus KV and coordination engine written in pure Rain"
  homepage "https://github.com/robertguss/rainkv"
  version "0.1.1"
  license "MIT"

  head do
    url "https://github.com/robertguss/rainkv.git", branch: "main"
    depends_on "robertguss/tap/rain" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/rainkv/releases/download/v0.1.1/rainkv-v0.1.1-aarch64-macos.tar.gz"
      sha256 "31bb8001d6714622efe48983ce1271247d6554a7356534827eef152667e53b2e"
    end

    on_intel do
      url "https://github.com/robertguss/rainkv/archive/refs/tags/v0.1.1.tar.gz"
      sha256 "023fd1c16ddaacd9575017bd5afbe9efe1ac612cdee73fad16d652d350a7e53f"
      depends_on "robertguss/tap/rain" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/rainkv/releases/download/v0.1.1/rainkv-v0.1.1-x86_64-linux.tar.gz"
      sha256 "4450a7e46066671e00ba6970603b68a18b1fb15d17b3a3c6f0fdfb25e6451d4a"
    end

    on_arm do
      url "https://github.com/robertguss/rainkv/archive/refs/tags/v0.1.1.tar.gz"
      sha256 "023fd1c16ddaacd9575017bd5afbe9efe1ac612cdee73fad16d652d350a7e53f"
      depends_on "robertguss/tap/rain" => :build
    end
  end

  def install
    if File.exist?("rain.toml")
      ENV["RAIN_CACHE_DIR"] = (buildpath/"cache").to_s
      system Formula["robertguss/tap/rain"].opt_bin/"rain", "build", "--release", "-o", "rainkv", "src/main.rain"
    end
    bin.install "rainkv"
    doc.install "README.md", "LICENSE"
  end

  test do
    if build.head?
      assert_match(/\Arainkv 0\.\d+\.\d+/, shell_output("#{bin}/rainkv --version"))
    else
      assert_match "rainkv #{version}", shell_output("#{bin}/rainkv --version")
    end
    assert_match "usage:", shell_output("#{bin}/rainkv --help")
  end
end
