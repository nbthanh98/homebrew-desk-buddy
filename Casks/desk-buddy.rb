cask "desk-buddy" do
  version "0.1.1"
  sha256 "3215f5443103d71f218293756adbab469485691d4b389b132681ff2306019053"

  url "https://github.com/nbthanh98/desk-buddy-releases/releases/download/v#{version}/Desk.Buddy_#{version}_universal.dmg"
  name "Desk Buddy"
  desc "Small pet that lives on your desktop and types along with you"
  homepage "https://github.com/nbthanh98/desk-buddy-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Desk Buddy.app"

  uninstall launchctl: "Desk Buddy",
            quit:      "dev.deskbuddy.pet",
            delete:    "~/Library/LaunchAgents/Desk Buddy.plist"

  zap trash: [
    "~/Library/Caches/dev.deskbuddy.pet",
    "~/Library/Preferences/dev.deskbuddy.pet.plist",
    "~/Library/WebKit/dev.deskbuddy.pet",
  ]
end
