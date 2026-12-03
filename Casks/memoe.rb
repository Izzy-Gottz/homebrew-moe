cask "memoe" do
  version "0.3.26"
  sha256 "8b6e54dd7b06e792423ce00971bf73bec28484f499c4c0e42a1798d574cede19"

  url "https://github.com/Izzy-Gottz/moe-releases/releases/download/v#{version}/Memoe-#{version}.dmg",
      verified: "github.com/Izzy-Gottz/moe-releases/"
  name "Memoe"
  desc "Voice agent that lives in the notch and answers out loud from any app"
  homepage "https://memoe.app/"

  livecheck do
    url "https://memoe.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Memoe.app"

  zap trash: [
    "~/.moe",
    "~/Library/Application Support/Moe",
    "~/Library/Preferences/com.memoe.app.plist",
  ]
end
