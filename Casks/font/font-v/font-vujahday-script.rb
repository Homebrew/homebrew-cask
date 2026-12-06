cask "font-vujahday-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/vujahdayscript/VujahdayScript-Regular.ttf"
  name "Vujahday Script"
  desc "Rough-edged handwriting font with plain and cursive alternates"
  homepage "https://fonts.google.com/specimen/Vujahday+Script"

  font "VujahdayScript-Regular.ttf"

  zap :not_required
end
