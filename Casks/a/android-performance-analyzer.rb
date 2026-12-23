cask "android-performance-analyzer" do
  version "1.0.0,stable-spin2"
  sha256 "59fb2b957429f37d588edd5ff50653b28b7693bd588535c726fd065cb63d3188"

  url "https://dl.google.com/android/apa/install/v#{version.tr(",", "-")}/android-performance-analyzer-mac.dmg"
  name "Android Performance Analyzer"
  desc "Toolchain for profiling apps and games"
  homepage "https://developer.android.com/android-performance-analyzer"

  livecheck do
    url :homepage
    regex(%r{/v?(\d+(?:\.\d+)+)(?:-(stable[^/]*))?/android-performance-analyzer-mac\.dmg}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| match.compact.join(",") }
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Android Performance Analyzer.app"

  uninstall quit: "com.google.android.performance.analyzer"

  zap trash: [
    "~/Library/Application Support/Google/AndroidPerformanceAnalyzer",
    "~/Library/Caches/Google/AndroidPerformanceAnalyzer",
    "~/Library/Logs/Google/AndroidPerformanceAnalyzer",
    "~/Library/Preferences/com.google.android.performance.analyzer.plist",
    "~/Library/Saved Application State/com.google.android.performance.analyzer.savedState",
  ]
end
