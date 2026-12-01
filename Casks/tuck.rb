cask "tuck" do
  version "1.0.0"
  sha256 "249850de5a082e46cdc372da5eae7cb1329ca42208e4e3a75aad54a09e3d6fb8"

  url "https://lineapps.vercel.app/downloads/Tuck-#{version}.dmg"
  name "Tuck"
  desc "Keeps windows, files, links and notes in the notch"
  homepage "https://lineapps.vercel.app/tuck/"

  livecheck do
    url :homepage
    regex(/Tuck[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Tuck.app"

  uninstall quit: [
    "com.millerroberts.Tuck",
    "app.tuck.prototype",
  ]

  zap trash: [
    "~/Library/Application Support/Tuck",
    "~/Library/Caches/app.tuck.prototype",
    "~/Library/Caches/com.millerroberts.Tuck",
    "~/Library/HTTPStorages/app.tuck.prototype",
    "~/Library/HTTPStorages/com.millerroberts.Tuck",
    "~/Library/Preferences/app.tuck.prototype.plist",
    "~/Library/Preferences/com.millerroberts.Tuck.plist",
  ]

  caveats <<~EOS
    Tuck isn't notarized yet, so macOS stops it the first time it opens.
    On macOS 15 and later, choose Done, then Open Anyway beside Tuck in
    System Settings > Privacy & Security. On macOS 14, Control-click Tuck
    in Applications and choose Open.

    Setup then asks for Accessibility access, to tuck windows.
  EOS
end
