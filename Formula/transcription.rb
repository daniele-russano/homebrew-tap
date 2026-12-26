class Transcription < Formula
  desc "Trascrizione di audio in italiano con Cohere Transcribe 2.0 (Metal)"
  homepage "https://github.com/daniele-russano/homebrew-tap"
  url "https://github.com/daniele-russano/homebrew-tap/releases/download/transcription-v0.1.10/transcription-0.1.10.tar.gz"
  sha256 "c7218aa269bd05f42974b01801397f01d446034a22d86b13890a0aaa925a2c9c"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on "python@3.14"

  # transcribe-cli è nel tarball, compilato dal workflow di release con
  # scripts/build-transcribe-cli.sh dallo stesso tag del checkout
  # (TRANSCRIBE_CPP_VERSION). Statico, dipende solo da librerie di sistema.

  # Vedi install: gli ID @rpath/... delle dylib di PyAV vanno lasciati così.
  preserve_rpath

  # Wheel ufficiale, con le librerie FFmpeg incluse. Le formule di solito
  # compilano i pacchetti Python dai sorgenti (std_pip_args forza
  # --no-binary=:all:), ma PyAV andrebbe compilato contro l'ffmpeg di
  # Homebrew, di cui non garantisce il supporto per ogni versione. URL e hash
  # vengono da uv.lock: è la stessa versione usata nel checkout.
  resource "av" do
    url "https://files.pythonhosted.org/packages/8a/05/533b7f47d564d2936784bcf7baf693213ec6be8820a43c4a37060bd92639/av-18.1.1-cp311-abi3-macosx_14_0_arm64.whl"
    sha256 "bf001d2390ac0f7d58b252109e130b2042da0bdcd887c0e41425b96dd9859f32"
  end

  def install
    python = formula_opt_bin("python@3.14")/"python3.14"
    system python, "-m", "venv", libexec

    av = resource("av")
    wheel = buildpath/File.basename(av.url)
    cp av.cached_download, wheel
    system libexec/"bin/python", "-m", "pip", "install", "--no-deps", "--no-index", wheel

    # Le dylib della wheel hanno ID segnaposto (/DLC/av/.dylibs/...) e header
    # senza spazio libero: Homebrew fallisce nel riscriverli con il percorso
    # del Cellar (MachO::HeaderPadError). Un ID @rpath/... è più corto, quindi
    # entra, e con preserve_rpath Homebrew non lo tocca più. Il caricamento
    # non cambia: i moduli di av le referenziano via @loader_path.
    site_packages = libexec/Language::Python.site_packages(python)
    (site_packages/"av/.dylibs").glob("*.dylib").each do |dylib|
      MachO::Tools.change_dylib_id(dylib, "@rpath/#{dylib.basename}")
      system "codesign", "--force", "--sign", "-", dylib
    end

    libexec.install "transcription.py", "audio_utils.py", "transcribe-cli"
    (pkgshare/"licenses").install Dir["transcribe.cpp-*"]

    (bin/"transcription").write <<~SH
      #!/bin/bash
      export TRANSCRIPTION_INSTALLED=1
      export TRANSCRIBE_CPP_BIN="#{libexec}/transcribe-cli"
      exec "#{libexec}/bin/python" "#{libexec}/transcription.py" "$@"
    SH
  end

  def caveats
    <<~EOS
      Al primo avvio viene scaricato il modello (~2,4 GB) in:
        ~/Library/Application Support/transcription/models

      Uso:
        transcription lezione.m4a altra-registrazione.mp3
      Il testo viene salvato in un .md accanto a ogni file audio.
    EOS
  end

  test do
    assert_match "file audio da trascrivere", shell_output("#{bin}/transcription --help")
    system libexec/"bin/python", "-c", "import av"
    assert_match "--timestamps", shell_output("#{libexec}/transcribe-cli --help 2>&1")
  end
end
