cask "desk-buddy" do
  version "0.1.0"
  sha256 "4d0682dd4bd543641c30c2125694a171fce885f354a557b331957f71860f1cd4"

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

  caveats <<~EOS
    Desk Buddy is not notarized by Apple yet. The first time you open it, macOS blocks it:
    open System Settings > Privacy & Security, click "Open Anyway" and enter your password.
    Then the setup window asks you to switch on Desk Buddy under Input Monitoring.
  EOS
end
