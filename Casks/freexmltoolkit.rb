cask "freexmltoolkit" do
  arch arm: "arm64", intel: "x64"

  version "3.7.0"
  sha256 arm:   "e2027b719ae0c7b22d6d3014a24bff439737f08e26e7ec58fdae9bea5f4e075f",
         intel: "bc22a65601a2fa38a3f35e7db627df728f6dd1044f1bb30e839fdfa699807a9e"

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
