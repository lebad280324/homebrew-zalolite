cask "zalolite" do
  version "0.0.26"

  on_ventura :or_older do
    sha256 "1c9f19adc2cfdf85bfa70e5549dc7c3ceb0bc3ce581a20fb274f528785438da0"

    url "https://github.com/lebad280324/zalolite/releases/download/v#{version}/Zalolite-#{version}-macos13-universal.dmg"
  end
  on_sonoma :or_newer do
    sha256 "2343fb5dd668e4052bce3ddad807508146ae6a4b003ee66b9799a978c9794a0a"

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
