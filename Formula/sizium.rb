class Sizium < Formula
  desc "Get the actual size of any local or remote package"
  homepage "https://github.com/pigeonposse/sizium"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pigeonposse/sizium/releases/download/2.0.6/sizium-macos-arm64.zip"
      sha256 "7c655d39f33b75efcc6fd4b79035232aeaf41f4af0572606767de14eb6de50b1"
    end

    on_intel do
      url "https://github.com/pigeonposse/sizium/releases/download/2.0.6/sizium-macos-x64.zip"
      sha256 "25672943ce32f6cb07971556d0af7c922055b1c3e3c2954798aa147dcdc56dc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pigeonposse/sizium/releases/download/2.0.6/sizium-linux-arm64.zip"
      sha256 "9650ce8c9df9af08881644b880e2ada7ec7aef3460e4b875943639fbaa5831d4"
    end

    on_intel do
      url "https://github.com/pigeonposse/sizium/releases/download/2.0.6/sizium-linux-x64.zip"
      sha256 "414e0660e52c6a39d96c34bc0a2c6e7efe38487a7c6b82ebb81e139db93793e0"
    end
  end

  def install
    binary = if OS.mac?
      Hardware::CPU.arm? ? "sizium-macos-arm64" : "sizium-macos-x64"
    else
      Hardware::CPU.arm? ? "sizium-linux-arm64" : "sizium-linux-x64"
    end

    bin.install binary => "sizium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sizium --version")
  end
end
