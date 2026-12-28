class SrxGateway < Formula
  desc "Pure-Rust blind-streaming inference router for Sharbh"
  homepage "https://sharbh.dev"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Tantrh/gateway/releases/download/v0.0.1/gateway-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "53be9cad81c3e0529a6c00c1f89ed880d7e3e44dada4b95adcc7c066803b4fea"
    end
    on_intel do
      url "https://github.com/Tantrh/gateway/releases/download/v0.0.1/gateway-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "41fd0b9fbc974ba24ef876c9effa20b9abf8b976a140d39898a600cfe0b84b54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tantrh/gateway/releases/download/v0.0.1/gateway-v0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d386d4212fc4f3d3a5123f38317ae427b510c45e4bef4e8df96a037ef70da540"
    end
    on_intel do
      url "https://github.com/Tantrh/gateway/releases/download/v0.0.1/gateway-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c978f866440c508b749079b3ffc76bc7504077b9434c1d96d9ca4459ca1c90c0"
    end
  end

  def install
    bin.install "bin/srx-gateway"
    doc.install "LICENSE", "NOTICE", "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/srx-gateway --version")
    system bin/"srx-gateway", "--help"
  end
end
