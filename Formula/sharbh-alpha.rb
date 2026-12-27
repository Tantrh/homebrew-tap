class SharbhAlpha < Formula
  desc "Modular pure-Rust Agentic Development Environment (CLI and TUI)"
  homepage "https://sharbh.dev"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r6/sharbh-cli-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "e386b7c5f9fc5f3d0e908e80a07be92281a0421599a41573873ded57bc8e4874"
    end
    on_intel do
      url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r6/sharbh-cli-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "e7d0d82d46743ec36fed75f6f584873a46cb55361e0dbf15a46a316e56121b87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r6/sharbh-cli-v0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bbc23bef2432e864b9f8490e2a6376a47f661943707a1742431031ce24e9f930"
    end
    on_intel do
      url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r6/sharbh-cli-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ddc1084d097f22558da0dd964e225a10d7580634f3f50ed2f43dab12643fb06"
    end
  end

  def install
    bin.install "bin/srx"
    (libexec/"sharbh").install Dir["libexec/sharbh/*"]
    doc.install "LICENSE", "NOTICE", "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/srx --version")
    assert_predicate libexec/"sharbh/srxd", :executable?
  end
end
