class Pism < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di pi"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.31"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.31/pism-darwin-arm64.tar.gz"
    sha256 "0f3e44aa3d7ce633d9a3d48ac56811aa17d0d26b93fb13ac43850812a6cd1279"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.31/pism-darwin-x64.tar.gz"
    sha256 "2675fd8a2815c7885b5f6fae24f81526cf3802ea1edaa2b0d432a872dc8b297a"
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
