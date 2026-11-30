cask "font-edu-tas-beginner" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/edutasbeginner/EduTASBeginner%5Bwght%5D.ttf"
  name "Edu TAS Beginner"
  desc "Handwritten typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Edu+TAS+Beginner"

  font "EduTASBeginner[wght].ttf"

  zap :not_required
end
