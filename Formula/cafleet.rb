class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.42.1.tar.gz"
  sha256 "dfdb57e8895482f78b847e6b1e4f653dd0826f34fab9385971c06a3757b44294"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.42.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "75715678de7c1426aeceee46268bf51210142acf4b084b52c7b80d926dec5f32"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8714dd1b8093387af5dbf27926c342b544e17528ffc0ce56d951431b67e40db4"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "9c9853646a6fbc5d9f6abbfa52bbe8638d9ab597d063d854ddd3963726d15203"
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
