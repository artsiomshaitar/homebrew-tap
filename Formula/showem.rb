class Showem < Formula
  desc "Screen studio for your agent"
  homepage "https://github.com/artsiomshaitar/showem"
  version "0.2.5"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/artsiomshaitar/showem/releases/download/v0.2.5/showem-darwin-arm64.tar.gz"
    sha256 "2202b94a6f38c7ce4044ca720baefbb5dd44a9c61b8fe22fd91702bc864090ac"
  end
  on_intel do
    url "https://github.com/artsiomshaitar/showem/releases/download/v0.2.5/showem-darwin-x64.tar.gz"
    sha256 "9545ee4f16db7a90896b85e3cf2995add9f188651eef238acd0c249a21611fce"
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
