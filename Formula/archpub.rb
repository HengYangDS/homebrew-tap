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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.32.0/archpub-0.32.0-macos-arm64.tar.gz"
      sha256 "3efe25f334ce3d5ebd7faa45089fb8190d8a6aaebaf04dcad3f36708d1faa267"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.32.0/archpub-0.32.0-macos-arm64.tar.gz"
      sha256 "3efe25f334ce3d5ebd7faa45089fb8190d8a6aaebaf04dcad3f36708d1faa267"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.32.0/archpub-0.32.0-linux-arm64.tar.gz"
      sha256 "0a7be8cc1524b004a1932e4569896a659e2446fb65f4e8909d9c5344eb176031"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.32.0/archpub-0.32.0-linux-x64.tar.gz"
      sha256 "705459c1f10959d0600e357424babc0d1520d7108d8201dad6c30cbc8e13d478"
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
