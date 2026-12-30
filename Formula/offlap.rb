class Offlap < Formula
  desc "Run tests and builds on another machine over SSH"
  homepage "https://github.com/pipzic/offlap"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.0/offlap-darwin-arm64.tar.gz"
      sha256 "7ffc540300f6e5e1be0155efd88f08bb2db4fe7e312d68603e292d98527e2fcf"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.0/offlap-darwin-amd64.tar.gz"
      sha256 "b0d12cff3c77cd57350850c6bb0fca50e2d0bd9b75264051f65d6b4e8841adf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.0/offlap-linux-arm64.tar.gz"
      sha256 "da243b96b1f5fc95a917de7cd2e3e2e65ec3f3ebac149b6fa174646346bd3346"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.0/offlap-linux-amd64.tar.gz"
      sha256 "a355f95a0b2a14f11470fe6ed705885bdaad1ca6cab6cc258f313d87458c4ed7"
    end
  end

  def install
    bin.install "offlap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offlap version")
  end
end
