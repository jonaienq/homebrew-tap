class Cfd < Formula
  desc "High-speed parallel C23 file finder compatible with fd and bfd"
  homepage "https://github.com/jonaienq/cfd"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jonaienq/cfd/releases/download/v#{version}/cfd-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c8ddea6a2fdfa19f38778ddf79be8d46a92d511d9a5327ab4996c42d1b0d51bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jonaienq/cfd/releases/download/v#{version}/cfd-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4086e1da5428d2c461a04b9ffd46e4d6aee8d3dda38a15d773476da496e1f152"
    end
    on_arm do
      url "https://github.com/jonaienq/cfd/releases/download/v#{version}/cfd-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "105022f489142549ef636b342f2f1234f3a346527b82ba4437124e798af8d544"
    end
  end

  def install
    bin.install "cfd"
    man1.install "doc/cfd.1"
    bash_completion.install "completions/cfd.bash" => "cfd"
    zsh_completion.install "completions/_cfd"
    fish_completion.install "completions/cfd.fish"
  end

  test do
    (testpath/"foo.txt").write("hello")
    assert_match "foo.txt", shell_output("#{bin}/cfd foo #{testpath}")
  end
end
