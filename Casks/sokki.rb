cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.160"
  sha256 arm:   "52ed08e776bd461bc4e67d78828e363d0926092d512e67fa686dfe656a58c087",
         intel: "a3c75e2c5d24b5b148fb98fa6464ad83cf68eb023e9f7cfde3abe85790f4ce5e"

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
