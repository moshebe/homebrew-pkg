cask "transcribeer" do
  version "0.5.0"
  sha256 "7661bdbc50b3292a606e7a31d85640019a3b48ee0e8e09c95bc6adefc1f69ece"

  url "https://github.com/moshebe/transcribeer/releases/download/v#{version}/Transcribeer-#{version}.dmg"
  name "Transcribeer"
  desc "Local-first meeting transcription and summarization for macOS"
  homepage "https://github.com/moshebe/transcribeer"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Transcribeer.app"

  zap trash: [
    "~/.transcribeer",
    "~/Library/Preferences/com.transcribeer.menubar.plist",
    "~/Library/LaunchAgents/com.transcribeer.dev.plist",
  ]
end
