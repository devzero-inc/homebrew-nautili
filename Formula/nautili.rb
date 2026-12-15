# typed: false
# frozen_string_literal: true

# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
class Nautili < Formula
  desc "Terminal client for Nautili (nt)"
  homepage "https://www.nautili.ai/"
  version "0.0.11"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.11/nt-darwin-arm64.zip"
      sha256 "98900da382bad872c3b06feda7b5ae29e4fdcb01f3e3154a3adf777ed6f0ad6b"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.11/nt-darwin-x64-baseline.zip"
      sha256 "2f090b502dc900fd9cc861f9ec4f133b02dc19cd48fbdae75a067d64e86289c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.11/nt-linux-arm64.tar.gz"
      sha256 "59ccbbf7006f7a84259b816722165f6404933829b6ffc57dd1b5195dc3862cd3"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.11/nt-linux-x64-baseline.tar.gz"
      sha256 "75db79a3686c6444f592667b20122849173ba06e6fb3cdcd2c8d75754aca7101"
    end
  end

  def install
    bin.install "nt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nt --version")
  end
end
