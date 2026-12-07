cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.129"
  sha256 arm:   "396ffb77c42f9e49fc3fe3da710535da5899b60b7fbb46a21104426bffce6c7c",
         intel: "bd20ab68cb8cfdfe69ae8abc7105bfc2e26ad404ddeb840d42b48fc70b1daf49"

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
