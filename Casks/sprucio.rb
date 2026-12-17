cask "sprucio" do
  version "1.0.11"
  sha256 "63a5cd9f30eced242f7f68943bdf85d1c08f1397d7abab458a27dd08cc9e1c6b"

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
