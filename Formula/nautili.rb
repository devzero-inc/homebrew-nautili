# typed: false
# frozen_string_literal: true

# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
class Nautili < Formula
  desc "Terminal client for Nautili (nt)"
  homepage "https://www.nautili.ai/"
  version "0.0.14"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.14/nt-darwin-arm64.zip"
      sha256 "20403fb9fa78a60cc5caa141a77254996a15d18b1e1cebaddcb4347a920ae5a7"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.14/nt-darwin-x64-baseline.zip"
      sha256 "d93b0820fa6cca9a505efac25fb94ae843cc2ce0df8f16509e9f5361786f4a3a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.14/nt-linux-arm64.tar.gz"
      sha256 "3f1ca66ba0b235a65a24093091185518ca8a083893850cfdbca482f6accde90e"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.14/nt-linux-x64-baseline.tar.gz"
      sha256 "2a3a27908bba061a4215fc58fdaa7e322d0d885fef88592ee880d79a5ce7511d"
    end
  end

  def install
    bin.install "nt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nt --version")
  end
end
