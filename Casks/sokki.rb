cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.144"
  sha256 arm:   "dc78688e182bbc33bf1b88911996b6e3d48da079449cf0f87e2db3fd44f28ea8",
         intel: "249434e71aa4e3eecbbca2832007a62b616f970b453fff8b231ee0e28ceeca4d"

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
