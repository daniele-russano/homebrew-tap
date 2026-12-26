class Ccsm < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di Claude Code"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.28"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.28/ccsm-darwin-arm64.tar.gz"
    sha256 "7a7fd8354edce62fd2f0c3ee39931abed4336b4a4ce53ef7056ce89e00bf4a73"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.28/ccsm-darwin-x64.tar.gz"
    sha256 "7293c4008db92f929fddf6c376ac359fce5cf419a2aeb5c66f3d5b5caefaf3e8"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
