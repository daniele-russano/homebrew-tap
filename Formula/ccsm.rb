class Ccsm < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di Claude Code"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.25"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.25/ccsm-darwin-arm64.tar.gz"
    sha256 "2032abc1470f00661671629d47c98c7964622531e758e8f18363f9e4ad5c36c0"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.25/ccsm-darwin-x64.tar.gz"
    sha256 "a2fc882e56b669827ccb6d337a550fa63c15e07cb10a6b5206167e07d371e9db"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
