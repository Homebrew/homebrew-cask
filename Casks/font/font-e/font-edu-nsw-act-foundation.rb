cask "font-edu-nsw-act-foundation" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/edunswactfoundation/EduNSWACTFoundation%5Bwght%5D.ttf"
  name "Edu NSW ACT Foundation"
  desc "Handwritten typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Edu+NSW+ACT+Foundation"

  font "EduNSWACTFoundation[wght].ttf"

  zap :not_required
end
