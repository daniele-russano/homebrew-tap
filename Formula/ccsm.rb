class Ccsm < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di Claude Code"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.30"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.30/ccsm-darwin-arm64.tar.gz"
    sha256 "cdac8b966570c2ad02e5cb04bb1f9c360f4c14376dddc305b91572645d56c10d"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.30/ccsm-darwin-x64.tar.gz"
    sha256 "a30301930bb2fd178a15c9d511ab136bc611d8e06f749ff73c74f15b474dbd73"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
