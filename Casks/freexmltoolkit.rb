cask "freexmltoolkit" do
  arch arm: "arm64", intel: "x64"

  version "3.12.0"
  sha256 arm:   "fe12187a02fbfedd7ce429d442a9671c7a1eb6c99122eec361526f63a81b60e9",
         intel: "e000d5cc1c0354f44ab0b0e06746de6668c79434550d4f3280ef15f672d14fe8"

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
