cask "zalolite" do
  version "0.0.28"

  on_ventura :or_older do
    sha256 "c9b951d14ccb4f7aca90c9a0c2aecdf966088d10a42ef6734f6f3e1a3bd7ecc0"

    url "https://github.com/lebad280324/zalolite/releases/download/v#{version}/Zalolite-#{version}-macos13-universal.dmg"
  end
  on_sonoma :or_newer do
    sha256 "4be9e9ab37f14fe67c180a25d951299b2c0b2f1da489030278b9dbf3942e0f84"

    url "https://github.com/lebad280324/zalolite/releases/download/v#{version}/Zalolite-#{version}-macos-universal.dmg"
  end

  name "Zalolite"
  desc "Native Zalo client"
  homepage "https://github.com/lebad280324/zalolite"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Zalolite.app"

  zap trash: [
    "~/Library/Application Support/ctdozlite-native",
    "~/Library/Preferences/com.ctdoteam1110.ctdozlite.native.plist",
  ]

  caveats <<~EOS
    Zalolite được ký ad-hoc, chưa được Apple notarize. Nếu macOS chặn lần mở đầu, vào
    System Settings → Privacy & Security rồi bấm Open Anyway.
  EOS
end
