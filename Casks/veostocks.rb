cask "veostocks" do
  version "1.7.2"
  sha256 "46f3f842fccfe7305245e8073a8d2f6e6f94061a02c63f5ad4c80f05c5964a0e"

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
