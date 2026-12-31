class Agentic < Formula
  desc "Unified 15-tool C23 CLI suite for fast agentic workflows"
  homepage "https://github.com/jonaienq/agentic"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jonaienq/agentic/releases/download/v#{version}/agentic-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "10e74dd7e92fc5768015276294ed24ec54d438c92f308c2cf526faa769ac60ec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jonaienq/agentic/releases/download/v#{version}/agentic-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e0b7b1009afe8ab3de2673eb7b21ad34993fbf8b847f96f39dad428309bb1306"
    end
    on_arm do
      url "https://github.com/jonaienq/agentic/releases/download/v#{version}/agentic-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b6541eca4f342f7dfa1b453bc47c1e1d208f77d62bdace4e624b23fd77ba3e03"
    end
  end

  def install
    %w[cfd crg cjq cawk cdu cyq cflock csd cjsonl ctypos cwt csed csort cuniq cwc].each do |tool|
      bin.install "bin/#{tool}"
    end
    Dir["doc/*.1"].each { |m| man1.install m }
    Dir["completions/*.bash"].each { |c| bash_completion.install c => File.basename(c, ".bash") }
    Dir["completions/_*"].each { |c| zsh_completion.install c }
    Dir["completions/*.fish"].each { |c| fish_completion.install c }
  end

  test do
    (testpath/"sample.txt").write("banana\napple\napple\ncherry\n")
    assert_match "sample.txt", shell_output("#{bin}/cfd sample #{testpath}")
    assert_match "banana", shell_output("#{bin}/crg banana #{testpath}/sample.txt")
    assert_equal "42\n", pipe_output("#{bin}/cjq .x", '{"x":42}')
    assert_equal "6\n", pipe_output("#{bin}/cawk '{s+=$1} END{print s}'", "1\n2\n3\n")
    assert_match "sample.txt", shell_output("#{bin}/cdu -a #{testpath}")
    assert_equal "demo\n", pipe_output("#{bin}/cyq -p toml -r .package.name", "[package]\nname = \"demo\"\n")
    assert_match "ok", shell_output("#{bin}/cflock #{testpath}/t.lock echo ok")
    assert_equal "bar\n", pipe_output("#{bin}/csd -F foo bar", "foo\n")
    assert_equal "2\n", pipe_output("#{bin}/cjsonl -c", "{\"a\":1}\n{\"a\":2}\n")
    (testpath/"clean.txt").write("hello world\n")
    assert_equal "", shell_output("#{bin}/ctypos --isolated #{testpath}/clean.txt")
    assert_match "cwt", shell_output("#{bin}/cwt --version")
    assert_equal "baz\n", pipe_output("#{bin}/csed 's/foo/baz/g'", "foo\n")
    assert_equal "apple\napple\nbanana\ncherry\n", shell_output("#{bin}/csort #{testpath}/sample.txt")
    assert_equal "banana\napple\ncherry\n", shell_output("#{bin}/cuniq #{testpath}/sample.txt")
    assert_match "4", shell_output("#{bin}/cwc -l #{testpath}/sample.txt")
  end
end
