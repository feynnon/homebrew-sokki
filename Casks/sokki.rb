cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.178"
  sha256 arm:   "d9996ae7fbf26d45d7ea7391b6c362530faffd8148f99a5e2eaab25156e94227",
         intel: "fe76ecc09922d0ef032ec2abbf4c71c32ef2432dc80a2439a8162cebdb84d47d"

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
