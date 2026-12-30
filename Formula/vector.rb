class Vector < Formula
  desc "AI-native Rust browser runtime for agentic browsing, Playwright healing, and QA audits"
  homepage "https://github.com/rufatazizzade/vector"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.6.0/vector-macos-arm64.tar.gz"
      sha256 "1a776860380c567784f35988f4ac254666c079a95a9843c1f1115b159ec2df38"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.6.0/vector-linux-x64.tar.gz"
      sha256 "7c5ab2e81cfecf836052fe7bb884a458f69a14e224b5341038fad05a3bc04507"
    end
  end

  def install
    bin_name = OS.mac? ? "vector-macos-arm64" : "vector-linux-x64"
    bin.install bin_name => "vector"
  end

  test do
    assert_match "vector #{version}", shell_output("#{bin}/vector --version")
  end
end
