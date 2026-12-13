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
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.28.0/archpub-0.28.0-macos-arm64.tar.gz"
      sha256 "a0fa35e122642273680b6f160d87690f28e8137312a7141dc26153b27f8456eb"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.28.0/archpub-0.28.0-macos-arm64.tar.gz"
      sha256 "a0fa35e122642273680b6f160d87690f28e8137312a7141dc26153b27f8456eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.28.0/archpub-0.28.0-linux-arm64.tar.gz"
      sha256 "c22cad0ce8c090bfe58d01305f9d25dc1006dd7e2b36b5ba4c9eacb8455a9ebe"
    end
    on_intel do
      url "https://github.com/HengYangDS/architecture-publisher/releases/download/v0.28.0/archpub-0.28.0-linux-x64.tar.gz"
      sha256 "bef1e6aae9e3c022b8fc1a6613f7c4343c178d4935e528f50d4feaf3232b8395"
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
