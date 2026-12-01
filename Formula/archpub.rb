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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.25.0/archpub-0.25.0-macos-arm64.tar.gz"
      sha256 "7bf7c8343b061ddf2ea968502b343d54095740fe9041250f961c545dc8b1b3a6"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.25.0/archpub-0.25.0-macos-arm64.tar.gz"
      sha256 "7bf7c8343b061ddf2ea968502b343d54095740fe9041250f961c545dc8b1b3a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.25.0/archpub-0.25.0-linux-arm64.tar.gz"
      sha256 "1635794042c043add05d9561572894ece89b41020f2cf02f553319a6ac15fb1a"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.25.0/archpub-0.25.0-linux-x64.tar.gz"
      sha256 "d35fb6f09174dd5db197ceb9bac7afd21f0a333feba1f591a8ac2da2d5686d61"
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
