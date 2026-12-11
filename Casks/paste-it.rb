cask "paste-it" do
  arch arm: "arm64", intel: "universal"

  version "0.2.11"
  sha256 arm:   "9dfd54fb043683fb9e423a0e57dd214a34a232b73af0f5ac5fce8762aff669ab",
         intel: "0d0597b3aa1b4255183a00290dd6dac1add30d2c55ba0e63104aae06c370a120"

  url "https://github.com/yipeng-git/paste-it/releases/download/mac-v#{version}/PasteIt-#{version}-#{arch}.dmg",
      verified: "github.com/yipeng-git/paste-it/"
  name "Paste It!"
  name "Paste It"
  desc "Local-first clipboard manager with visual cards, screenshot OCR, and MCP server"
  homepage "https://paste-it.app/"

  livecheck do
    url "https://paste-it.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Paste It.app"

  uninstall quit: "app.paste-it.mac"

  zap trash: [
    "~/Library/Application Support/PasteIt",
    "~/Library/Caches/app.paste-it.mac",
    "~/Library/HTTPStorages/app.paste-it.mac",
    "~/Library/Preferences/app.paste-it.mac.plist",
  ]
end
