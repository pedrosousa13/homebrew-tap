cask "scrunch" do
  version "0.1.2"
  sha256 "bd3247a041d4e3ec89670e5fd2502b3923f518839775dec8e482a4eb61a1aeea"

  url "https://github.com/pedrosousa13/scrunch/releases/download/v#{version}/Scrunch-#{version}.dmg"
  name "Scrunch"
  desc "Image optimizer"
  homepage "https://github.com/pedrosousa13/scrunch"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  # Sparkle updates the app in place (#4), so brew upgrade leaves it alone.
  auto_updates true

  app "Scrunch.app"

  uninstall quit: "me.pedrosousa.scrunch"

  zap trash: [
    "~/Library/Application Scripts/me.pedrosousa.scrunch",
    "~/Library/Application Scripts/me.pedrosousa.scrunch.decoder",
    "~/Library/Containers/me.pedrosousa.scrunch",
    "~/Library/Containers/me.pedrosousa.scrunch.decoder",
  ]
end
