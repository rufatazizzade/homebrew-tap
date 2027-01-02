class Vector < Formula
  desc "AI-native Rust browser runtime for agentic browsing, Playwright healing, and QA audits"
  homepage "https://github.com/rufatazizzade/vector"
  version "0.7.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.7.1/vector-macos-arm64.tar.gz"
      sha256 "97556fa77804d2ec926b7d2057d9247035835c3e9565a0eae4e09193aedaa442"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/rufatazizzade/vector/releases/download/v0.7.1/vector-linux-x64.tar.gz"
      sha256 "122429af756a382ebd12bad5051b9c0c576b51f854251db69870a32147ffd7ab"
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
