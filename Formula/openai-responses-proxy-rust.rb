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
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.1/openai-responses-proxy-rust-0.3.1-macos-arm64.tar.gz"
      sha256 "6f9b595c978f4afdb99a570b497ffb5a7595bc13d8e7b15a2d620473e4d6f604"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.1/openai-responses-proxy-rust-0.3.1-macos-arm64.tar.gz"
      sha256 "6f9b595c978f4afdb99a570b497ffb5a7595bc13d8e7b15a2d620473e4d6f604"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.1/openai-responses-proxy-rust-macos-arm64.manifest.json"
      sha256 "425ecab87e5786c01c687b7ec23a304aa5f3ee969deff6c96005246c996df13d"
    end
  end

  on_linux do
    # The release holds no ARM64 Linux archive.
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.1/openai-responses-proxy-rust-0.3.1-linux-x86_64.tar.gz"
      sha256 "2817e8ac72d8e8dd90d8930e3112d01cd69149edf70da88bacc7661f1a5f4cfb"
    end
    on_arm do
      # A formula must name a URL on every platform to load at all, so an
      # ARM64 Linux host names the x86-64 archive that the requirement above
      # refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.1/openai-responses-proxy-rust-0.3.1-linux-x86_64.tar.gz"
      sha256 "2817e8ac72d8e8dd90d8930e3112d01cd69149edf70da88bacc7661f1a5f4cfb"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.1/openai-responses-proxy-rust-linux-x86_64.manifest.json"
      sha256 "a2983483e5323bf7f0ad8e50395c30c0415ea8ec597a0a27ae38dc1ceffdb679"
    end
  end

  resource "checksums" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.1/SHA256SUMS"
    sha256 "b200084a9e7ce29b7cebe6dff786f2f5d0f5c609c48ab0fdfe3361e2e40ec16b"
  end

  resource "signature" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.1/SHA256SUMS.sig"
    sha256 "5a501149e7283b14d40c5c535a5e88ab85ee5e47fd4dbc9a43e9fa6d568c7ca8"
  end

  resource "trust-anchor" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.1/allowed-signers"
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
