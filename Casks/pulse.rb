cask "pulse" do
  version "0.2.0"
  sha256 "8b826aba5a2dae5e292e5c925c6809652088287def31fb1ed5b2c112cd106f80"

  url "https://lineapps.vercel.app/downloads/Pulse-#{version}.zip"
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
