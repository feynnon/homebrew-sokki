cask "sokki" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.170"
  sha256 arm:   "588db78842eeb044bcc01beb0548fd895a67acb3384b200c3a7c2179a11f3f21",
         intel: "f09d483558a27258c39c5dcb40cea8b3a9061d6b9e810e161b44649e3e137b6d"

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
