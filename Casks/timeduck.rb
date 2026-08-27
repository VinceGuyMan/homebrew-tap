cask "timeduck" do
  version "1.0.0"
  sha256 "0c4ae1d43ff6fc3702da12409c6b04b14a7227e2889d871444ad167bb319ed05"

  url "https://github.com/VinceGuyMan/TimeDuck/releases/download/v#{version}/TimeDuck-#{version}-arm64.zip"
  name "TimeDuck"
  desc "Living pixel duck desktop companion and precision timing instrument"
  homepage "https://github.com/VinceGuyMan/TimeDuck"

  depends_on macos: :monterey
  depends_on arch: :arm64

  app "TimeDuck.app"

  zap trash: [
    "~/Library/Application Support/TimeDuck",
    "~/Library/Preferences/com.oxalpha.timeduck.plist",
    "~/Library/Saved Application State/com.oxalpha.timeduck.savedState",
  ]

  caveats <<~EOS
    TimeDuck is not signed with an Apple Developer certificate.
    If macOS blocks it on first launch, allow it via:
      xattr -d com.apple.quarantine /Applications/TimeDuck.app
    or go to System Settings → Privacy & Security and click "Open Anyway".
  EOS
end
