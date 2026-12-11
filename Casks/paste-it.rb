cask "paste-it" do
  arch arm: "arm64", intel: "universal"

  version "0.2.12"
  sha256 arm:   "58f4ae76b4e026a17d758855f2a67ff2accc48417b309885aa2976d23747349b",
         intel: "fcd32f2f5c0fbcf2faf3577318bd1d4eb2f393e289a81f8d1e6840bad5fae6d4"

  url "https://github.com/yipeng-git/paste-it/releases/download/mac-v#{version}/PasteIt-#{version}-#{arch}.dmg"
  name "Paste It!"
  name "Paste It"
  desc "Local-first clipboard manager with visual cards, screenshot OCR, and MCP server"
  homepage "https://paste-it.app/"

  livecheck do
    url "https://paste-it.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Paste It.app"

  uninstall quit: "app.paste-it.mac"

  zap trash: [
    "~/Library/Application Support/PasteIt",
    "~/Library/Caches/app.paste-it.mac",
    "~/Library/HTTPStorages/app.paste-it.mac",
    "~/Library/Preferences/app.paste-it.mac.plist",
  ]
end
