class Vector < Formula
  desc "AI-native Rust browser runtime for agentic browsing, Playwright healing, and QA audits"
  homepage "https://github.com/rufatazizzade/vector"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.7.0/vector-macos-arm64.tar.gz"
      sha256 "c291668e1f36ce8c7209644348ee741ad1f61cd90e6d344a0560c050822f325c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.7.0/vector-linux-x64.tar.gz"
      sha256 "b16a8f02c5f5d4177a7b48b318c024c0713458cfd193a82676ee42a43c555f7d"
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
