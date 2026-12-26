class Pism < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di pi"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.29"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.29/pism-darwin-arm64.tar.gz"
    sha256 "3023130a18f3064ea46453fbcf393df0c24b12733b1f702375803b5377598333"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.29/pism-darwin-x64.tar.gz"
    sha256 "fecee36e138294fc6174e0318539162e6ca0bd11b74a18f2ee73ebd469b3c936"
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
