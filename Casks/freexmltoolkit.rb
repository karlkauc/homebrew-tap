cask "freexmltoolkit" do
  arch arm: "arm64", intel: "x64"

  version "3.11.0"
  sha256 arm:   "54dd8d22b7124b33f3ccd586f30129228880f48839a8b68acd5465c09a1075d2",
         intel: "a13462a431568e669147b961c6e3f9bd3f50fef618528755cdace453e1a173cd"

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
