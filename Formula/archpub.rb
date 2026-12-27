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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.31.1/archpub-0.31.1-macos-arm64.tar.gz"
      sha256 "feca91af3cc00b6a2c26087a24d0d9e72601a4548d1f397efb39cf28a3513764"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.31.1/archpub-0.31.1-macos-arm64.tar.gz"
      sha256 "feca91af3cc00b6a2c26087a24d0d9e72601a4548d1f397efb39cf28a3513764"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.31.1/archpub-0.31.1-linux-arm64.tar.gz"
      sha256 "8276ef349e543b69a5f79d393fba482d3e8892d6acb6f2e949056e2d2c684a9b"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.31.1/archpub-0.31.1-linux-x64.tar.gz"
      sha256 "855d7ca621e953ad564fe15d529db4ac0498c0d37f44ba1efab64171195d531f"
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
