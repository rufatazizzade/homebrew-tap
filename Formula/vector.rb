class Vector < Formula
  desc "AI-native Rust browser runtime for agentic browsing, Playwright healing, and QA audits"
  homepage "https://github.com/rufatazizzade/vector"
  version "0.7.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.7.2/vector-macos-arm64.tar.gz"
      sha256 "b805a32890bee870d73c738e6e917d70a3cabf5a7fce9846f8046f1d82e41be1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.7.2/vector-linux-x64.tar.gz"
      sha256 "bd640157bc87ae0936ae6b8dd6d7ab22cb9f505f74436c909bf162fda660fc6f"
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
