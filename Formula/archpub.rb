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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.23.0/archpub-0.23.0-macos-arm64.tar.gz"
      sha256 "ef61607efd93a716b893ce6518db99900bc5daea9352256fb4afe486ac123187"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.23.0/archpub-0.23.0-macos-arm64.tar.gz"
      sha256 "ef61607efd93a716b893ce6518db99900bc5daea9352256fb4afe486ac123187"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.23.0/archpub-0.23.0-linux-arm64.tar.gz"
      sha256 "e60d80019284d3cb0bd25bd446a469eb4d0488716a356be756da7bda46b25220"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.23.0/archpub-0.23.0-linux-x64.tar.gz"
      sha256 "2de360e49156761f45351fa8743335ec94d9e81363ea593d89c09371367f59af"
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
