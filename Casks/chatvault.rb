cask "chatvault" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "76520c081dbfb305f71c36a56e1241f3f9c8fecce052c0e46d188708c67a9956",
         intel: "c6c5dedf14b36b0e65fd8f8971f8f02a6aa08b2d1fda7884001a9b65c555c89c"

  url "https://github.com/zlfyuan/en_chat_vault_release_repo/releases/download/v#{version}/ChatVault_#{version}_#{arch}.dmg",
      verified: "github.com/zlfyuan/en_chat_vault_release_repo/"
  name "ChatVault"
  desc "Local-first archive and MCP memory server across 26 AI coding and chat tools"
  homepage "https://chatvault.luochajie.com/en/"

  livecheck do
    url "https://github.com/zlfyuan/en_chat_vault_release_repo/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "ChatVault.app"
  binary "#{appdir}/ChatVault.app/Contents/MacOS/chatvault-mcp"

  zap trash: [
    "~/Library/Application Support/chatvault",
    "~/Library/Application Support/dev.chatvault.app",
    "~/Library/Caches/dev.chatvault.app",
    "~/Library/Preferences/dev.chatvault.app.plist",
    "~/Library/Saved Application State/dev.chatvault.app.savedState",
    "~/Library/WebKit/dev.chatvault.app",
  ]
end
