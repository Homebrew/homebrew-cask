cask "font-edu-qld-beginner" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/eduqldbeginner/EduQLDBeginner%5Bwght%5D.ttf"
  name "Edu QLD Beginner"
  desc "Handwritten typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Edu+QLD+Beginner"

  font "EduQLDBeginner[wght].ttf"

  zap :not_required
end
