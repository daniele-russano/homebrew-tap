class Pism < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di pi"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.32"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.32/pism-darwin-arm64.tar.gz"
    sha256 "d797b656985700fbbbd95ad0e1927ee2caef74dc81fafbc8d86c748016a5b622"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.32/pism-darwin-x64.tar.gz"
    sha256 "9099723747a8578084d87f84f4de9751bf72bb276fb0d6f8c40c3fd3c09edd8a"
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
