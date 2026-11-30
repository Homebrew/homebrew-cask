cask "font-edu-sa-beginner" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/edusabeginner/EduSABeginner%5Bwght%5D.ttf"
  name "Edu SA Beginner"
  desc "Handwritten typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Edu+SA+Beginner"

  font "EduSABeginner[wght].ttf"

  zap :not_required
end
