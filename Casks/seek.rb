cask "seek" do
  version "1.2.0"
  sha256 "b98cb236cd32509a503e6d5c2010b871713708cfb3bfed15964c7b3ede14c3b0"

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
