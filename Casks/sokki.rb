cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.153"
  sha256 arm:   "079a52945d7edb395fdcd122fc8b5c913c00dacbc1c1efd38ab4845e3165876b",
         intel: "2379a2169623dce1e52b86facecc7e500db35db44acbb273c7df03ec0d9b3598"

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
