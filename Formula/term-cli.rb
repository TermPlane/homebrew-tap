# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.66.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.66.0/term-0.66.0-darwin-aarch64.tar.gz"
    sha256 "699453f8f9e74aa6349ccdb82f045a8bc2fc74e6a943adaec9e445c791024394"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.66.0/term-0.66.0-darwin-x86_64.tar.gz"
    sha256 "6dc16cc17fdb576222ffaccfe8792bd68ae2a59c1adfba64c711999b630f04fa"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.66.0/term-0.66.0-linux-aarch64.tar.gz"
    sha256 "445c3fdf102926ee93fab26f6b3459346d8f26c91e145b9fa672afbc83c68fd5"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.66.0/term-0.66.0-linux-x86_64.tar.gz"
    sha256 "ed0d5ead014d8022ac85ba96467292ab3d24bf6d6e86d7395687e37373e56041"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
