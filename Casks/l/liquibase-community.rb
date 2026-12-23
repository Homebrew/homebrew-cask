cask "liquibase-community" do
  version "5.0.5"
  sha256 "215cb40d13d7da1c03241efdb7fbb931d04eddbeeb4c02c538175cfe19607a60"

  url "https://package.liquibase.com/downloads/oss/homebrew/liquibase-#{version}.tar.gz"
  name "Liquibase Community"
  desc "Library for database change tracking"
  homepage "https://www.liquibase.com/community"

  livecheck do
    url "https://github.com/liquibase/liquibase"
    strategy :github_latest
  end

  binary "liquibase"

  zap :not_required

  caveats do
    depends_on_java "17+"
  end
end
