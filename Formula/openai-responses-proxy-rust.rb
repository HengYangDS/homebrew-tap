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
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.0/openai-responses-proxy-rust-0.3.0-macos-arm64.tar.gz"
      sha256 "a05658afe78d6fee35be04c9f6521b3cacdd7f3e2049bad447cfe24fc2f3baa3"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.0/openai-responses-proxy-rust-0.3.0-macos-arm64.tar.gz"
      sha256 "a05658afe78d6fee35be04c9f6521b3cacdd7f3e2049bad447cfe24fc2f3baa3"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.0/openai-responses-proxy-rust-macos-arm64.manifest.json"
      sha256 "b2f0ef7f0c19369882073d28eca52ee1ec40e560acee75f396f05bc3e2960a77"
    end
  end

  on_linux do
    # The release holds no ARM64 Linux archive.
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.0/openai-responses-proxy-rust-0.3.0-linux-x86_64.tar.gz"
      sha256 "6c1deb23986d3cb079b788a59692c725eac3f80af970866d6adf441ab433b9ae"
    end
    on_arm do
      # A formula must name a URL on every platform to load at all, so an
      # ARM64 Linux host names the x86-64 archive that the requirement above
      # refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.0/openai-responses-proxy-rust-0.3.0-linux-x86_64.tar.gz"
      sha256 "6c1deb23986d3cb079b788a59692c725eac3f80af970866d6adf441ab433b9ae"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.0/openai-responses-proxy-rust-linux-x86_64.manifest.json"
      sha256 "5ff71fb8a8be19eceeff9c34ccbf337300edaf6d139da7e946749403c38a8054"
    end
  end

  resource "checksums" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.0/SHA256SUMS"
    sha256 "c1cd39cfbdf35208b4ccda019e13c0be85c6c33d867ff3ce75e6bfde38f32b04"
  end

  resource "signature" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.0/SHA256SUMS.sig"
    sha256 "a2e6383f97133dd8dc32883520ac1131a8d8e1c148e96322ff6601ccfe32ae38"
  end

  resource "trust-anchor" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.0/allowed-signers"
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
