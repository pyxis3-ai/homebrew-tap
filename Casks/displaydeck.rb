cask "displaydeck" do
  version "2.9.1"
  sha256 "03a93b7d7010e8bc073c035c5d87a6b19ed48761d0e8ad9a54e63f97296fa2f6"

  url "https://github.com/pyxis3-ai/displaydeck/releases/download/v#{version}/DisplayDeck.app.zip"
  name "DisplayDeck"
  desc "Menu-bar app for total control of displays and windows"
  homepage "https://github.com/pyxis3-ai/displaydeck"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DisplayDeck.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DisplayDeck.app"]
  end

  uninstall quit:   "com.local.DisplayDeck",
            delete: ["/Library/DisplayDeck", "/etc/sudoers.d/displaydeck*"]

  zap trash: "~/Library/Preferences/com.local.DisplayDeck.plist"

  caveats <<~CAV
    DisplayDeck is self-signed (not notarized) and built on private APIs.
      - Display / HiDPI / brightness / warmth work out of the box.
      - Window transparency, blur, keep-on-top and the picture-in-picture
        pin need SIP disabled + the -arm64e_preview_abi boot-arg.
      - Picture-in-Picture also needs Accessibility permission.
    On first launch it asks once for an admin password to install its
    scripting addition into Dock.
  CAV
end
