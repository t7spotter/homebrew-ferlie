class Ferlie < Formula
  desc "A mouse-friendly terminal text editor"
  homepage "https://github.com/t7spotter/ferlie"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.1/macos-arm64"
      sha256 "04ef53243190d4883b6da5996a40637cf074cd10d642ea9e1782efeebd134bf5"
    end
    on_intel do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.1/macos-x86_64"
      sha256 "ff03d84b2895be802f667586075b1c539aa5c2f551b8a1d4be490e305a327537"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.1/linux-arm64"
      sha256 "2fe023da000d77c02ade18dbee5b1d4bfc458d10b5c19245167907baaccdc4c2"
    end
    on_intel do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.8.1/linux-x86_64"
      sha256 "5f0bcbc1928867f6dc9dd84a6ea2a3f9a00c545cd3f2e89957897cbbe92cf892"
    end
  end

  def install
    bin.install Dir["{linux,macos}-*"].first => "ferlie"
  end

  test do
    assert_equal "ferlie #{version}", shell_output("#{bin}/ferlie --version").strip
  end
end
