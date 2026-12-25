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
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.2.0/openai-responses-proxy-rust-0.2.0-macos-arm64.tar.gz"
      sha256 "9c8f19bfc73931f9b8bceb1b94d3b05ba15e0bc9f41d0adf04df9043a5137729"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.2.0/openai-responses-proxy-rust-0.2.0-macos-arm64.tar.gz"
      sha256 "9c8f19bfc73931f9b8bceb1b94d3b05ba15e0bc9f41d0adf04df9043a5137729"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.2.0/openai-responses-proxy-rust-macos-arm64.manifest.json"
      sha256 "a73b437055844bd381650d00b9f98ad692240fd5a9e6faa32c4bf203d321c511"
    end
  end

  on_linux do
    # The release holds no ARM64 Linux archive.
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.2.0/openai-responses-proxy-rust-0.2.0-linux-x86_64.tar.gz"
      sha256 "58b518a39038367141123a3a40d4548c89fb6dbc3c652389ecb873ea7988f140"
    end
    on_arm do
      # A formula must name a URL on every platform to load at all, so an
      # ARM64 Linux host names the x86-64 archive that the requirement above
      # refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.2.0/openai-responses-proxy-rust-0.2.0-linux-x86_64.tar.gz"
      sha256 "58b518a39038367141123a3a40d4548c89fb6dbc3c652389ecb873ea7988f140"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.2.0/openai-responses-proxy-rust-linux-x86_64.manifest.json"
      sha256 "e54796f3f68d7fd774320b15cfd8723f117987921d5d8a71ec8bc6392d799bd2"
    end
  end

  resource "checksums" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.2.0/SHA256SUMS"
    sha256 "d9589c16584f261b7830af937e770fde28013119e94d9a5e2116de1bb88740c5"
  end

  resource "signature" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.2.0/SHA256SUMS.sig"
    sha256 "03c0cb9600c497457c7a236087a098d48c6d30de3e5623f1a1f7964cc852f72b"
  end

  resource "trust-anchor" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.2.0/allowed-signers"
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
