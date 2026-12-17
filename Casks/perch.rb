cask "perch" do
  version "0.2.0"
  sha256 "e4ea560c3957b90d382c5065bdff3672c6c71af9769e20480a0cec37d6a3fc73"

  url "https://github.com/KhubaibKhan4/Perch/releases/download/v#{version}/Perch-#{version}.dmg"
  name "Perch"
  desc "Dynamic Island for the notch: approve AI coding agents, music, clipboard"
  homepage "https://khubaibkhan4.github.io/Perch/"

  livecheck do
    url "https://github.com/KhubaibKhan4/Perch/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Perch.app"
  binary "#{appdir}/Perch.app/Contents/MacOS/Perch", target: "perch"

  uninstall quit: "app.perch.notch"

  zap trash: [
    "~/Library/Application Support/Perch",
    "~/Library/Caches/app.perch.notch",
    "~/Library/HTTPStorages/app.perch.notch",
    "~/Library/Preferences/app.perch.notch.plist",
  ]

  caveats <<~EOS
    Perch isn't notarized by Apple yet. The first time you open it, macOS may say
    it can't check Perch for malware. Open System Settings → Privacy & Security
    and click "Open Anyway". You only need to do this once.

    The `perch` command is installed too, for scripts: perch status "Deploying" --progress 40%
  EOS
end
