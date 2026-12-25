class Pism < Formula
  desc "Elenca, cerca, sposta e cestina le chat locali di pi"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  version "0.1.26"

  on_arm do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.26/pism-darwin-arm64.tar.gz"
    sha256 "ca5c88a90c0ffe7254248295f2a31dae3d4a0069dea0a9297a92cc395fa1c31c"
  end
  on_intel do
    url "https://github.com/daniele-russano/homebrew-tap/releases/download/v0.1.26/pism-darwin-x64.tar.gz"
    sha256 "8fc168a21bf12dfa5173808341261fa4f1df0f89474079ec190e41ce8d9bb494"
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
