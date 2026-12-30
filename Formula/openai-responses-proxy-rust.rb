class OpenaiResponsesProxyRust < Formula
  desc "Local loopback proxy for OpenAI Responses APIs"
  homepage "https://github.com/HengYangDS/openai-responses-proxy-rust"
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
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.3/openai-responses-proxy-rust-0.3.3-macos-arm64.tar.gz"
      sha256 "ada5bdc65b747696c82dd670d09ca9d09efa8f562c277ad87833b43494b8797c"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.3/openai-responses-proxy-rust-0.3.3-macos-arm64.tar.gz"
      sha256 "ada5bdc65b747696c82dd670d09ca9d09efa8f562c277ad87833b43494b8797c"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.3/openai-responses-proxy-rust-macos-arm64.manifest.json"
      sha256 "b2245c5590a6bf7aa5ede589fdedd8359a4eec4aa63351f6c87bd78688d84a59"
    end
  end

  on_linux do
    # The release holds no ARM64 Linux archive.
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.3/openai-responses-proxy-rust-0.3.3-linux-x86_64.tar.gz"
      sha256 "475641d08afa831081260140ce169cda6c54d6946c2d123bfb153f65173cb4b0"
    end
    on_arm do
      # A formula must name a URL on every platform to load at all, so an
      # ARM64 Linux host names the x86-64 archive that the requirement above
      # refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.3/openai-responses-proxy-rust-0.3.3-linux-x86_64.tar.gz"
      sha256 "475641d08afa831081260140ce169cda6c54d6946c2d123bfb153f65173cb4b0"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.3/openai-responses-proxy-rust-linux-x86_64.manifest.json"
      sha256 "39ecf61fadff3fdb0a279f6d8d09b8be9f340e78312119751e5e6c9ddb0160b2"
    end
  end

  resource "checksums" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.3/SHA256SUMS"
    sha256 "bffe0a70877fa045583d63cf2f3406e0bd5e29a3bf708f2b6ac12a8295455eeb"
  end

  resource "signature" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.3/SHA256SUMS.sig"
    sha256 "f7c0c2d845eb2ca3242c68d7c28ae0d8b4746ba802f9497eb16d9d84051425d7"
  end

  resource "trust-anchor" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.3/allowed-signers"
    sha256 "65f620aad5fd69f6d48498034fca446eb46b2827b3349ed80db24a1ef75d2758"
  end

  def archive_name
    platform = OS.mac? ? "macos-arm64" : "linux-x86_64"
    "#{name}-#{version}-#{platform}.tar.gz"
  end

  def install
    bin.install "bin/openai-responses-proxy-rust"

    # The product's own installer verifies and activates the signed release
    # archive, so the complete release kit stays available beside the CLI.
    release = libexec/"release"
    release.install cached_download => archive_name
    resource("manifest").stage { release.install Dir["*"] }
    resource("checksums").stage { release.install "SHA256SUMS" }
    resource("signature").stage { release.install "SHA256SUMS.sig" }
    resource("trust-anchor").stage { release.install "allowed-signers" }
  end

  def caveats
    <<~EOS
      The proxy service was not started. Install the signed release and start
      its supervised user service with:

        #{opt_bin}/openai-responses-proxy-rust install \\
          --asset #{opt_libexec}/release/#{archive_name} \\
          --trust-anchor #{opt_libexec}/release/allowed-signers

      Pass --port PORT on a first install to choose a listener port other than
      8792. After a brew upgrade, run the install command again with the new
      release kit.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openai-responses-proxy-rust --version")
    assert_path_exists libexec/"release"/archive_name
    assert_path_exists libexec/"release"/"allowed-signers"
  end
end
