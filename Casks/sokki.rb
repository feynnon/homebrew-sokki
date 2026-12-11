cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.150"
  sha256 arm:   "22e37cac68dd9a7a7878d697b6db7d2007b1739356419276d067ea9daaecaff5",
         intel: "e97991d132a80649a07d79cd67153e57b0c3fcde67a8b052ee20824bfc2bcd09"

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
