cask "tuck" do
  version "1.0.0"
  sha256 "92fc87aff0877d87d8c5fb19fd9ef19dbba9d9b63125b42bb974dc26832916a1"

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

  uninstall quit: "app.tuck.prototype"

  zap trash: [
    "~/Library/Application Support/Tuck",
    "~/Library/Caches/app.tuck.prototype",
    "~/Library/HTTPStorages/app.tuck.prototype",
    "~/Library/Preferences/app.tuck.prototype.plist",
  ]

  caveats <<~EOS
    Tuck isn't notarized yet, so macOS stops it the first time it opens.
    On macOS 15 and later, choose Done, then Open Anyway beside Tuck in
    System Settings > Privacy & Security. On macOS 14, Control-click Tuck
    in Applications and choose Open.

    Setup then asks for Accessibility access, to tuck windows.
  EOS
end
