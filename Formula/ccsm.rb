class Ccsm < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di Claude Code"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.31"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.31/ccsm-darwin-arm64.tar.gz"
    sha256 "671557f1f8bb56200480cd042c45a4365f811021bda6984e969bedcac1f29e79"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.31/ccsm-darwin-x64.tar.gz"
    sha256 "ab86363eb2e39bf5492c8be166b11fbc4ee075a9d28a9f7c2235aa6907eea97d"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
