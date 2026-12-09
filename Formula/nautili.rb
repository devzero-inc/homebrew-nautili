# typed: false
# frozen_string_literal: true

# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
class Nautili < Formula
  desc "Terminal client for Nautili (nt)"
  homepage "https://www.nautili.ai/"
  version "0.0.8"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.8/nt-darwin-arm64.zip"
      sha256 "4b0a32ce1d586ef6df12ed38e29eed5b2dfd3d4a359afe4c1c204913c0bc5489"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.8/nt-darwin-x64-baseline.zip"
      sha256 "8d1f89c8b1bf16b99def53a0d27d5c867ce5df612e9787c7c315e589ede97c15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.8/nt-linux-arm64.tar.gz"
      sha256 "099a34bfc628dea553f7c833988e3ace28da90057e7c4c844a4f6196b5e975fe"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.8/nt-linux-x64-baseline.tar.gz"
      sha256 "88e3c8f7181c550b4f92cc84b849af618b30c2f52a123bfcc81c60db5a055609"
    end
  end

  def install
    bin.install "nt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nt --version")
  end
end
