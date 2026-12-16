# typed: false
# frozen_string_literal: true

# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
class Nautili < Formula
  desc "Terminal client for Nautili (nt)"
  homepage "https://www.nautili.ai/"
  version "0.0.12"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.12/nt-darwin-arm64.zip"
      sha256 "2d9219eda22720eaf7daffe73c74ae2d59090b8784fb87afc4e90033f299e770"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.12/nt-darwin-x64-baseline.zip"
      sha256 "56a45d3c230e2ea2f2bd024a18cfb23e2d2a218873efa82b042f1ffc8de67f46"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.nautili.ai/stable/cli/0.0.12/nt-linux-arm64.tar.gz"
      sha256 "f057da6fdac23750a9a0692aec038ebbdc70534e8ca30e22fc84e8801bb59ad3"
    else
      url "https://releases.nautili.ai/stable/cli/0.0.12/nt-linux-x64-baseline.tar.gz"
      sha256 "4c264444384a7d8d1617a123ba2f7b0753a7f7b2bf270288d714cf72431dad60"
    end
  end

  def install
    bin.install "nt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nt --version")
  end
end
