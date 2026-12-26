class Pism < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di pi"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.27"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.27/pism-darwin-arm64.tar.gz"
    sha256 "f83365d2feae99c7f37428e8c560ca5f7cf03526256c468225fed0696602aeb3"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.27/pism-darwin-x64.tar.gz"
    sha256 "cb8326150ba49757f32b22eede655a64fc75a185ad6efbdfe53bf394122971b3"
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
