class Ccsm < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di Claude Code"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.26"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.26/ccsm-darwin-arm64.tar.gz"
    sha256 "66f2cd5dd4807f31a22331ad2138024673de55dc1031a169e1f54cdee5ea96b5"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.26/ccsm-darwin-x64.tar.gz"
    sha256 "b3c8a7d52f05b7e95fb7b4c89d824881b5088267ce8be68d8b228cb0dd55ebbc"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
