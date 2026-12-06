cask "font-jeju-gothic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jejugothic/JejuGothic-Regular.ttf"
  name "Jeju Gothic"
  desc "Korean sans serif designed for Jeju Island"
  homepage "https://fonts.google.com/earlyaccess"

  font "JejuGothic-Regular.ttf"

  zap :not_required
end
