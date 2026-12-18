# Written by each release (packages/script/src/homebrew-tap.ts); edits here are overwritten.
cask "nautili-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.0.14"
  sha256 arm:   "41cc83eb025ef479441c826068764cd0e65eb1d451bf73ab837b18f14a358a29",
         intel: "cd1968a2b9dc79bc8c42ef0618b96fd3b1e67469e0378c099350572b068c1649"

  url "https://releases.nautili.ai/stable/desktop/#{version}/nautili-desktop-mac-#{arch}.dmg"
  name "Nautili"
  desc "Desktop app for Nautili"
  homepage "https://www.nautili.ai/"

  auto_updates true
  depends_on :macos

  app "Nautili.app"
end
