# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
cask "nautili-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.0.13"
  sha256 arm:   "0b2c19c9ddfba0d12dc07c735c4d7e20eb879f674803f3998af19280b1be54d4",
         intel: "3d0744c4a537e7b7e37d4c22131e2087b336254a1b5e17163495b5dda5c46585"

  url "https://releases.nautili.ai/stable/desktop/#{version}/nautili-desktop-mac-#{arch}.dmg"
  name "Nautili"
  desc "Desktop app for Nautili"
  homepage "https://www.nautili.ai/"

  auto_updates true
  depends_on :macos

  app "Nautili.app"
end
