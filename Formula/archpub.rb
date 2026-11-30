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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.24.0/archpub-0.24.0-macos-arm64.tar.gz"
      sha256 "08f590d32bda90f0bc39174ec108afbb570d1026fa884958e236fb17e86d3776"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.24.0/archpub-0.24.0-macos-arm64.tar.gz"
      sha256 "08f590d32bda90f0bc39174ec108afbb570d1026fa884958e236fb17e86d3776"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.24.0/archpub-0.24.0-linux-arm64.tar.gz"
      sha256 "6e8d4f5c464c8d216904834e7387c0020b2bbf465a79062e6289b3873f391a69"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.24.0/archpub-0.24.0-linux-x64.tar.gz"
      sha256 "c3cb1ca315da9d17a8bb6dabf03f5911a16546ebd3b510e2ea20edca668e32c7"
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
