cask "tagcraft" do
  version "1.0.2"
  sha256 "e50e0e298045d7c7bd3808b4fcecdaaa262c47a2a6d48a6bb01cac4019aba416"

  url "https://github.com/amboorg/TagCraft/releases/download/v#{version}/TagCraft-#{version}-macOS.zip"
  name "TagCraft"
  desc "Fast native batch audio tagger and HD cover art fetcher"
  homepage "https://amboorg.github.io/TagCraft/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "TagCraft.app"

  zap trash: [
    "~/Library/Caches/com.amboorg.TagCraft",
    "~/Library/HTTPStorages/com.amboorg.TagCraft",
    "~/Library/Preferences/com.amboorg.TagCraft.plist",
    "~/Library/Saved Application State/com.amboorg.TagCraft.savedState",
  ]

  caveats <<~EOS
    TagCraft is currently ad-hoc signed (not yet Apple Notarized).
    Before first launch, clear the macOS quarantine attribute:
      xattr -dr com.apple.quarantine /Applications/TagCraft.app
  EOS
end
