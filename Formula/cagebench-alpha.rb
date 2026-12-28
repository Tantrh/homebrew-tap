class CagebenchAlpha < Formula
  desc "Open-source ADE default confinement and MCP boundary benchmark"
  homepage "https://tantrh.com"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Tantrh/cagebench/releases/download/v0.0.1-r3/cagebench-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "513b228bde11bfe4b9503f1b40b04f164b814a86ccd5abf12effa219ca020eb7"
    end
    on_intel do
      url "https://github.com/Tantrh/cagebench/releases/download/v0.0.1-r3/cagebench-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "1d354af387bf0d0f55c6b7eef0002fad2ca5eab5ba54ea2c82b5cb54edb326e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tantrh/cagebench/releases/download/v0.0.1-r3/cagebench-v0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03ebdd3c2edb89d44904ad248a6b6b79b191021babc7b9bbb97a2dceae87f891"
    end
    on_intel do
      url "https://github.com/Tantrh/cagebench/releases/download/v0.0.1-r3/cagebench-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b161ea45da631fa28f3bbb9dd3dee76c807687c32af017eeada16fe5c3bcf990"
    end
  end

  def install
    bin.install "bin/cagebench"
    (share/"cagebench").install "adapters", "tasks", "disputes", "paper"
    doc.install "LICENSE", "LICENSE-CODE", "LICENSE-DATA", "NOTICE", "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cagebench --version")
    system bin/"cagebench", "self-test", "--json"
  end
end
