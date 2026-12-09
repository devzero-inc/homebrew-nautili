# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
cask "nautili-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.0.8"
  sha256 arm:   "87fdb653934f533ff377d3a6f2dcee3022c471f532f2a31c733b3d15f2606104",
         intel: "c9023b4fc46861925fc6756567b11cf605f0a678513f36e8cf41f6d80b84f071"

  url "https://releases.nautili.ai/stable/desktop/#{version}/nautili-desktop-mac-#{arch}.dmg"
  name "Nautili"
  desc "Desktop app for Nautili"
  homepage "https://www.nautili.ai/"

  auto_updates true
  depends_on :macos

  app "Nautili.app"
end
