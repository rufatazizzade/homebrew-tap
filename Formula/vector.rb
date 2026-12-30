class Vector < Formula
  desc "AI-native Rust browser runtime for agentic browsing, Playwright healing, and QA audits"
  homepage "https://github.com/rufatazizzade/vector"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.5.0/vector-macos-arm64.tar.gz"
      sha256 "922b161b6c531d258bd7982e55ca3dbdfc99b7bce608ccceac29d6d50c60b1b9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.5.0/vector-linux-x64.tar.gz"
      sha256 "f51f90cee4ff8f36c41d2f44fea0e0ac092a2a8f11c6935d2c41252938e656a3"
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
