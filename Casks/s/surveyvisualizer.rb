cask "surveyvisualizer" do
  arch arm: "arm64", intel: "x64"

  version "2027.1.0"
  sha256 arm:   "7e36ebb59fc28902d242ef01b3c0f672c30069dc84edc6a95cccf0e260aa81d9",
         intel: "2847e0d328d2240c463a59b013812bb188a0ae02b019bb3d5ea6d7a8036fcb2f"

  url "https://www.surveyvisualizer.com/installers/surveyvisualizer-#{version.dots_to_underscores}-mac-#{arch}.dmg"
  name "SurveyVisualizer"
  desc "Visualisation of customer and employee survey results"
  homepage "https://www.surveyvisualizer.com/"

  livecheck do
    url "https://www.surveyvisualizer.com/installers/releases.json"
    strategy :json do |json|
      json["releases"]&.filter_map do |release|
        release["version"] if release["channel"] == "stable"
      end
    end
  end

  auto_updates true
  depends_on :macos

  app "SurveyVisualizer.app"

  zap trash: [
    "~/Library/Logs/SurveyVisualizer",
    "~/Library/Preferences/com.surveyvisualizer.app.plist",
    "~/Library/Preferences/com.surveyvisualizer.compose.plist",
  ]
end
