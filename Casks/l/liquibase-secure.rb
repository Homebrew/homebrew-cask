cask "liquibase-secure" do
  version "6.0.4"
  sha256 "d579465ed593c28c417aa9a5bf63d673bb7178865946371759ea4309875c9733"

  url "https://package.liquibase.com/downloads/secure/homebrew/liquibase-secure-#{version}.tar.gz"
  name "Liquibase Secure"
  desc "Database change management tool"
  homepage "https://www.liquibase.com/liquibase-secure"

  livecheck do
    url "https://repo.liquibase.com/releases/secure/"
    regex(%r{href=["']?[^"' >]*?v?(\d+(?:\.\d+)+)/?["' >]}i)
  end

  binary "liquibase"

  zap :not_required

  caveats do
    depends_on_java "17+"
  end
end
