class Ccsm < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di Claude Code"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.32"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.32/ccsm-darwin-arm64.tar.gz"
    sha256 "51330a993870037e2e610523602e4d0f62ac0c4b52771dedc8451874e8492eeb"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.32/ccsm-darwin-x64.tar.gz"
    sha256 "e061f03f8074f9b31f8f6a6368831b427201c569c56de4e176f5ae5807e2515d"
  end

  depends_on :macos

  def install
    bin.install "ccsm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccsm --version")
  end
end
