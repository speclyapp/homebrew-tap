cask "specly" do
  version "0.4.0"
  sha256 "1f5ec9ec2f055c7b4f591544e3b22de211a009a929560dfbc38154f1d4ad817c"

  url "https://github.com/speclyapp/specly/releases/download/v#{version}/Specly-#{version}-arm64.dmg"
  name "Specly"
  desc "Native macOS API client with live OpenAPI validation, Capture Proxy, and MCP"
  homepage "https://specly.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Specly.app"

  zap trash: [
    "~/Library/Application Support/dev.specly.app",
    "~/Library/Caches/dev.specly.app",
    "~/Library/Preferences/dev.specly.app.plist",
    "~/Library/Saved Application State/dev.specly.app.savedState",
  ]

  caveats <<~EOS
    Specly v0.x preview releases are currently ad-hoc signed (not yet Apple notarized).
    If macOS Gatekeeper blocks the first launch, clear the quarantine attribute once:

      xattr -cr /Applications/Specly.app
  EOS
end
