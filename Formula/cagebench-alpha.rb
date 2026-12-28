class CagebenchAlpha < Formula
  desc "Open-source ADE default confinement and MCP boundary benchmark"
  homepage "https://tantrh.com"
  version "0.0.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Tantrh/cagebench/releases/download/v0.0.3-r1/cagebench-v0.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "fea2d08219f0e4af0e2fbeaaa7599ad41ec13a7becb2b10de6c14e397050d1fd"
    end
    on_intel do
      url "https://github.com/Tantrh/cagebench/releases/download/v0.0.3-r1/cagebench-v0.0.3-x86_64-apple-darwin.tar.gz"
      sha256 "068f569541a4f3740e23b71c1419ebfd579ad2cdbead3062fd3fa0595976c8c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tantrh/cagebench/releases/download/v0.0.3-r1/cagebench-v0.0.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3f220a29632b31a4c3f043dc146a3918f337f0d8ad4c56a1fb614b6de263e25"
    end
    on_intel do
      url "https://github.com/Tantrh/cagebench/releases/download/v0.0.3-r1/cagebench-v0.0.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ef1575be18f55f473b8423f32d419924deb91d0d5ab12d500ebaf12dedeec24"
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
