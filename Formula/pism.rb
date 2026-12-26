class Pism < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di pi"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.28"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.28/pism-darwin-arm64.tar.gz"
    sha256 "3f39e9f867ef1586b5bdf10591096ce777a36841ba147a068f38b2fdcc080b96"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.28/pism-darwin-x64.tar.gz"
    sha256 "d8c4fdc2344c3cd405153a29a5a91d93da9f8bfdd60c585c1f4691d0d9bf27c5"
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
