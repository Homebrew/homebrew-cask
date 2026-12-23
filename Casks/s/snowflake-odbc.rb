cask "snowflake-odbc" do
  version "4.5.0"
  sha256 "8ed98a0001480f5a191b3e2affc2ebed7bb09ef7486b8bd26af277f2f958cc63"

  url "https://sfc-repo.snowflakecomputing.com/odbc/macuniversal/#{version}/snowflake-odbc-#{version}.universal.dmg"
  name "Snowflake ODBC Driver"
  desc "ODBC driver for connecting to Snowflake"
  homepage "https://docs.snowflake.com/en/developer-guide/odbc/odbc"

  livecheck do
    url "https://sfc-repo.snowflakecomputing.com/odbc/macuniversal/index.html"
    regex(%r{href=["']?v?(\d+(?:\.\d+)+)/index\.html}i)
  end

  depends_on :macos

  pkg "snowflake-odbc-#{version}.universal.pkg"

  uninstall pkgutil: "net.snowflake.odbc"

  zap :not_required
end
