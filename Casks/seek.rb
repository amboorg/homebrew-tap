cask "seek" do
  version "1.1.11"
  sha256 "1ca1ecf561aa201ffe2a93f6086991ef60d36f1b8284a3a86503f87b0f7a0879"

  url "https://github.com/amboorg/seek-macos/releases/download/v#{version}/Seek-#{version}-universal.zip"
  name "Seek"
  desc "Native Soulseek client in Swift with built-in vDSP spectrogram"
  homepage "https://github.com/amboorg/seek-macos"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Seek.app"

  zap trash: [
    "~/Library/Application Support/Seek",
    "~/Library/Caches/com.amboorg.seek.macos",
    "~/Library/HTTPStorages/com.amboorg.seek.macos",
    "~/Library/Logs/Seek",
    "~/Library/Preferences/com.amboorg.seek.macos.plist",
    "~/Library/Saved Application State/com.amboorg.seek.macos.savedState",
  ]

  caveats <<~EOS
    Seek is currently ad-hoc signed (not yet Apple Notarized).
    Before first launch, clear the macOS quarantine attribute:
      xattr -dr com.apple.quarantine /Applications/Seek.app
    (On Homebrew < 5.0 you can also install with --no-quarantine.)
  EOS
end
