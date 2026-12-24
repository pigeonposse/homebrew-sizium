class Sizium < Formula
  desc "Get the actual size of any local or remote package"
  homepage "https://github.com/pigeonposse/sizium"
  license "MIT"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/pigeonposse/sizium/releases/download/2.1.1/sizium-macos-arm64.zip"
      sha256 "07bee67925681d8496393b167ab61eb4fbf5438d55c1c7a4685c666c31e9e81f"
    end

    on_intel do
      url "https://github.com/pigeonposse/sizium/releases/download/2.1.1/sizium-macos-x64.zip"
      sha256 "8806076435239377a6983ab6c824d79594716863e000e44e5b7b7d2fb0089982"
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
