cask "freexmltoolkit" do
  arch arm: "arm64", intel: "x64"

  version "3.9.1"
  sha256 arm:   "62835254e2c4829b6ffc4274d66f3323d9c122a79394db50cc6a8004ac0c633b",
         intel: "30b0d80a79a310a58cd70fd260bf2bad7b9bf84581ada96498c31df59430d432"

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
