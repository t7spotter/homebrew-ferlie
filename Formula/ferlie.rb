class Ferlie < Formula
  desc "A mouse-friendly terminal text editor"
  homepage "https://github.com/t7spotter/ferlie"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.0/macos-arm64"
      sha256 "02d0bd71aa001902b27935aba2197968eb6faef85dcf25f694f8954b621316c2"
    end
    on_intel do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.0/macos-x86_64"
      sha256 "366eabf380066feb3ed37b9da097a34fc6df32ee004a97e59c58c6a1d1139f2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.0/linux-arm64"
      sha256 "ca12f91f034c950bfc5953505739b44992ecdc60d1ef2292032f62d413e24ec7"
    end
    on_intel do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.0/linux-x86_64"
      sha256 "81803215b4a35ecdea1350b5e8fbf74f664b8cf0f2dc405aebdc3a56d0150c8b"
    end
  end

  def install
    bin.install Dir["{linux,macos}-*"].first => "ferlie"
  end

  test do
    assert_equal "ferlie #{version}", shell_output("#{bin}/ferlie --version").strip
  end
end
