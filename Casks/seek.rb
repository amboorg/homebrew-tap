cask "seek" do
  version "1.1.10"
  sha256 "54baedd51063f04ad597b6d8fe2aade51412c24afd032b1a1162abda33060632"

  url "https://github.com/amboorg/seek-macos/releases/download/v#{version}/Seek-#{version}-universal.zip"
  name "Seek"
  desc "Native macOS Soulseek client with lossless spectrum analysis, CDJ-safe AIFF export, and themes"
  homepage "https://github.com/amboorg/seek-macos"

  depends_on macos: :monterey

  app "Seek.app"

  caveats <<~EOS
    Seek is currently ad-hoc signed during Public Beta (no Apple Notarization yet).
    If macOS shows a Gatekeeper warning on first launch, run:
      xattr -cr /Applications/Seek.app
  EOS

  zap trash: [
    "~/Library/Application Support/Seek",
    "~/Library/Preferences/com.amboorg.seek.macos.plist",
    "~/Library/Logs/Seek",
  ]
end
