class Vector < Formula
  desc "AI-native Rust browser runtime for agentic browsing, Playwright healing, and QA audits"
  homepage "https://github.com/rufatazizzade/vector"
  version "0.7.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.7.3/vector-macos-arm64.tar.gz"
      sha256 "e8e0763d1c74375128716af48083b81c45a2a2ed1093af07ebacd7dabd0abb17"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.7.3/vector-linux-x64.tar.gz"
      sha256 "854511deafc0cb5d790efe4b4b839e56d5d4c20424699cf2504a43d3109c80fe"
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
