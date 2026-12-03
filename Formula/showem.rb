class Showem < Formula
  desc "Screen studio for your agent"
  homepage "https://github.com/artsiomshaitar/showem"
  version "0.2.4"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/artsiomshaitar/showem/releases/download/v0.2.4/showem-darwin-arm64.tar.gz"
    sha256 "cd2ffb244cf22c2a3e5f7a34e7f045b28dff34dd2919343d33c3c47d83f230cf"
  end
  on_intel do
    url "https://github.com/artsiomshaitar/showem/releases/download/v0.2.4/showem-darwin-x64.tar.gz"
    sha256 "76a8c45f9736118973a420884e4c8edae281bb96ba89ff4778ef662f138691d2"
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
