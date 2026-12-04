cask "snowflake-odbc" do
  version "4.4.0"
  sha256 "78773a53495e733d14a6c98757fdcef7caea1fa8f5c752d1e6e34d48ab8f1659"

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
