cask "sprucio" do
  version "1.0.13"
  sha256 "4151e7db39818acc8c7bb2296c83c23ebe1208f753f202db8248fcf6c8470bb0"

  url "https://github.com/gyan-sharma/sprucio/releases/download/v#{version}/Sprucio-#{version}.dmg"
  name "Sprucio"
  desc "Shows and controls what runs and takes space on a developer machine"
  homepage "https://gyan-sharma.github.io/sprucio/"

  depends_on macos: :ventura

  app "Sprucio.app"

  zap trash: [
    "~/Library/Application Support/Sprucio",
    "~/Library/Preferences/io.github.gyan-sharma.sprucio.plist",
  ]

  caveats <<~EOS
    Sprucio is not notarised by Apple. If macOS blocks the first launch, open
    System Settings, Privacy and Security, and choose Open Anyway, or run:
      xattr -dr com.apple.quarantine /Applications/Sprucio.app
  EOS
end
