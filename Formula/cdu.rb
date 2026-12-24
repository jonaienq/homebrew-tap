class Cdu < Formula
  desc "High-speed parallel C23 du/bdu-compatible disk usage analyzer"
  homepage "https://github.com/jonaienq/cdu"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jonaienq/cdu/releases/download/v#{version}/cdu-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b8ca8b178dd43a62b5f5e883bb654e51c4d75e99bf1e0193d09c433bd50d5de2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jonaienq/cdu/releases/download/v#{version}/cdu-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0de72ab375fb1a843ab97938cdb4db6ebfec8416adf2f20c3c00c74dc81a5e25"
    end
    on_arm do
      url "https://github.com/jonaienq/cdu/releases/download/v#{version}/cdu-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "80b9d4aa2c7595acf2cef2566aadc0bd1c6aeeba1ce792d889e80a3b0c5eb039"
    end
  end

  def install
    bin.install "cdu"
    man1.install "doc/cdu.1"
    bash_completion.install "completions/cdu.bash" => "cdu"
    zsh_completion.install "completions/_cdu"
    fish_completion.install "completions/cdu.fish"
  end

  test do
    (testpath/"sample.txt").write("hello disk\n")
    assert_match "sample.txt", shell_output("#{bin}/cdu -sb #{testpath}/sample.txt")
  end
end
