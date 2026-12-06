cask "scrunch" do
  version "0.2.0"
  sha256 "d232d53fa0bc70ad2bab968574a7f6fa4b870c588d59be0cddf47ae9ca8c0fb7"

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
