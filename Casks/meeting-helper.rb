# frozen_string_literal: true

cask "meeting-helper" do
  version "7.63.2"
  sha256 "4fb65a445e8214a732dd2f4f6d834b9f27a03f4dfbae78a79508a8f0bda38959"

  url "https://github.com/tech4vision/homebrew-meeting-helper/releases/download/v#{version}/Meeting-Helper-#{version}.dmg"
  name "Meeting Helper"
  desc "AI meeting copilot with a local knowledge base"
  homepage "https://github.com/tech4vision/homebrew-meeting-helper"

  # Track the latest GitHub release; the update-cask workflow bumps version +
  # sha256 automatically when a new self-contained DMG is published.
  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :ventura

  app "Meeting Helper.app"

  uninstall quit:   "local.meetinghelper.app",
            signal: ["TERM", "local.meetinghelper.app"],
            delete: "~/Applications/MeetingHelperCapture.app"

  # Leaves user config/recordings in place on uninstall; `brew uninstall --zap`
  # removes everything below.
  zap trash: [
    "~/.config/meeting-helper",
    "~/.meeting-helper-shell.log",
    "~/.meeting-helper.log",
    "~/Library/Application Support/local.meetinghelper.app",
    "~/Library/Caches/local.meetinghelper.app",
    "~/Library/WebKit/local.meetinghelper.app",
  ]

  caveats <<~EOS
    Meeting Helper records your microphone and captures system audio, so macOS
    will ask for Microphone and Screen & System Audio Recording permission on
    first use. Grant both in System Settings > Privacy & Security. Global
    hotkeys additionally need Accessibility.
  EOS
end
