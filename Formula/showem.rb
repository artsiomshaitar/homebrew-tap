class Showem < Formula
  desc "Screen studio for your agent"
  homepage "https://github.com/artsiomshaitar/showem"
  version "0.2.2"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/artsiomshaitar/showem/releases/download/v0.2.2/showem-darwin-arm64.tar.gz"
    sha256 "3fd3cd6d4e7d5e6c231ebc2adc7ea7aff7580d25ab98842ad172ccce26f46dad"
  end
  on_intel do
    url "https://github.com/artsiomshaitar/showem/releases/download/v0.2.2/showem-darwin-x64.tar.gz"
    sha256 "5785603ee1712a86a9643751f5446aac6f7e1f31f6519e29e1205f6deeafee06"
  end

  def install
    bin.install "showem"
    generate_completions_from_executable(bin/"showem", "completion", shells: [:bash, :zsh])
  end

  def caveats
    "showem downloads Chromium and ffmpeg into ~/.showem the first time it needs them. Run `showem setup` to do it now."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/showem --version")
  end
end
