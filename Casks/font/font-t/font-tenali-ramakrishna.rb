cask "font-tenali-ramakrishna" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tenaliramakrishna/TenaliRamakrishna-Regular.ttf"
  name "Tenali Ramakrishna"
  desc "Neo-grotesque sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Tenali+Ramakrishna"

  font "TenaliRamakrishna-Regular.ttf"

  zap :not_required
end
