class Colflow < Formula
  desc "TUI for Dagster collection-flow pipelines"
  homepage "https://github.com/CogappLabs/colflow-cli-react"
  version "0.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CogappLabs/colflow-cli-react/releases/download/v0.10.1/colflow-darwin-arm64.tar.gz"
      sha256 "24535518811653b05533a25283a14ff6851c2c63baf2074313bd655e4693ad22"
    else
      url "https://github.com/CogappLabs/colflow-cli-react/releases/download/v0.10.1/colflow-darwin-amd64.tar.gz"
      sha256 "5e52659642cd83b4ddd8f7ac1d384f82dd7ae7292344dfb38c81127892373ad9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CogappLabs/colflow-cli-react/releases/download/v0.10.1/colflow-linux-arm64.tar.gz"
      sha256 "eeb80ca85eb01b3e48fe7f1534bae23f06e2757f12635c39f11141c798b8d0db"
    else
      url "https://github.com/CogappLabs/colflow-cli-react/releases/download/v0.10.1/colflow-linux-amd64.tar.gz"
      sha256 "753a60b18ffaef414c165efac510e53b1ddfedeee14522f8b42b97c80d90f0f9"
    end
  end

  def install
    bin.install "colflow"
  end

  test do
    system "#{bin}/colflow", "--help"
  end
end
