class Rainkv < Formula
  desc "Zero-GC distributed Raft consensus KV and coordination engine written in pure Rain"
  homepage "https://github.com/robertguss/rainkv"
  version "0.1.0"
  license "MIT"

  head do
    url "https://github.com/robertguss/rainkv.git", branch: "main"
    depends_on "robertguss/tap/rain" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/robertguss/rainkv/releases/download/v0.1.0/rainkv-v0.1.0-aarch64-macos.tar.gz"
      sha256 "f7f1cd08cb67e89d230dfbcd858a70336bba4498a13a3d2b4f12d8dce32ac292"
    end

    on_intel do
      url "https://github.com/robertguss/rainkv/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "04fb5914f113c73767cd451171392a3e9bdb79373aa870a87c791855ca285241"
      depends_on "robertguss/tap/rain" => :build
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/robertguss/rainkv/releases/download/v0.1.0/rainkv-v0.1.0-x86_64-linux.tar.gz"
      sha256 "ff65457c716e302811e5b05c2d1c08fa205628db9221f172d4ccbe885c4b0f20"
    end

    on_arm do
      url "https://github.com/robertguss/rainkv/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "04fb5914f113c73767cd451171392a3e9bdb79373aa870a87c791855ca285241"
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
