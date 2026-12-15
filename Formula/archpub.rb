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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.29.0/archpub-0.29.0-macos-arm64.tar.gz"
      sha256 "930e473d62c6f0fe7d7a23df9b3696e3b09de6df14dd4e40cd41e4d166e86678"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.29.0/archpub-0.29.0-macos-arm64.tar.gz"
      sha256 "930e473d62c6f0fe7d7a23df9b3696e3b09de6df14dd4e40cd41e4d166e86678"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.29.0/archpub-0.29.0-linux-arm64.tar.gz"
      sha256 "1feeaef9e5f2d71f823517cbe413b886996282a37563c3f70f544d68c08d8e2a"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.29.0/archpub-0.29.0-linux-x64.tar.gz"
      sha256 "f3d50c688a7ad80cd56c63309c7dbe125772019ac4b1d83463835120b1ec43a3"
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
