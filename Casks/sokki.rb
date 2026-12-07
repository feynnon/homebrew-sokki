cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.127"
  sha256 arm:   "fd826c734d294aacc7c18e227119779eb0f9aef0bd59489fd84cfd76cb9cc1b1",
         intel: "83208c27183efe67b62b0acb33cbc68bd872198c7e6ac9b9782f424f13d3eaf4"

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
