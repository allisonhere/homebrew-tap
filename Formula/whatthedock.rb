# Generated from packaging/homebrew/whatthedock.rb.in by
# packaging/homebrew/render-formula.sh. Edit the template in the
# whatthedock repository, not this file.
class Whatthedock < Formula
  desc "Keyboard-driven terminal UI for Docker, Podman and Compose"
  homepage "https://github.com/allisonhere/whatthedock"
  version "0.1.44"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-darwin-amd64"
      sha256 "9fd07f1966953420715088c6d36be30292bb6aef9bb3102981387635da005803"
    end
    on_arm do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-darwin-arm64"
      sha256 "214cfac527f6b0e5113b6b3ca1e664b45b1a648b14dba70fc92f97428091ba61"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-linux-amd64"
      sha256 "88c29bf6b74be5ad082d097d8b49276a75353328ad81e0e89c35ddba1f3d50a9"
    end
    on_arm do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-linux-arm64"
      sha256 "9fd0860e18d1a4f09149dd344ea6bf17a21762e2a03cdd866c1f8d9f912422c5"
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
