class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.37.2.tar.gz"
  sha256 "72f2f2f1f4a5f500c71cb9c0f58336397f975212e31fcdf207fa05b715c20506"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.37.2"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "eb5665bcaf47c0577aaca6bef79354d9ccd8e4d1f088da58e47de640bb436b8f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "28bf75cdfb8df8de106d8d51a87a0f5d6f9b1645081b7f741600adbb44e61aa2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "7df1bd15b737ce2fe1feed1a26af18930d105e017a676df9655e9ed3a840c473"
  end

  # mise.toml pins the whole toolchain (node, pnpm, rust, zig), so it is the only build dep
  depends_on "mise" => :build

  def install
    ENV["MISE_DATA_DIR"] = buildpath/".mise/data"
    ENV["MISE_CACHE_DIR"] = buildpath/".mise/cache"
    ENV["MISE_STATE_DIR"] = buildpath/".mise/state"
    ENV["MISE_CONFIG_DIR"] = buildpath/".mise/config"
    ENV["MISE_YES"] = "1"
    system "mise", "trust", "--all"
    system "mise", "install"
    system "mise", "run", "//admin:install"
    system "mise", "run", "//cafleet:build"
    bin.install "cafleet/target/release/cafleet"
  end
end
