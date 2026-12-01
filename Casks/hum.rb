cask "hum" do
  version "1.0.0"
  sha256 "f1ba90f9e4d945d409ce74d4dabf339488a704752587ed1b17fbef1fff0ac6ad"

  url "https://github.com/millerroberts180/hum/releases/download/v#{version}/Hum-#{version}.dmg",
      verified: "github.com/millerroberts180/hum/"
  name "Hum"
  desc "Art-first menu bar player for what Music or Spotify is playing"
  homepage "https://lineapps.vercel.app/hum/"

  livecheck do
    url :homepage
    regex(/Hum[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :sequoia

  app "Hum.app"

  uninstall quit: "com.millerroberts.hum"

  zap trash: [
    "~/Library/Application Scripts/com.millerroberts.hum.widgets",
    "~/Library/Application Support/com.millerroberts.hum",
    "~/Library/Application Support/Hum",
    "~/Library/Caches/com.millerroberts.hum",
    "~/Library/Containers/com.millerroberts.hum.widgets",
    "~/Library/HTTPStorages/com.millerroberts.hum",
    "~/Library/Preferences/com.millerroberts.hum.plist",
  ]

  caveats <<~EOS
    Hum isn't notarized yet, so macOS stops it the first time it opens.
    Choose Done, then open System Settings > Privacy & Security and choose
    Open Anyway beside Hum. After that it opens normally.

    The first time you use a control for Music or Spotify, macOS asks
    whether Hum may control that app.
  EOS
end
