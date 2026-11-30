cask "font-moo-lah-lah" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/moolahlah/MooLahLah-Regular.ttf"
  name "Moo Lah Lah"
  desc "Decorative display letters patterned with cowhide spots"
  homepage "https://fonts.google.com/specimen/Moo+Lah+Lah"

  font "MooLahLah-Regular.ttf"

  zap :not_required
end
