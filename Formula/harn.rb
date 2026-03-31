class Harn < Formula
  desc "AI multi-agent sprint development loop orchestrator"
  homepage "https://github.com/Tyrannoapartment/harn"
  url "https://github.com/Tyrannoapartment/harn/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "a5a34e73a9f855bdf874c60d12c37c419daa62d55857637482e3d443485d0a1e"
  license "MIT"

  depends_on "python3"

  def install
    bin.install "harn.sh" => "harn"
    (lib/"harn").install "parser"
    (lib/"harn").install "prompts"

    # Patch the script to find parser/ and prompts/ in lib/harn/
    inreplace bin/"harn", 'SCRIPT_DIR="$(cd "$(dirname "$_THIS")" && pwd)"',
      "SCRIPT_DIR=\"#{lib}/harn\""
  end

  test do
    assert_match "harn", shell_output("#{bin}/harn help")
  end
end
