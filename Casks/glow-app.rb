cask "glow-app" do
  version "0.1.0"
  sha256 "37e1c09becef763b7d44db3847d14b65f0c35337f62963047fb90fc58fac90ec"

  url "https://github.com/millerroberts180/glow/releases/download/v#{version}/Glow-#{version}.dmg",
      verified: "github.com/millerroberts180/glow/"
  name "Glow"
  desc "Brightness, volume and each monitor's own settings, from the menu bar"
  homepage "https://lineapps.vercel.app/glow/"

  livecheck do
    url :homepage
    regex(/Glow[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Glow.app"

  uninstall quit: "com.millerroberts.Glow"

  zap trash: "~/Library/Preferences/com.millerroberts.Glow.plist"

  caveats <<~EOS
    Glow isn't notarized yet, so macOS stops it the first time it opens.
    On macOS 15 and later, choose Done, then Open Anyway beside Glow in
    System Settings > Privacy & Security. On macOS 14, Control-click Glow
    in Applications and choose Open.
  EOS
end
