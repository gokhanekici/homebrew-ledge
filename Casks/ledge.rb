cask "ledge" do
  version "1.0.4"
  sha256 "bfb73d3a562322199ce3e039c112ebc2efd9585b8d3f14cee19fff6cd22ef015"

  url "https://github.com/gokhanekici/ledge/releases/download/v#{version}/Ledge-#{version}.dmg",
      verified: "github.com/gokhanekici/ledge/"
  name "Ledge"
  desc "Volume and brightness from the trackpad's edges"
  homepage "https://ledge.gokhanekici.dev/"

  # The app reads the same feed the site publishes, so there is one place to say
  # which version exists. Without this, brew would have to guess from the release
  # page, and it cannot: the asset name carries the version, not the tag alone.
  livecheck do
    url "https://ledge.gokhanekici.dev/update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :ventura"

  app "Ledge.app"

  zap trash: [
    "~/Library/Preferences/dev.gokhanekici.ledge.plist",
    "~/Library/Caches/dev.gokhanekici.ledge",
    "~/Library/Saved Application State/dev.gokhanekici.ledge.savedState",
  ]

  caveats <<~EOS
    Ledge lives in the menu bar and has no Dock icon. On first launch macOS asks
    for Accessibility: without it the media and brightness keys are dropped, so
    no indicator appears. Grant it in System Settings › Privacy & Security ›
    Accessibility, then quit and reopen Ledge.

    The app is signed with a Developer ID and notarized, so the grant survives
    updates made through `brew upgrade`. Homebrew never quarantines what it
    installs, so no Gatekeeper prompt is expected.
  EOS
end
