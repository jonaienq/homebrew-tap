class Agentic < Formula
  desc "Unified 15-tool C23 CLI suite for fast agentic workflows"
  homepage "https://github.com/jonaienq/agentic"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jonaienq/agentic/releases/download/v#{version}/agentic-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "803e832d331113340d2cca77a307b17e3778e7c350425150139a2e3d4e7f4737"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jonaienq/agentic/releases/download/v#{version}/agentic-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3e07c323d16ef8ec4537a2c1578470a1e931bb72964c398069f31fd3a613f11f"
    end
    on_arm do
      url "https://github.com/jonaienq/agentic/releases/download/v#{version}/agentic-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5732ca6b614e2d1aa93451aea9f9c4b69a3f00d02ae5626af10e036e1589ab81"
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
