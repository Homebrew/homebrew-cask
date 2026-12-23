cask "font-architects-daughter" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/architectsdaughter/ArchitectsDaughter-Regular.ttf"
  name "Architects Daughter"
  desc "Handwritten typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Architects+Daughter"

  font "ArchitectsDaughter-Regular.ttf"

  zap :not_required
end
