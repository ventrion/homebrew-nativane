class Nativane < Formula
  desc "Inspects and operates running native applications written with Nativane"
  homepage "https://nativane.dev"
  url "https://static.crates.io/crates/nativane-cli/nativane-cli-0.1.0.crate"
  sha256 "5fb565dcd67753163b75386a6fc61ae76f2ef59e408ae256b98d68d66ea01302"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nativane --version")
    system bin/"nativane", "skill", "install", "--language", "rust"
    assert_path_exists testpath/".agents/skills/nativane/SKILL.md"
  end
end
