class SrxHubAlpha < Formula
  desc "Static TUF and DSSE signed catalog tool for Sharbh Hub"
  homepage "https://hub.sharbh.dev"
  version "0.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Tantrh/hub/releases/download/v0.0.1-r2/hub-v0.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "42216e38ae5db68ff8f763846abfc76b3e643b1ccf3261ecfe4b71d4c25e3114"
    end
    on_intel do
      url "https://github.com/Tantrh/hub/releases/download/v0.0.1-r2/hub-v0.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "21be1f323d098d74cb688d36490d108b986dd0dd1ad7d334ed6f2c8d0e27cde7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tantrh/hub/releases/download/v0.0.1-r2/hub-v0.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b91ba59d368acffde3abf4e82854ee6f94145754be7341a227a12b877665ff8"
    end
    on_intel do
      url "https://github.com/Tantrh/hub/releases/download/v0.0.1-r2/hub-v0.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "30d7ea87f329e9d9e5683ee1318a530a99fc2e7f920c7ffff2712501664c414a"
    end
  end

  def install
    bin.install "bin/srx-hub"
    doc.install "LICENSE", "NOTICE", "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/srx-hub --version")
    system bin/"srx-hub", "--help"
  end
end
