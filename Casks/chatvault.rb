cask "chatvault" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "d91312f2e5d2d561d498d4e4d6cd743ab5b2b2bc4e3c03dbb75f3e31f023b8e6",
         intel: "db1e41ad5630b74e5ce4837cf3a24d206e3844e3f293cbcbc35640c0ef3c5ae5"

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
