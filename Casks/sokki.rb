cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.171"
  sha256 arm:   "4546947e5bce27fda3fcd56ca4554e688f0f57250dd2c91f6c28480532aca268",
         intel: "39e7e5aef98278584192bbed578da66242d19f28c3c8606e5e0ec26d9852bdb9"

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
