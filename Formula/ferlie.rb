class Ferlie < Formula
  desc "A mouse-friendly terminal text editor"
  homepage "https://github.com/t7spotter/ferlie"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.2/macos-arm64"
      sha256 "9cc31109430f75b565eab08d737bd37eb7c896a97a736780f6c7594170e23949"
    end
    on_intel do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.2/macos-x86_64"
      sha256 "25f351d93ac01c52a8bbc9eb2ae6ddae0a35ea6f6ded05478c9394f39bf884c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.2/linux-arm64"
      sha256 "85a25a8beadbd0fb31e4b7e40a656a9cbd73027ec520c99b971558166eb00572"
    end
    on_intel do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.2/linux-x86_64"
      sha256 "7bee8b3a8681db3dbca1c87dc0c1907dd6d1a802d406e5668f5912382b5f7e47"
    end
  end

  def install
    bin.install Dir["{linux,macos}-*"].first => "ferlie"
  end

  test do
    assert_equal "ferlie #{version}", shell_output("#{bin}/ferlie --version").strip
  end
end
