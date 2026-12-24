class Agentic < Formula
  desc "High-speed C23 CLI toolkit for agentic workflows (cyq, cflock, csd, cjsonl, ctypos, cwt)"
  homepage "https://github.com/jonaienq/agentic"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jonaienq/agentic/releases/download/v#{version}/agentic-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "bb324b515d089b32e5ca4b404bb077c6b0db82f46b386d3e9a91ec6edc094200"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jonaienq/agentic/releases/download/v#{version}/agentic-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d6c75d845f4d515f9765a2e548a7b282ef2d25f2443422348c3225be0b78fea4"
    end
    on_arm do
      url "https://github.com/jonaienq/agentic/releases/download/v#{version}/agentic-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3d8c4c6947b65ad33ee90b5b6b0b7a97044d15d4569e357ef1de00b17eb1a987"
    end
  end

  def install
    %w[cyq cflock csd cjsonl ctypos cwt].each do |tool|
      bin.install "bin/#{tool}"
    end
  end

  test do
    assert_equal "demo\n", pipe_output("#{bin}/cyq -p toml -r .package.name", "[package]\nname = \"demo\"\n")
    assert_match "ok", shell_output("#{bin}/cflock #{testpath}/t.lock echo ok")
    assert_equal "bar\n", pipe_output("#{bin}/csd -F foo bar", "foo\n")
    assert_equal "2\n", pipe_output("#{bin}/cjsonl -c", "{\"a\":1}\n{\"a\":2}\n")
    (testpath/"clean.txt").write("hello world\n")
    assert_equal "", shell_output("#{bin}/ctypos --isolated #{testpath}/clean.txt")
    assert_match "cwt", shell_output("#{bin}/cwt --version")
  end
end
