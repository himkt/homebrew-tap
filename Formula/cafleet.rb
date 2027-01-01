class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.47.1.tar.gz"
  sha256 "ec0879422028c273f41529285b67a42e04411fa8c104dca70984694452b8686a"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.47.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "e805e8fd04d0cf7b2838f7563ec9ef5318fac9018ac27068e0342dcb70f32124"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "48b046fd51c54e4f54d46e2580778a90645ef3172377b25dab29288ef3e35d32"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "33feda2db6fe8898856a1fe322af58a8b0809e6584b43caa790e364a65a095f6"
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
