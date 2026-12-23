class Sizium < Formula
  desc "Get the actual size of any local or remote package"
  homepage "https://github.com/pigeonposse/sizium"
  license "MIT"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/pigeonposse/sizium/releases/download/2.1.0/sizium-macos-arm64.zip"
      sha256 "44e91a03a98111bb97c82a747f1d5cceae89531e3b277cd333f18dd6fa37b3b0"
    end

    on_intel do
      url "https://github.com/pigeonposse/sizium/releases/download/2.1.0/sizium-macos-x64.zip"
      sha256 "8eb60a9b9d0e5a83db4a2630114848b22f1399ac8bb7a9730949a15a8385bede"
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
