cask "sprucio" do
  version "0.1.0"
  sha256 "e5631c70dbed2906131443181d2c08575d342b0066e61aa1c78edffb3d00643d"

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
