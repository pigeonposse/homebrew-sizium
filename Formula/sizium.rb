class Sizium < Formula
  desc "Get the actual size of any local or remote package"
  homepage "https://github.com/pigeonposse/sizium"
  license "MIT"
  depends_on :macos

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

  def install
    binary = Hardware::CPU.arm? ? "sizium-macos-arm64" : "sizium-macos-x64"
    bin.install binary => "sizium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sizium --version")
  end
end
