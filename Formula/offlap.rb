class Offlap < Formula
  desc "Run tests and builds on another machine over SSH"
  homepage "https://github.com/pipzic/offlap"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.2.1/offlap-darwin-arm64.tar.gz"
      sha256 "9af5e222a7a3ab02f0c14dbe2b05bda15ddfe98e58059a65b116e34336aa3445"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.2.1/offlap-darwin-amd64.tar.gz"
      sha256 "929d120ee712f20d5b0364e70b37d340ba0cadf97a9d4b515db03880b058007b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.2.1/offlap-linux-arm64.tar.gz"
      sha256 "0690a639f8522f541332c1b259e225446a0651e851ee273a2fbe96395ccb6bf1"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.2.1/offlap-linux-amd64.tar.gz"
      sha256 "81e4e3a42ceb76690bfc7774cdeaeb8c83f843b52118a9a2d958078f24d606af"
    end
  end

  def install
    bin.install "offlap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offlap version")
  end
end
