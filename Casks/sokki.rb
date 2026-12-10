cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.149"
  sha256 arm:   "920f0e60c3e279dc661a34d9c2740f885bbda068e403169164978c32916f29f5",
         intel: "44d9962a920e77fda1ad49912f0ebb3b4a48936b9452fbbd6a4ed11dbbaea192"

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
