class Ccsm < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di Claude Code"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.29"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.29/ccsm-darwin-arm64.tar.gz"
    sha256 "52e762d3db9ade5bfdf26b5d81cf91363fffdd261d7881202f7e403eaf326d48"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.29/ccsm-darwin-x64.tar.gz"
    sha256 "7200b9f9ab9c928efe44383a3a3a9945f1723d4d00616b172fa37cc135d143ad"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
