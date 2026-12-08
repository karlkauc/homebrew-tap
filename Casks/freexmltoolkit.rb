cask "freexmltoolkit" do
  arch arm: "arm64", intel: "x64"

  version "3.9.0"
  sha256 arm:   "b99f9e21886e4e8307061fa1e40ce715fb3431c2f1eb211931c993e578b60d11",
         intel: "583749d30bfd76ae5aaa4ac0b444f67c4f8d9e49a9007fb30cdb8c758804cae3"

  url "https://github.com/karlkauc/FreeXmlToolkit/releases/download/v#{version}/FreeXmlToolkit-#{arch}-#{version}.dmg"
  name "FreeXmlToolkit"
  desc "Edit, validate and transform XML, XSD, XSLT, Schematron and JSON"
  homepage "https://github.com/karlkauc/FreeXmlToolkit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "FreeXmlToolkit.app"

  zap trash: [
    "~/.freeXmlToolkit",
    "~/Library/Saved Application State/org.fxt.freexmltoolkit.savedState",
  ]
end
