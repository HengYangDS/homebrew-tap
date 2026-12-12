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
      sha256 "af77083d39ac6a90c69f53a6469923e2990558e128bd4a5df58de82fa82e3a77"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.1/archpub-0.26.1-macos-arm64.tar.gz"
      sha256 "af77083d39ac6a90c69f53a6469923e2990558e128bd4a5df58de82fa82e3a77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.1/archpub-0.26.1-linux-arm64.tar.gz"
      sha256 "4cb34fb1f810711eee4890a92ae6778505ef39c8b10a8c33007f73057718210e"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.1/archpub-0.26.1-linux-x64.tar.gz"
      sha256 "029def89e36119be8f56da3164f131a06b68f652ccafa584cafdaae8b54077b5"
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
