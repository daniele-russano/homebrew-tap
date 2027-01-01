class Ccsm < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di Claude Code"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.33"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.33/ccsm-darwin-arm64.tar.gz"
    sha256 "afd45b47dd5be3054386edc284cb7bdd74f7fd5f74e81fba62540d943b422d08"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.33/ccsm-darwin-x64.tar.gz"
    sha256 "ef1116563f29e1bf539d05d372516b42534e3375bee95ffe4056eb4835d219db"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
