cask "sharbh-alpha" do
  version "0.0.1"
  sha256 "788c585d3e68f5f9d33dfd3d335bf5a5c71c862af1d8408060c55a56b50eef41"

  url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r6/sharbh-v0.0.1-macos-universal.dmg",
      verified: "github.com/SharbhDev/sharbh/"
  name "Sharbh"
  desc "Modular pure-Rust Agentic Development Environment"
  homepage "https://sharbh.dev"

  depends_on macos: ">= :sonoma"

  app "Sharbh.app"

  caveats <<~EOS
    This free-tier desktop build is unsigned until Developer ID signing is provisioned.
    Verify SHA256SUMS.sig or run:
      gh attestation verify <download> --owner SharbhDev
    If macOS Gatekeeper warns on first launch, run:
      xattr -dr com.apple.quarantine /Applications/Sharbh.app
    For CLI tools (srx), install the formula:
      brew install SharbhDev/tap/sharbh
  EOS

  zap trash: [
    "~/.srx",
    "~/Library/Application Support/dev.sharbh.srx",
    "~/Library/Caches/dev.sharbh.srx",
  ]
end
