cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.167"
  sha256 arm:   "98583f13f63f48b4ab606fad97378bf7d76c0be8a0d61e897bf93b2b5b11d53d",
         intel: "adca37662e58e7a147cacc56e7c13c7335833a24ae9b5a0ce7b78c1d14bb2998"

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
