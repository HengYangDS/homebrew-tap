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
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.4/openai-responses-proxy-rust-0.3.4-macos-arm64.tar.gz"
      sha256 "ffc31037b2695c0fe4bd3e8adbd6985696f38781e5706e6c0efc4db42dc62feb"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.4/openai-responses-proxy-rust-0.3.4-macos-arm64.tar.gz"
      sha256 "ffc31037b2695c0fe4bd3e8adbd6985696f38781e5706e6c0efc4db42dc62feb"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.4/openai-responses-proxy-rust-macos-arm64.manifest.json"
      sha256 "d7544d5fdb12a27be0b679a640ad991c2bf60a3e3851485710d597bc8092e48a"
    end
  end

  on_linux do
    # The release holds no ARM64 Linux archive.
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.4/openai-responses-proxy-rust-0.3.4-linux-x86_64.tar.gz"
      sha256 "f92d242dc496796b4f0be6170505c13bd2e20edf0a2298a8552c492cbb046735"
    end
    on_arm do
      # A formula must name a URL on every platform to load at all, so an
      # ARM64 Linux host names the x86-64 archive that the requirement above
      # refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.4/openai-responses-proxy-rust-0.3.4-linux-x86_64.tar.gz"
      sha256 "f92d242dc496796b4f0be6170505c13bd2e20edf0a2298a8552c492cbb046735"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.4/openai-responses-proxy-rust-linux-x86_64.manifest.json"
      sha256 "8b9b1c535891847cbd26efc65b77f494d21599e6ae43d25b57632148c66c5356"
    end
  end

  resource "checksums" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.4/SHA256SUMS"
    sha256 "40792a978ba38546ff67c838338a98e62455b2e2775069cdd533a269f41576fa"
  end

  resource "signature" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.4/SHA256SUMS.sig"
    sha256 "237192d7f59ab78277a82dc2db51119604d8b1594c4d3e98e93395bbbd248791"
  end

  resource "trust-anchor" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.4/allowed-signers"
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
