class Offlap < Formula
  desc "Run tests and builds on another machine over SSH"
  homepage "https://github.com/pipzic/offlap"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.2.0/offlap-darwin-arm64.tar.gz"
      sha256 "97494ce7360f4710c27c30b4a1fc23fad8f1018dc42f974d5f51849fb3514157"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.2.0/offlap-darwin-amd64.tar.gz"
      sha256 "126e3d3e999f6165e55c8ce63ea785bbe14d3b46dd08b7e9f583a074a79763fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.2.0/offlap-linux-arm64.tar.gz"
      sha256 "7132a70f2db8f8eef71008572b1401c151734db743c2208e8bdb310deb56c484"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.2.0/offlap-linux-amd64.tar.gz"
      sha256 "f40beae6b820907a251d6f8d677f1aed49fe67f933e7ca46057b1d43d4730f28"
    end
  end

  def install
    bin.install "offlap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offlap version")
  end
end
