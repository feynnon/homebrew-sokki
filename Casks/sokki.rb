cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.175"
  sha256 arm:   "a35f5667908c977d3c972025d780ab52239f59a0725a7cd751d9dc1dd08a4c31",
         intel: "274c230fce3bdb2ab4120cebd77e2180c444b82a41cec3f226bdb9a8409c4e67"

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
