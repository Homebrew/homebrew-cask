cask "portfolioperformance" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.91.0"
  sha256 arm:   "aecb57fc0d033fd09ad20b35fc4c4c4205c86339b70ec86ed8fea27d0034f347",
         intel: "1968bc734e460c8e26a8376c8e2551ed08d5b700de5c4e9083dd020da5fa777c"

  url "https://github.com/buchen/portfolio/releases/download/#{version}/PortfolioPerformance-#{version}-#{arch}.dmg"
  name "Portfolio Performance"
  desc "Calculate the overall performance of an investment portfolio"
  homepage "https://www.portfolio-performance.info/en/"

  livecheck do
    url "https://www.portfolio-performance.info/en/download.html"
    regex(/href=.*?PortfolioPerformance[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.dmg/i)
  end

  auto_updates true
  depends_on :macos

  app "PortfolioPerformance.app"

  zap trash: [
    "~/Library/Application Support/name.abuchen.portfolio.product",
    "~/Library/Caches/name.abuchen.portfolio.distro.product",
    "~/Library/Preferences/name.abuchen.portfolio.distro.product.plist",
  ]
end
