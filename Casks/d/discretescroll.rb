cask "discretescroll" do
  version "1.2.1"
  sha256 "7879bc9baa9353082654e570621949017d784171ed1d7891e4661764b3ea0b25"

  url "https://github.com/judge2020/homebrew-discretescroll/releases/download/v#{version}/DiscreteScroll-#{version}.zip"
  name "DiscreteScroll"
  desc "Utility to fix a common scroll wheel problem"
  homepage "https://github.com/emreyolcu/discrete-scroll"

  depends_on macos: :monterey

  app "DiscreteScroll.app"

  zap trash: "~/Library/Preferences/com.emreyolcu.DiscreteScroll.plist"
end
