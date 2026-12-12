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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.1/archpub-0.26.1-macos-arm64.tar.gz"
      sha256 "5554ee78ff9c546bc5af100379c28717b32775620fee46a13a48a90142658dbd"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.1/archpub-0.26.1-macos-arm64.tar.gz"
      sha256 "5554ee78ff9c546bc5af100379c28717b32775620fee46a13a48a90142658dbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.1/archpub-0.26.1-linux-arm64.tar.gz"
      sha256 "a9b35a990347717c9553c107fd438dc64886cfa32a30e228f96f7c16e37c2cce"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.1/archpub-0.26.1-linux-x64.tar.gz"
      sha256 "eedcf47638cafc6af51bdef6784fba133b3340b0da32958f16ed4a2eb065da3b"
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
