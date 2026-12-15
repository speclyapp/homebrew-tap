cask "specly" do
  version "0.4.0"
  sha256 "1f5ec9ec2f055c7b4f591544e3b22de211a009a929560dfbc38154f1d4ad817c"

  url "https://github.com/speclyapp/specly/releases/download/v#{version}/Specly-#{version}-arm64.dmg",
      verified: "github.com/speclyapp/specly/"
  name "Specly"
  desc "Native macOS API client with live OpenAPI validation, Capture Proxy, and MCP"
  homepage "https://specly.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Specly.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Specly.app"]
  end

  zap trash: [
    "~/Library/Application Support/dev.specly.app",
    "~/Library/Caches/dev.specly.app",
    "~/Library/Preferences/dev.specly.app.plist",
    "~/Library/Saved Application State/dev.specly.app.savedState",
  ]
end
