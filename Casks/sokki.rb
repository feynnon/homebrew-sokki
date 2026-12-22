cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.172"
  sha256 arm:   "b5297165046874016777df0acf856c0f1595c0998ffa76cb47b8c06b8c1f26eb",
         intel: "331afb8846143db571faabce33fde9e8a74cb16f0508f1e5acf71ee600cefe8d"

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
