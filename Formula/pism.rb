class Pism < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di pi"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.33"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.33/pism-darwin-arm64.tar.gz"
    sha256 "16a3e02e8483f39ab1d79054d8679b55164351e2c6a59a70bdda26e48282fa1b"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.33/pism-darwin-x64.tar.gz"
    sha256 "10ad23d9822c58f59e3561578d596e07506b8ce30dd5462c2f9354f376c5fb3e"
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
