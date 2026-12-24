class Cjq < Formula
  desc "High-speed SIMD and parallel C23 jq-compatible JSON processor"
  homepage "https://github.com/jonaienq/cjq"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jonaienq/cjq/releases/download/v#{version}/cjq-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2fee15af5d40c7af8058610d454a985cdda4f3468ddd7a3a995360218106b507"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jonaienq/cjq/releases/download/v#{version}/cjq-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6accf64d58265fefa2be479f7909fe8ccbf1e184419125354c39343e0f7ae65a"
    end
    on_arm do
      url "https://github.com/jonaienq/cjq/releases/download/v#{version}/cjq-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6def791c3666a5cf4d2039f52c4a2ef6740325afd13fc57404214361669dd04e"
    end
  end

  def install
    bin.install "cjq"
    man1.install "doc/cjq.1"
    bash_completion.install "completions/cjq.bash" => "cjq"
    zsh_completion.install "completions/_cjq"
    fish_completion.install "completions/cjq.fish"
  end

  test do
    assert_equal "world\n", pipe_output("#{bin}/cjq -r .hello", '{"hello":"world"}')
  end
end
