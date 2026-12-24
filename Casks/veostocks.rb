cask "veostocks" do
  version "1.7.1"
  sha256 "e59c5f733b377c70947164b1fd05fdb959093baaf5e561db576d9d95747df1f6"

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
