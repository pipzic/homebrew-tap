class Offlap < Formula
  desc "Run tests and builds on another machine over SSH"
  homepage "https://github.com/pipzic/offlap"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.1/offlap-darwin-arm64.tar.gz"
      sha256 "49537ea2ab956025525f2aa98b42479e46cf2741e7a8d2a7b09909b44925ba5b"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.1/offlap-darwin-amd64.tar.gz"
      sha256 "ea891e77ec86592b822681da5b3c6c727a73ccced167edd27b1d7fd95f011d7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.1/offlap-linux-arm64.tar.gz"
      sha256 "64d8ce1b9df4e95fb346772e1c6a2afd6006b17866e54827e78c14c2c9f7750b"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.1/offlap-linux-amd64.tar.gz"
      sha256 "432021f7644ece0f193f2466afe841e346d35b1ba6cb513cc16ad5414f370973"
    end
  end

  def install
    bin.install "offlap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offlap version")
  end
end
