cask "font-passions-conflict" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/passionsconflict/PassionsConflict-Regular.ttf"
  name "Passions Conflict"
  desc "Formal script with embellished capitals and connected lowercase letters"
  homepage "https://fonts.google.com/specimen/Passions+Conflict"

  font "PassionsConflict-Regular.ttf"

  zap :not_required
end
