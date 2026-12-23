class Ccsm < Formula
  desc "Claude Code Session Manager: elenca, cerca e cestina le sessioni locali"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.22"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.22/ccsm-darwin-arm64.tar.gz"
    sha256 "a3c3a04d09d4163ceb0ef518d166c6d9262950af2e24c8c06f2900758418b305"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.22/ccsm-darwin-x64.tar.gz"
    sha256 "c74a710de6ff1880cb47e8c166e06526bde2f2972166ebc561ad60ad33e9f368"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
