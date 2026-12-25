class Pism < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di pi"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.25"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.25/pism-darwin-arm64.tar.gz"
    sha256 "2f8854e7e9ded4de533da78fb00cd4ce2c48f8aab51b319b11bf8b811f677dd7"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.25/pism-darwin-x64.tar.gz"
    sha256 "4694e937adf2525a93070d8b6518ac5edee1efe7d8d9c27e3121cd1595e7ede1"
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
