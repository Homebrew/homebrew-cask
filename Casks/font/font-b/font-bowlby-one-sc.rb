cask "font-bowlby-one-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bowlbyonesc/BowlbyOneSC-Regular.ttf"
  name "Bowlby One SC"
  desc "Grotesque sans serif display typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Bowlby+One+SC"

  font "BowlbyOneSC-Regular.ttf"

  zap :not_required
end
