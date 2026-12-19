# Generated from packaging/homebrew/whatthedock.rb.in by
# packaging/homebrew/render-formula.sh. Edit the template in the
# whatthedock repository, not this file.
class Whatthedock < Formula
  desc "Keyboard-driven terminal UI for Docker, Podman and Compose"
  homepage "https://github.com/allisonhere/whatthedock"
  version "0.1.45"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-darwin-amd64"
      sha256 "aa9cfbb30d1b5fc71c654eae6a234fec0721ba95b8fa9735b8d80567acccf359"
    end
    on_arm do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-darwin-arm64"
      sha256 "46b3a41e2282f95708d527e5691826a102fca1ed8dff59a1c510a6eccd7d5137"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-linux-amd64"
      sha256 "39a1becf5807a6c56eac55250c3a649049dcc32374ee791aa678509dbb8b3818"
    end
    on_arm do
      url "https://github.com/allisonhere/whatthedock/releases/download/v#{version}/whatthedock-v#{version}-linux-arm64"
      sha256 "fa22018ee530f61d3ccf8435aabb61d191f8e68a2706d591a1e248e19fdd5e9a"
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
