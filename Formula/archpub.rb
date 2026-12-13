class Archpub < Formula
  desc "Turns a model of a repository's architecture into a print edition and a page"
  homepage "https://github.com/HengYangDS/architecture-publisher"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    # The release holds no Intel macOS archive, and this requirement refuses
    # an Intel Mac before anything is downloaded.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.27.0/archpub-0.27.0-macos-arm64.tar.gz"
      sha256 "8ab6450f64e1ece7fb4feba2e97d98fbc4a1dfefaeae480690fb2905e42450cc"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.27.0/archpub-0.27.0-macos-arm64.tar.gz"
      sha256 "8ab6450f64e1ece7fb4feba2e97d98fbc4a1dfefaeae480690fb2905e42450cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.27.0/archpub-0.27.0-linux-arm64.tar.gz"
      sha256 "ca3f4af51a7b72aed176325b50c79ac3d7874cae16d522b4f1c6f3ff7320f463"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.27.0/archpub-0.27.0-linux-x64.tar.gz"
      sha256 "d218f8e5c7720b3070eee55312b84cc7041873df803489f24f3dc8c918554c7f"
    end
  end

  def install
    # The archive is self-contained: bin/archpub resolves symlinks to find the
    # Node.js and Typst beside it, so the tree stays whole under libexec.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/archpub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/archpub --version")
    assert_match "name: architecture-publisher", shell_output("#{bin}/archpub skill")
  end
end
