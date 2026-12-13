cask "freexmltoolkit" do
  arch arm: "arm64", intel: "x64"

  version "3.10.0"
  sha256 arm:   "a1ca9e1deb58fcff80f2f283287608595ac245a6bdb3d2e165e22f0c4d8af5cc",
         intel: "a356b03958f9513bee953e9d26eeb1114596418150e1885818e8762f09fb7e2b"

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
