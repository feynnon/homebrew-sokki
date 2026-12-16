cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.161"
  sha256 arm:   "1b9c283e087de1c3decf26838fc9e8983acb289d9c2165b4a3c1942d0cd16377",
         intel: "f1b02fc40cbe8778a7c8607155b6dab647881ad1d8680bd4d73c1fa30a2ac3df"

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
