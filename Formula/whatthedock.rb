# Generated from packaging/homebrew/whatthedock.rb.in by
# packaging/homebrew/render-formula.sh. Edit the template in the
# whatthedock repository, not this file.
class Whatthedock < Formula
  desc "Keyboard-driven terminal UI for Docker, Podman and Compose"
  homepage "https://github.com/allisonhere/whatthedock"
  version "0.1.41"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-darwin-amd64"
      sha256 "49b434620070294842a9878e930e59111a145af304bfb1046a4b1323dbf84898"
    end
    on_arm do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-darwin-arm64"
      sha256 "71852fb9ab066ae621c256b448d6d205dd53ae7847ca7a3174872cbb99b8bd85"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-linux-amd64"
      sha256 "45fcf300b4163f78c0b60fd4cf1fe76d251f5af5e07b2ef4130a5a14fe186968"
    end
    on_arm do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-linux-arm64"
      sha256 "14dd8bb495bd44f9702c82fd3f57061bf87a6e4f6dd74c929205d4eddef9deb6"
    end
  end

  def install
    # The release asset is a bare binary named whatthedock-v<ver>-<os>-<arch>.
    bin.install Dir["whatthedock-v*"].first => "whatthedock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whatthedock --version")
  end
end
