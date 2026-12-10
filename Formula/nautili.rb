# typed: false
# frozen_string_literal: true

# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
class Nautili < Formula
  desc "Terminal client for Nautili (nt)"
  homepage "https://www.nautili.ai/"
  version "0.0.10"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.10/nt-darwin-arm64.zip"
      sha256 "889a35fe4a9bcc38993a134f21b75402f63cb9c2460419021449799fe08538da"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.10/nt-darwin-x64-baseline.zip"
      sha256 "bcff02bf98b8f95b1eac3dd016da43976f272ddc5a3952e0ce1baf20a58550a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.10/nt-linux-arm64.tar.gz"
      sha256 "567b085df08b8e091de9a73c78f7da62b1d8c014beb66eb40a67a1dacc050a2d"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.10/nt-linux-x64-baseline.tar.gz"
      sha256 "c27d5480a85d81e1897efd4c295e6aad5eb0521e6c149cb317f77655672479e9"
    end
  end

  def install
    bin.install "nt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nt --version")
  end
end
