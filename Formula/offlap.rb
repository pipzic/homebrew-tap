class Offlap < Formula
  desc "Run tests and builds on another machine over SSH"
  homepage "https://github.com/pipzic/offlap"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.3/offlap-darwin-arm64.tar.gz"
      sha256 "398b6a202916025b6540adef7ceb2fa31e569b2e628349a716ca0119f8ea1bc6"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.3/offlap-darwin-amd64.tar.gz"
      sha256 "800908885f0cdbc764c993a546cce419aa4a2735c2e4cc4c91678f49e1cc7d5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.3/offlap-linux-arm64.tar.gz"
      sha256 "f4835ce92144ee234a523a102309ef7830f1c85da9f4f69b8e1bef564400e709"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.3/offlap-linux-amd64.tar.gz"
      sha256 "9e668112f574a59c1ea96d752d734f751ac8c140e188fc28406ffa1d01e310f5"
    end
  end

  def install
    bin.install "offlap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offlap version")
  end
end
