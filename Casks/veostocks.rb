cask "veostocks" do
  version "1.6.0"
  sha256 "97a345effc86aa5f52af5626512e61a19659787d6ccfd4a4d6019e2ca2fab93a"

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
