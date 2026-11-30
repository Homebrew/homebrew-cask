cask "font-milonga" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/milonga/Milonga-Regular.ttf"
  name "Milonga"
  desc "Transitional serif display typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Milonga"

  font "Milonga-Regular.ttf"

  zap :not_required
end
