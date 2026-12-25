class Ccsm < Formula
  desc "Claude Code Session Manager: elenca, cerca e cestina le sessioni locali"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.24"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.24/ccsm-darwin-arm64.tar.gz"
    sha256 "40627b6afd88a401ac2ac570082baf43889b6558dcc8a127a83d1af68d5d08d3"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.24/ccsm-darwin-x64.tar.gz"
    sha256 "99a54c0c4bed713a4679f6ccca0a3a22104f802e282990c5a8dea88297626443"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
