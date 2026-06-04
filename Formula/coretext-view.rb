class CoretextView < Formula
  desc "View text with given font using CoreText API"
  homepage "https://github.com/pkolchanov/coretext-view"
  url "https://github.com/pkolchanov/coretext-view/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3a51b34237fa83081319fa41ce09846a36c4805b3c02bd6d006566e999003676"
  license "Apache-2.0"
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/coretext-view"
  end

  test do
    assert_match "coretext-view", shell_output("#{bin}/coretext-view --help")
  end
end
