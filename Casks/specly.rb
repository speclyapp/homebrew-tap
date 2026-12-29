cask "specly" do
  version "0.6.2"
  sha256 "e5846dc670f6aaa29d0bee51c6421818de2bba35c189bef5d7686d22457b73bd"

  url "https://github.com/speclyapp/specly/releases/download/v#{version}/Specly-#{version}-arm64.dmg"
  name "Specly"
  desc "Native API client with live OpenAPI validation, Capture Proxy, and MCP"
  homepage "https://specly.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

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
