# typed: false
# frozen_string_literal: true

# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
class Nautili < Formula
  desc "Terminal client for Nautili (nt)"
  homepage "https://www.nautili.ai/"
  version "0.0.13"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.13/nt-darwin-arm64.zip"
      sha256 "32fc512d8e09aa49b4137e046bdbd792977c409e76fcbca874e95477fd807736"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.13/nt-darwin-x64-baseline.zip"
      sha256 "32d0d049acfd5cc4e59a1af1f61ca7e910f37c5827e5533cfcd406684ed85b6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.13/nt-linux-arm64.tar.gz"
      sha256 "87da35d19ecacab4245d561a7e4304c9f41f9b154b5ce8b9c133320ec5aa6053"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.13/nt-linux-x64-baseline.tar.gz"
      sha256 "4d2bab7da1989bf3b85f48af88403c3773b982e17f3ddca9f2481a17eef2f015"
    end
  end

  def install
    bin.install "nt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nt --version")
  end
end
