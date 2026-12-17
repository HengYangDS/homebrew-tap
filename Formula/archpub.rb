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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.30.0/archpub-0.30.0-macos-arm64.tar.gz"
      sha256 "e20a806ac5d4b1960e3e6c08eb8ee0e8c483d1c0e8636c1ecd2eb27e04c9e2dd"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.30.0/archpub-0.30.0-macos-arm64.tar.gz"
      sha256 "e20a806ac5d4b1960e3e6c08eb8ee0e8c483d1c0e8636c1ecd2eb27e04c9e2dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.30.0/archpub-0.30.0-linux-arm64.tar.gz"
      sha256 "625406be3dd86978900d7f79d7bc633afc475b51abce513e2f8720f46c8d6a32"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.30.0/archpub-0.30.0-linux-x64.tar.gz"
      sha256 "ada9e685fbc669f78c086284ed0154d05b1363ef7f80aea528772b436274c2b5"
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
