cask "font-scope-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/scopeone/ScopeOne-Regular.ttf"
  name "Scope One"
  desc "Humanist slab serif typeface by Dalton Maag"
  homepage "https://fonts.google.com/specimen/Scope+One"

  font "ScopeOne-Regular.ttf"

  zap :not_required
end
