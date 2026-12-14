cask "qtpass" do
  version "1.8.5"
  sha256 "0fa308d5354128c941a72e7ab0eecd03a6ad7a905edf825a9e5fc80221044186"

  url "https://github.com/IJHack/qtpass/releases/download/v#{version}/qtpass-#{version}.dmg"
  name "QtPass"
  desc "Multi-platform GUI for pass, the standard unix password manager"
  homepage "https://qtpass.org/"

  depends_on macos: :monterey

  app "QtPass.app"

  postflight do
    system_command '/usr/bin/xattr',
      args: ['-r', '-d', 'com.apple.quarantine', "#{appdir}/QtPass.app"]
  end

  zap trash: [
    "~/Library/Preferences/org.ijhack.QtPass.plist",
    "~/Library/Saved Application State/org.qtpass.savedState",
  ]
end
