class Skynas < Formula
  desc "Photo sync tool for iPhone to Mac"
  homepage "https://github.com/skykewei/skynas"
  version "0.1.0"

  if Hardware::CPU.intel?
    url "https://github.com/skykewei/skynas/releases/download/v0.1.0/skynas-v0.1.0-x86_64.tar.gz"
    sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  else
    url "https://github.com/skykewei/skynas/releases/download/v0.1.0/skynas-v0.1.0-arm64.tar.gz"
    sha256 "d7b490e2aa9717b21b33597c21f23c77a492d70ff21fc1875542891e7674643a"
  end

  depends_on "libheif" => :recommended

  def install
    bin.install "skynas"
  end

  test do
    system "#{bin}/skynas", "--help"
  end
end
