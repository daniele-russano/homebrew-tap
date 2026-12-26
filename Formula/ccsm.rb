class Ccsm < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di Claude Code"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.27"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.27/ccsm-darwin-arm64.tar.gz"
    sha256 "3acdba217a07a95bc8f0e0c97dca1370f519300af05a0423319b3ea4646367db"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.27/ccsm-darwin-x64.tar.gz"
    sha256 "d0b887be6466c80a0656ed1f65b59985530daf83745baf6adce04374a35d789c"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
