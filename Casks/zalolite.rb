cask "zalolite" do
  version "0.0.23"

  on_ventura :or_older do
    sha256 "77bc716f275d7dcbe5c5973fd5b131b278680880ca6000154141a742b66d1184"

    url "https://github.com/lebad280324/zalolite/releases/download/v#{version}/Zalolite-#{version}-macos13-universal.dmg"
  end
  on_sonoma :or_newer do
    sha256 "ed653941016efb522085fce21a14ddfc8d9d47da6c2ef8e35bd8c62655e43db8"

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
