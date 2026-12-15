# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
cask "nautili-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.0.11"
  sha256 arm:   "35fbdd5edd5b775a1e1d74d60e26474262fd8a35127481a356e878ffff5cdf39",
         intel: "59d386b4038734c07928382d44106cd802572c6faf37adc9e4e5e44db5d278c8"

  url "https://releases.nautili.ai/stable/desktop/#{version}/nautili-desktop-mac-#{arch}.dmg"
  name "Nautili"
  desc "Desktop app for Nautili"
  homepage "https://www.nautili.ai/"

  auto_updates true
  depends_on :macos

  app "Nautili.app"
end
