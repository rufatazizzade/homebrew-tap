class Vector < Formula
  desc "AI-native Rust browser runtime for agentic browsing, Playwright healing, and QA audits"
  homepage "https://github.com/rufatazizzade/vector"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.4.0/vector-macos-arm64.tar.gz"
      sha256 "4b929de04660f06acb6d7f3ae6f397a75da79b10e6cbe3e8f9a7dee3bddf5d9f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.4.0/vector-linux-x64.tar.gz"
      sha256 "e2f70a949c2bb27b1e2ccdebb82ef33f3c122dcaafd93e96419fb5719e99d4e1"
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
