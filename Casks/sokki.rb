cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.154"
  sha256 arm:   "fe5531037cf6e0989126dcd15bedaa672050b239dc22f57fcae5395a19327457",
         intel: "99fd41f010a8493414f27e571610b26c877501d345af4b157b635ed8d69d58f6"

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
