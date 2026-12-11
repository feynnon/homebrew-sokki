cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.152"
  sha256 arm:   "e225418724ea110b145c7d4c63ae7d23e818d1add1b7b0801b3b6402349ad0c0",
         intel: "3a40db9b59534efde2f030ec79964bb1c86eb225150b56e7dde5a15e9d2ef692"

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
