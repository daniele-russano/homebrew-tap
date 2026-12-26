class Pism < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di pi"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.30"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.30/pism-darwin-arm64.tar.gz"
    sha256 "b3d00380dce9aaa59ed492b11be5782a156a280df1c97676af8c57e99ec7570c"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.30/pism-darwin-x64.tar.gz"
    sha256 "b3c5e3ef65cfc79f7a3b7b6ee51c6382cda3e062cf66ec30c332647346f10d8c"
  end

  depends_on :macos

  def install
    bin.install "pism"
    pkgshare.install "pism-process-title.ts"
  end

  def caveats
    <<~EOS
      Per sapere quali chat sono aperte, pism usa un'estensione di pi. Una volta sola:
        mkdir -p ~/.pi/agent/extensions
        ln -sf #{opt_pkgshare}/pism-process-title.ts ~/.pi/agent/extensions/
      Nei pi già aperti: /reload
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pism --version")
  end
end
