class SharbhIcons < Formula
  desc "Clean-room Apache-2.0 vector icon pack for Sharbh (SVG, Android XML, Apple SVG, contact sheet)"
  homepage "https://sharbh.dev"
  url "https://github.com/SharbhDev/sharbh/releases/download/v0.0.1-r6/sharbh-icons-v0.0.1.tar.gz"
  version "0.0.1"
  sha256 "7b11f6393d77d189365408c4cca491230edafd781ecc2c39bca3114e674eafe6"
  license "Apache-2.0"

  def install
    pkgshare.install "svg", "mobile", "preview.html", "LICENSE", "NOTICE", "README.md"
  end

  test do
    assert_path_exists pkgshare/"svg/sharbh-mark.svg"
    assert_path_exists pkgshare/"preview.html"
  end
end
