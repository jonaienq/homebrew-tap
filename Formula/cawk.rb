class Cawk < Formula
  desc "High-speed SIMD bytecode-VM C23 POSIX AWK implementation"
  homepage "https://github.com/jonaienq/cawk"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jonaienq/cawk/releases/download/v#{version}/cawk-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e2947c8a66057d8886bf78558e7323cde5662318e97d13592425c9f9c2cfd9e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jonaienq/cawk/releases/download/v#{version}/cawk-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c73c7f3a6dc27bfd872f181e86a5eaca3a8b99f68d42eecfaea5de68adcdaa65"
    end
    on_arm do
      url "https://github.com/jonaienq/cawk/releases/download/v#{version}/cawk-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e0b52d2a3a3a878f91327e238c2effc8e2c977ed844d309f8a1121fced4a47f"
    end
  end

  def install
    bin.install "cawk"
    man1.install "doc/cawk.1"
    bash_completion.install "completions/cawk.bash" => "cawk"
    zsh_completion.install "completions/_cawk"
    fish_completion.install "completions/cawk.fish"
  end

  test do
    assert_equal "30\n", pipe_output("#{bin}/cawk '{s+=$2} END {print s}'", "a 10\nb 20\n")
  end
end
