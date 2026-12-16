class Rain < Formula
  desc "Native systems language with MVS memory safety, BoC concurrency, and VOPR simulation"
  homepage "https://robertguss.github.io/rain/"
  url "https://github.com/robertguss/rain/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "3ae0fc59c46481dd795476c57e815b95a2d555111a4186c6e133200ed1ee9a92"
  head "https://github.com/robertguss/rain.git", branch: "main"

  depends_on "python@3.13"

  on_linux do
    depends_on "llvm"
  end

  def install
    python = Formula["python@3.13"].opt_bin/"python3.13"
    cc = OS.mac? ? ENV.cc : Formula["llvm"].opt_bin/"clang"
    system python, "-B", "tools/install_prefix.py", "--prefix", prefix, "--cc", cc
    inreplace bin/"rain", '"${RAIN_PYTHON:-python3}"', "\"${RAIN_PYTHON:-#{python}}\""
    if OS.linux?
      inreplace bin/"rain", 'exec "${RAIN_PYTHON', "export RAIN_CC=\"${RAIN_CC:-#{cc}}\"\nexec \"${RAIN_PYTHON"
    end
  end

  test do
    ENV["RAIN_CACHE_DIR"] = (testpath/"cache").to_s
    if build.head?
      assert_match(/rain 0\.\d+\.\d+/, shell_output("#{bin}/rain version"))
    else
      assert_match "rain #{version} (", shell_output("#{bin}/rain version")
    end
    system "#{bin}/rain", "new", "smoke"
    cd "smoke" do
      system "#{bin}/rain", "check"
      system "#{bin}/rain", "test"
      assert_equal "42\n", shell_output("#{bin}/rain run")
      system "#{bin}/rain", "format", "--check", "--forbid-comments"
      assert_match "add_bounded", shell_output("#{bin}/rain doc src/main.rain")
      assert_match "stringify", shell_output("#{bin}/rain doc std.Json")
    end
  end
end
