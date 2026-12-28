class MandrhAlpha < Formula
  desc "Mandrh capability-isolated Agentic Operating System lifecycle CLI"
  homepage "https://mandrh.dev"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Tantrh/mandrh/releases/download/v0.0.1-r1/mandrh-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "15dc58d9cc1186f127d02096410ed54382ed653a62f9e6458a71d9a55c6c3a1b"
    end
    on_intel do
      url "https://github.com/Tantrh/mandrh/releases/download/v0.0.1-r1/mandrh-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "95a6557d0e6fa78c42e84f94f811538036e10129c8abb22ba9fd30d82ff94070"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tantrh/mandrh/releases/download/v0.0.1-r1/mandrh-v0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f8f15507d888f67d44f188ba4e4154ace411d477562b32fa5320aea4365cccee"
    end
    on_intel do
      url "https://github.com/Tantrh/mandrh/releases/download/v0.0.1-r1/mandrh-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b84a6d6f89e3503a3a849f2b14367950f70e0d6fb26a24d3701fd5314a4843a"
    end
  end

  def install
    bin.install "bin/mn"
    doc.install "LICENSE", "NOTICE", "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mn --version")
    system bin/"mn", "doctor", "--json"
  end
end
