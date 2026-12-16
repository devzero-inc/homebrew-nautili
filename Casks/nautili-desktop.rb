# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
cask "nautili-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.0.12"
  sha256 arm:   "fd465184dac13ee3fdd40a0273473a905ac071e9674785bbf224fa1371946e95",
         intel: "cc385367883df0a878c70b3eaca42d38363c1b8c8922ae3139c294a07791bf98"

  url "https://releases.nautili.ai/stable/desktop/#{version}/nautili-desktop-mac-#{arch}.dmg"
  name "Nautili"
  desc "Desktop app for Nautili"
  homepage "https://www.nautili.ai/"

  auto_updates true
  depends_on :macos

  app "Nautili.app"
end
