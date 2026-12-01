cask "pulse" do
  version "0.2.0"
  sha256 "02f7953945b1a49a0e7313dd96bae7a000890fb16460b618b14e8dab254e1485"

  url "https://github.com/millerroberts180/pulse/releases/download/v#{version}/Pulse-#{version}.zip",
      verified: "github.com/millerroberts180/pulse/"
  name "Pulse"
  desc "Trackpad taps for links, buttons and headings, and typing sounds"
  homepage "https://lineapps.vercel.app/pulse/"

  livecheck do
    url :homepage
    regex(/Pulse[._-]v?(\d+(?:\.\d+)+)\.zip/i)
  end

  depends_on macos: :sonoma

  app "Pulse.app"

  uninstall quit: "com.millerroberts.Pulse"

  zap trash: "~/Library/Preferences/com.millerroberts.Pulse.plist"

  caveats <<~EOS
    Pulse isn't notarized yet, so macOS stops it the first time it opens.
    On macOS 15 and later, choose Done, then Open Anyway beside Pulse in
    System Settings > Privacy & Security. On macOS 14, Control-click Pulse
    in Applications and choose Open.

    Pulse then asks for Accessibility access, to tell a link from a button.
  EOS
end
