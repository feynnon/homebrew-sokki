cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.139"
  sha256 arm:   "e8353b27735d5107b2b0322ee0c4c5dd7661fb540a9307b28874efa484c39c5c",
         intel: "3ab779c9c3712444084e69fac5d0fec68ffaa4ee9d77103063db7ed50360d608"

  url "https://github.com/feynnon/sokki/releases/download/v#{version}/Sokki-#{version}-#{arch}.zip"
  name "Sokki"
  desc "Local dictation and meeting notes"
  homepage "https://sokki.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Sokki.app"

  zap trash: [
    "~/Library/Application Support/org.sokki.app",
    "~/Library/Caches/org.sokki.app",
    "~/Library/Logs/org.sokki.app",
    "~/Library/Preferences/org.sokki.app.plist",
    "~/Library/Saved Application State/org.sokki.app.savedState",
    "~/Library/WebKit/org.sokki.app",
  ]
end
