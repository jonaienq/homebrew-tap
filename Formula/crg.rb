class Crg < Formula
  desc "High-speed parallel C23 ripgrep-compatible content searcher"
  homepage "https://github.com/jonaienq/crg"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jonaienq/crg/releases/download/v#{version}/crg-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "424a3198011c0b250f145c551fd397de73e70ceab3f757683d3af88f659ac1ce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jonaienq/crg/releases/download/v#{version}/crg-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b9a2ec4fc6789892efd156ca16481b972e795f016689a29db04311ef61ea73f1"
    end
    on_arm do
      url "https://github.com/jonaienq/crg/releases/download/v#{version}/crg-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c21c046b16f34d0e92cf8d0582423529567fce9f0e84efb20a9c9defd301e54a"
    end
  end

  def install
    bin.install "crg"
    man1.install "doc/crg.1"
    bash_completion.install "completions/crg.bash" => "crg"
    zsh_completion.install "completions/_crg"
    fish_completion.install "completions/crg.fish"
  end

  test do
    (testpath/"foo.txt").write("hello world\n")
    assert_match "hello world", shell_output("#{bin}/crg hello #{testpath}/foo.txt")
  end
end
