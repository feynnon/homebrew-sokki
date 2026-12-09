cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.141"
  sha256 arm:   "2b7b084871ddad2e1e4b7543370afdd8310ba07ef3ce13c1818a74911400bb5b",
         intel: "8aca6a81d5472f6770165b7ff21488209a9ec0bff774e332fa5d6f9087986ff8"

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
