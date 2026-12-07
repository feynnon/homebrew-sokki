cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.128"
  sha256 arm:   "44cae3cd84290c4c0be4b61c8bae8ad66d10747c9e1277ee8c55558295ee55f5",
         intel: "437210abb9c98ccd8fcf60d2d7b169fc83bad37ec3dfe6274afabdf4354b0fec"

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
