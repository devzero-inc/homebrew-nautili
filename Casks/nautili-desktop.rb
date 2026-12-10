# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
cask "nautili-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.0.10"
  sha256 arm:   "2a5901c8609eee6b0308b9681c24cb90a430a20b747b68c8eb30f5f9c076ddd4",
         intel: "19c508b6a308131b425064d44e17c99bf7d61ff3204931e6a4ace791501842b5"

  url "https://releases.nautili.ai/stable/desktop/#{version}/nautili-desktop-mac-#{arch}.dmg"
  name "Nautili"
  desc "Desktop app for Nautili"
  homepage "https://www.nautili.ai/"

  auto_updates true
  depends_on :macos

  app "Nautili.app"
end
