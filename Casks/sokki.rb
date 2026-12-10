cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.147"
  sha256 arm:   "6c67c76ac508baa7d2baa691962281e8403bccd8074f8963421ace82f65b212b",
         intel: "3600786eb58b3b7ad2cdc69b3f99509b2723162ea35dd23674312b8d5a355fa8"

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
