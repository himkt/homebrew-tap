class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.39.1.tar.gz"
  sha256 "9d35a887eb84165452e1b4a5aad493ab2ca4ef0cebcba62b5545b0647a0ec6fc"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.39.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "f20f6003fac9fc53c95c7126cf97fb48f6f6a5bb8feb054ee0461370bfa9f180"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d51e31d65cbbda78f2fbe29f33afce489262045eca447d1739cc380ab9a1cc18"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "32fd128ac0b3f39c1dc1ade1d09055b23a652a9e4e214bd1f5585de25dfa04df"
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
