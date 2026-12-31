class Offlap < Formula
  desc "Run tests and builds on another machine over SSH"
  homepage "https://github.com/pipzic/offlap"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.5/offlap-darwin-arm64.tar.gz"
      sha256 "2c1cac2abaeb2cef65e07e1e376da2684e274b8c4d345274d74cc979d92e5d38"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.5/offlap-darwin-amd64.tar.gz"
      sha256 "ee98c5fc1c8dae4ace7b678ebd4cf3ee84f58f951d8f0d964bd8216b5056db4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.5/offlap-linux-arm64.tar.gz"
      sha256 "08c921fc7fae07376adfc223d3978d91e3938a500e4286130fcd69d0acf43063"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.5/offlap-linux-amd64.tar.gz"
      sha256 "734ee180ca9639e4177c4f4bffba8ad645320739a84feeb5224840c94180a583"
    end
  end

  def install
    bin.install "offlap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offlap version")
  end
end
