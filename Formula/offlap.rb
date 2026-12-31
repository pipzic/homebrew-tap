class Offlap < Formula
  desc "Run tests and builds on another machine over SSH"
  homepage "https://github.com/pipzic/offlap"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.3.0/offlap-darwin-arm64.tar.gz"
      sha256 "d1b6d8e0b4be29497442ba4c453334bde24cc625080a61aa4a815352182ad8b4"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.3.0/offlap-darwin-amd64.tar.gz"
      sha256 "cf20d0cfc9249f664a137c81e92111f93162b26e426e2f6b03e68e733a5df6e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pipzic/offlap/releases/download/v0.3.0/offlap-linux-arm64.tar.gz"
      sha256 "563a1a67b94b94da587f27b8289a663166d91e471e72e6cc62107050af0cc7f6"
    end
    on_intel do
      url "https://github.com/pipzic/offlap/releases/download/v0.3.0/offlap-linux-amd64.tar.gz"
      sha256 "d61570fb381ac0e05a4b67a42de3d2bce925b3e2cdb9bc962749454ac9dae451"
    end
  end

  def install
    bin.install "offlap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offlap version")
  end
end
