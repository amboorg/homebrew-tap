cask "seek" do
  version "1.1.11"
  sha256 "71d7721801b4ca9abb165b1c5dd0c6e7440f332db79ee02440d889d6e00ecc6e"

  url "https://github.com/amboorg/seek-macos/releases/download/v#{version}/Seek-#{version}-universal.zip"
  name "Seek"
  desc "Native Soulseek client in Swift with built-in vDSP spectrogram"
  homepage "https://github.com/amboorg/seek-macos"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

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
    To skip the Gatekeeper quarantine prompt on first launch, install with:
      brew install --cask --no-quarantine amboorg/tap/seek
    Or clear quarantine after installation:
      xattr -dr com.apple.quarantine /Applications/Seek.app
  EOS
end
