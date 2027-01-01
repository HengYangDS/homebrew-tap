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
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.6/openai-responses-proxy-rust-0.3.6-macos-arm64.tar.gz"
      sha256 "b91bc3cbc7ac75ba5bb63eb35ce5e5bf61703de7d84572544c6b95c8a93fd2a7"
    end
    on_intel do
      # A formula must name a URL on every platform to load at all, so an
      # Intel Mac names the ARM64 archive that the requirement above refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.6/openai-responses-proxy-rust-0.3.6-macos-arm64.tar.gz"
      sha256 "b91bc3cbc7ac75ba5bb63eb35ce5e5bf61703de7d84572544c6b95c8a93fd2a7"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.6/openai-responses-proxy-rust-macos-arm64.manifest.json"
      sha256 "bd36fe048c343924596c69d45c196dfc57026d08e6d11cac76a10d5682d26f67"
    end
  end

  on_linux do
    # The release holds no ARM64 Linux archive.
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.6/openai-responses-proxy-rust-0.3.6-linux-x86_64.tar.gz"
      sha256 "a71dae5cdb3894aaf80781ccc5fa42803c799fd8e3a13d15c2b6ac1bdbaa5398"
    end
    on_arm do
      # A formula must name a URL on every platform to load at all, so an
      # ARM64 Linux host names the x86-64 archive that the requirement above
      # refuses.
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.6/openai-responses-proxy-rust-0.3.6-linux-x86_64.tar.gz"
      sha256 "a71dae5cdb3894aaf80781ccc5fa42803c799fd8e3a13d15c2b6ac1bdbaa5398"
    end

    resource "manifest" do
      url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.6/openai-responses-proxy-rust-linux-x86_64.manifest.json"
      sha256 "19cec06103e79a3dca46d47705af8f25cb7ca6da2a41fb351d6e0c85e1686cad"
    end
  end

  resource "checksums" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.6/SHA256SUMS"
    sha256 "14b166f727b6314c0156cb9273f378d84176fda873b075cbfdccc87d0705d807"
  end

  resource "signature" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.6/SHA256SUMS.sig"
    sha256 "87d4e512653b65eee4c0b95e61b821a243d3b7ec42d8a1aba9eb12c5abfbb789"
  end

  resource "trust-anchor" do
    url "https://github.com/HengYangDS/openai-responses-proxy-rust/releases/download/v0.3.6/allowed-signers"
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
