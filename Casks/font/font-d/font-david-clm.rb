cask "font-david-clm" do
  version :latest
  sha256 :no_check

  url "https://opensiddur.org/wp-content/uploads/fonts/DavidCLM/DavidCLM.zip"
  name "David CLM"
  desc "Hebrew text typeface in the David style from the Culmus project"
  homepage "https://opensiddur.org/wp-content/uploads/fonts/display-font-charmap.php?fnt=DavidCLM"

  font "DavidCLM-Bold.otf"
  font "DavidCLM-BoldItalic.otf"
  font "DavidCLM-Medium.otf"
  font "DavidCLM-MediumItalic.otf"

  zap :not_required
end
