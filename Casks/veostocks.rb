cask "veostocks" do
  version "1.7.0"
  sha256 "13cc60af989c62f50b28ab4cc1a196796d150aee3608272c632232ec74e261a1"

  url "https://github.com/strias/veostocks/releases/download/v#{version}/veostocks.dmg",
      verified: "github.com/strias/veostocks/"
  name "VeoStocks"
  desc "Stock prices, charts and alerts in the menu bar"
  homepage "https://santiagotrias.com/veostocks/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "VeoStocks.app"

  uninstall quit: "com.strias.stockbar"

  zap trash: [
    "~/Library/Application Support/stockbar",
    "~/Library/Application Support/veostocks",
    "~/Library/Preferences/com.strias.stockbar.plist",
  ]
end
