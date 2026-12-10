cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.145"
  sha256 arm:   "fecf74a0a1db3fe739347a557b98eb2d3f8416f070f6661ab15e91a8223eab44",
         intel: "cb82212fd3701bc4c10313af01b758a774587cfbbc1e99df5dfabea35f83589e"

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
