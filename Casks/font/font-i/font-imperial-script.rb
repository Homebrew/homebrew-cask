cask "font-imperial-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/imperialscript/ImperialScript-Regular.ttf"
  name "Imperial Script"
  desc "Formal script with thin joins between heavy downstrokes"
  homepage "https://fonts.google.com/specimen/Imperial+Script"

  font "ImperialScript-Regular.ttf"

  zap :not_required
end
