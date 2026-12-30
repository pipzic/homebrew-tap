class Offlap < Formula
  desc "Run tests and builds on another machine over SSH"
  homepage "https://github.com/pipzic/offlap"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.2/offlap-darwin-arm64.tar.gz"
      sha256 "797d781d3548adf1af9229f97fb9efdffc957ffbb24652955d140c3d8ea3402c"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.2/offlap-darwin-amd64.tar.gz"
      sha256 "d08ccef2c322c6da8a877ea220af2191cd93e5f7223b66b0c14e46b64dcc6703"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.2/offlap-linux-arm64.tar.gz"
      sha256 "364da285f61104640f913ea7cb29e56dd8dafb576d29d0a0e0d2fafd3ae243d7"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.1.2/offlap-linux-amd64.tar.gz"
      sha256 "e1575cc48dded16d6575086c170a79bcc818da96887759c37b77bf3e2adb708e"
    end
  end

  def install
    bin.install "offlap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offlap version")
  end
end
