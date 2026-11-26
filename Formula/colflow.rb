class Colflow < Formula
  desc "TUI for Dagster collection-flow pipelines"
  homepage "https://github.com/CogappLabs/colflow-cli-react"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CogappLabs/colflow-cli-react/releases/download/v0.10.0/colflow-darwin-arm64.tar.gz"
      sha256 "06e21a08db27339af533e9f4945d4b29428208ded9f9c914f5886f3ddbfca1e5"
    else
      url "https://github.com/CogappLabs/colflow-cli-react/releases/download/v0.10.0/colflow-darwin-amd64.tar.gz"
      sha256 "ad3955992ef7500cc44a8ea8c4de1773118671e8d0d99d1cef27869624e4f540"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CogappLabs/colflow-cli-react/releases/download/v0.10.0/colflow-linux-arm64.tar.gz"
      sha256 "16ae6b8ff09b3b6c2c732af7f449c6fa4fc6394cb93ad4de5636e26aa4203f01"
    else
      url "https://github.com/CogappLabs/colflow-cli-react/releases/download/v0.10.0/colflow-linux-amd64.tar.gz"
      sha256 "f61b3a376dad6a2374d1240abe76bd34e763f736c679b08f985c04da72fa8674"
    end
  end

  def install
    bin.install "colflow"
  end

  test do
    system "#{bin}/colflow", "--help"
  end
end
