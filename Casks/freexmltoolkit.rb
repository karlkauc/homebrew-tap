cask "freexmltoolkit" do
  arch arm: "arm64", intel: "x64"

  version "3.9.2"
  sha256 arm:   "d7253a0c581fa298db0ce5691fd0f51d18299673d44831f4e425c3393f831a52",
         intel: "b4d56bb4e5a9518300c025ddd55560e209f137bfe08927d09d48e4e28252deae"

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
