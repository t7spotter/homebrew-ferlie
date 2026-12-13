class Ferlie < Formula
  desc "A mouse-friendly terminal text editor"
  homepage "https://github.com/t7spotter/ferlie"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.9.0/macos-arm64"
      sha256 "09567407dff548df968d10eab9c6ea7b64ff3e8a96f3aa342260be4d808a6ab6"
    end
    on_intel do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.9.0/macos-x86_64"
      sha256 "cc1d45e5d4689f0d831421bfa2f3549289878514eb0c97d2089c9da6d5405591"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.9.0/linux-arm64"
      sha256 "6c69a99bcfa33092691675c871e973c74d2ce8aea6c729014f71db7e55843a04"
    end
    on_intel do
      url "https://github.com/t7spotter/ferlie/releases/download/v0.9.0/linux-x86_64"
      sha256 "9ebf9a5bd8b1663b4554dde9a58158834850b1bcbc66b4a03f53d82e836a94ce"
    end
  end

  def install
    bin.install Dir["{linux,macos}-*"].first => "ferlie"
  end

  test do
    assert_equal "ferlie #{version}", shell_output("#{bin}/ferlie --version").strip
  end
end
