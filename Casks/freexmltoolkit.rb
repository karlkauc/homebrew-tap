cask "freexmltoolkit" do
  arch arm: "arm64", intel: "x64"

  version "3.8.0"
  sha256 arm:   "eae26208cd7d76911e2e4d880757d9401a5864774e525698c1a3b3c87ca8056c",
         intel: "52b7be6e1a2ab6609ce70fed4c14fbd9c1a31f899d6e77abdf5ad11b422d9bd3"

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
