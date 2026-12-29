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
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.2/openai-responses-proxy-rust-0.3.2-macos-arm64.tar.gz"
      sha256 "f387905c971c223f963355fcf415138fcc15db60d240743f7b1d3fab1f453a81"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.2/openai-responses-proxy-rust-0.3.2-macos-arm64.tar.gz"
      sha256 "f387905c971c223f963355fcf415138fcc15db60d240743f7b1d3fab1f453a81"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.2/openai-responses-proxy-rust-macos-arm64.manifest.json"
      sha256 "98821217733376ecf7fe2bcfc3c6c9f6036dcfcce4a614b3e242e3fd6c292398"
    end
  end

  on_linux do
    # The release holds no ARM64 Linux archive.
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.2/openai-responses-proxy-rust-0.3.2-linux-x86_64.tar.gz"
      sha256 "6a397a9b65dc13c95617414a3f967adc62d41b6328572ad2966aad6c0aac4cf1"
    end
    on_arm do
      # A formula must name a URL on every platform to load at all, so an
      # ARM64 Linux host names the x86-64 archive that the requirement above
      # refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.2/openai-responses-proxy-rust-0.3.2-linux-x86_64.tar.gz"
      sha256 "6a397a9b65dc13c95617414a3f967adc62d41b6328572ad2966aad6c0aac4cf1"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.2/openai-responses-proxy-rust-linux-x86_64.manifest.json"
      sha256 "df678772ac3e1f725b31d015c4b3247430c38befc3a74a90a17a237e85a0e390"
    end
  end

  resource "checksums" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.2/SHA256SUMS"
    sha256 "a1d80b67bb13c9182601099e7a0c12c7b3a12aec96c2d9bb3068e22e702ca03c"
  end

  resource "signature" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.2/SHA256SUMS.sig"
    sha256 "cfb62a3e5d73f69aac11115d9fadb964cf37683e94c3eb2f42e024276a9f9f39"
  end

  resource "trust-anchor" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.2/allowed-signers"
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
