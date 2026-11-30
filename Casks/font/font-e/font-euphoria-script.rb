cask "font-euphoria-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/euphoriascript/EuphoriaScript-Regular.ttf"
  name "Euphoria Script"
  desc "Informal script typeface by Sabrina Mariela Lopez"
  homepage "https://fonts.google.com/specimen/Euphoria+Script"

  font "EuphoriaScript-Regular.ttf"

  zap :not_required
end
