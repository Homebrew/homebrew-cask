cask "macsvg" do
  version "1.3.0"
  sha256 "f34fd3f5189aadfe8322230f13fbd0a949361395b6861a7785817c3b7cb7b3d4"

  url "https://github.com/dsward2/macSVG/releases/download/v#{version}/macSVG-v#{version.chomp(".0")}.zip"
  name "macSVG"
  desc "App for designing HTML5 Scalable Vector Graphics"
  homepage "https://macsvg.org/"

  depends_on :macos

  archive_version = version.chomp(".0").dots_to_underscores
  app "macSVG_v#{archive_version}/macSVG.app"

  zap trash: [
    "~/Library/Application Scripts/com.arkphone.macsvg",
    "~/Library/Containers/com.arkphone.macsvg",
  ]
end
