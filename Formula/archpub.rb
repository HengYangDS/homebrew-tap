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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.0/archpub-0.26.0-macos-arm64.tar.gz"
      sha256 "a6d522cb61565abac3859e45f6a682ee9101e0e463b30dc43fbdbf92636d4e0c"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.0/archpub-0.26.0-macos-arm64.tar.gz"
      sha256 "a6d522cb61565abac3859e45f6a682ee9101e0e463b30dc43fbdbf92636d4e0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.0/archpub-0.26.0-linux-arm64.tar.gz"
      sha256 "ab66f8308dce78429ec90e9683db6e1e964b8dc4c5ea7f3a17037a904527839f"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.26.0/archpub-0.26.0-linux-x64.tar.gz"
      sha256 "17cda196b81ffb079b05bcd39c4ee0aac4c3c8596fc2de41a9221ef6f932ffd8"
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
