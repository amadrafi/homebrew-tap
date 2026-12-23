# Made by packaging/homebrew/make_formula.py in https://github.com/amadrafi/FastQubes: change it there.
class Fastqubes < Formula
  desc "Speedcubing timer that reads your solves with a webcam"
  homepage "https://github.com/amadrafi/FastQubes"
  url "https://github.com/amadrafi/FastQubes/archive/refs/tags/v0.1.0.tar.gz"
  version "0.1.0"
  sha256 "043165195d041743722ed67b193f524bea5b16391825b971915eec483c581d5e"
  license "AGPL-3.0-only"

  bottle do
    root_url "https://github.com/amadrafi/FastQubes/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9d935e457d5e28baacb7052c8d7876e1f76ceee1211b6cd10fa8c040507d3ce2"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on "python@3.12"

  resource "models" do
    url "https://github.com/amadrafi/FastQubes/releases/download/v0.1.0/fastqubes-models-1.zip"
    sha256 "75c1b4f67cfe1b683ca9bbb1d92b8fcd238c021076c2f0a0024f70bf5d2054c0"
  end

  resource "attrs" do
    url "https://files.pythonhosted.org/packages/64/b4/17d4b0b2a2dc85a6df63d1157e028ed19f90d4cd97c36717afef2bc2f395/attrs-26.1.0-py3-none-any.whl", using: :nounzip
    sha256 "c647aa4a12dfbad9333ca4e71fe62ddc36f4e63b2d260a37a8b83d2f043ac309"
  end

  resource "cattrs" do
    url "https://files.pythonhosted.org/packages/e8/cf/22794a399d99480486120e26e879ef008e21f5e85274c2ed591d568bb326/cattrs-26.2.1-py3-none-any.whl", using: :nounzip
    sha256 "a12aaa3453dc8f633a815293179f08b7421ed18d2575c459c3c736f840beac24"
  end

  resource "cffi" do
    url "https://files.pythonhosted.org/packages/54/7d/16e5a096677b5e313ca80cd5e5170efa3ea44624a82bb111925522da64b1/cffi-2.1.1-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "f81b3b8f3d4e343550fa4baa0e479bba9f2d29ce9c2e9b51d1ce1718d7442fcf"
  end

  resource "coremltools" do
    url "https://files.pythonhosted.org/packages/44/ab/6231b83d770825803284453f1ff36e5f3ba0a5740fcedbd3ba7454e5d412/coremltools-9.0-cp312-none-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "7079e8b6ff5a63f0e2c08eeeb8673e4eab8ca231d4b2eae4f7fb005e0d08a8cd"
  end

  resource "filelock" do
    url "https://files.pythonhosted.org/packages/98/67/9a25620cfe8714d1cbc824dfa137726f51c3f96907d03481d59dc4b9a826/filelock-4.7.0-py3-none-any.whl", using: :nounzip
    sha256 "4683ff145006a0a568ae9ebcacedab5b7c36974ff1852beb8d24eb543b68769b"
  end

  resource "fsspec" do
    url "https://files.pythonhosted.org/packages/6c/c0/a98505f18594f1bce828bb159cec0fcf9860562f1a2c85913409fc8f3d9e/fsspec-2026.9.0-py3-none-any.whl", using: :nounzip
    sha256 "8dd6e646e99ea382bd85f97a45e6b526a442d79423a7dc673f1e2756d05fcb5f"
  end

  resource "future" do
    url "https://files.pythonhosted.org/packages/da/71/ae30dadffc90b9006d77af76b393cb9dfbfc9629f339fc1574a1c52e6806/future-1.0.0-py3-none-any.whl", using: :nounzip
    sha256 "929292d34f5872e70396626ef385ec22355a1fae8ad29e1a734c3e43f9fbc216"
  end

  resource "hatchling" do
    url "https://files.pythonhosted.org/packages/32/64/4afe5dd77b2939a93e8c9513f8082dbd049ecba9c1484a379a0f6ae29d6b/hatchling-1.33.0-py3-none-any.whl", using: :nounzip
    sha256 "415290b84f464d2884303fca8974d38e7b85579069fab02a15db0828fbb1446d"
  end

  resource "jinja2" do
    url "https://files.pythonhosted.org/packages/62/a1/3d680cbfd5f4b8f15abc1d571870c5fc3e594bb582bc3b64ea099db13e56/jinja2-3.1.6-py3-none-any.whl", using: :nounzip
    sha256 "85ece4451f492d0c13c5dd7c13a64681a86afae63a5f347908daf103ce6d2f67"
  end

  resource "kociemba" do
    url "https://files.pythonhosted.org/packages/b3/b6/3fe5719527e4691aaa7da5e74426f62e71e833767d8a8b9d48b5f3cbb9fb/kociemba-1.2.1.tar.gz", using: :nounzip
    sha256 "b77435d7b0e93e9c7963e487e8cc3820540bd1c9bb9fe5665999d3a8deac9ee6"
  end

  resource "markupsafe" do
    url "https://files.pythonhosted.org/packages/a2/f0/d6613774d86fbf6d145751d43c59875e47a6f9f17daee0aef173bd36d90e/markupsafe-3.0.4-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "0930db9bdc62d22944e10b066448bb65dc9abe9112880c7cab8da54db4284d5f"
  end

  resource "mpmath" do
    url "https://files.pythonhosted.org/packages/43/e3/7d92a15f894aa0c9c4b49b8ee9ac9850d6e63b03c9c32c0367a13ae62209/mpmath-1.3.0-py3-none-any.whl", using: :nounzip
    sha256 "a0b2b9fe80bbcd81a6647ff13108738cfb482d481d826cc0e02f5b35e5c88d2c"
  end

  resource "networkx" do
    url "https://files.pythonhosted.org/packages/7e/cd/fe58041e9011f307c490e3e17dd48cc516448f7c698a3f2d9d9d65d7e6a8/networkx-3.7-py3-none-any.whl", using: :nounzip
    sha256 "e3fd2c13a7814cee3746340d8d7f8598a67f16a58bf47fb7f8793fab6efca1b0"
  end

  resource "numpy" do
    url "https://files.pythonhosted.org/packages/66/ee/560deadcdde6c2f90200450d5938f63a34b37e27ebff162810f716f6a230/numpy-2.2.6-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "de749064336d37e340f640b05f24e9e3dd678c57318c7289d222a8a2f543e90c"
  end

  resource "opencv-python" do
    url "https://files.pythonhosted.org/packages/54/9e/cf62919a706d3288f1a5d9158d5614f1c44e0c3ee978cc769f942a22a232/opencv_python-5.1.0.95-cp37-abi3-macosx_15_0_arm64.whl", using: :nounzip
    sha256 "0b62fb3c71086ea96369e0f47e3b11949345b2f301b88dff97c92c5118176d7b"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/ba/7b/5504f91c9c2733f693d7759e50ede5d27119d4da7e5836c46d3b5ff81d56/packaging-26.4-py3-none-any.whl", using: :nounzip
    sha256 "81383611a09c1bc0b08b76e0fd5829d7c6824c65b27a6aee339da133f4233ea2"
  end

  resource "pathspec" do
    url "https://files.pythonhosted.org/packages/f1/d9/7fb5aa316bc299258e68c73ba3bddbc499654a07f151cba08f6153988714/pathspec-1.1.1-py3-none-any.whl", using: :nounzip
    sha256 "a00ce642f577bf7f473932318056212bc4f8bfdf53128c78bbd5af0b9b20b189"
  end

  resource "pillow" do
    url "https://files.pythonhosted.org/packages/39/4b/f2ed53d83aa44ac19599ac0a54897f867fafb95f406980d1e24083f8cbe3/pillow-13.0.0-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "fc481f742ccda20e9ed760b8f978dff50f2a4e9bc253ac167fb0a05b0783ef52"
  end

  resource "pluggy" do
    url "https://files.pythonhosted.org/packages/40/9e/2b38731e0fc536806f16490e1a12d7f0dc2a1235aa8cc07bcc75416a7daa/pluggy-1.7.0-py3-none-any.whl", using: :nounzip
    sha256 "7dd7b0d8832ba3cb632c306926ded123429211b83641b35dc5c41ad2d34f9bec"
  end

  resource "protobuf" do
    url "https://files.pythonhosted.org/packages/ec/5e/92e4f253cdc5a3c5ff1ddddef8342294480e75d7fd36cf3b0329ee21fa67/protobuf-7.37.1-cp310-abi3-macosx_10_9_universal2.whl", using: :nounzip
    sha256 "e68478a816f168492354ee05fea56fd114ecf3d19014a9e8bd2afb15ecb82713"
  end

  resource "pyaml" do
    url "https://files.pythonhosted.org/packages/a6/26/3f05f9e3692853dff663913d5d62fb8df3f5640c8d70b06588c0b51ed953/pyaml-26.7.0-py3-none-any.whl", using: :nounzip
    sha256 "cfa382780c43ae660669b87d394d550a41856ef175f5749f51f753e12d7077ac"
  end

  resource "pycparser" do
    url "https://files.pythonhosted.org/packages/b6/ae/315bbeee126a769cbde43cf4908acb4b40408d8bf8bbf334dd7368d8dadf/pycparser-3.12-py3-none-any.whl", using: :nounzip
    sha256 "a076f3f489b39b43ed13563a1dafe42447445bec2e294154ec5c57fcdda4c85e"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/b1/7a/7f92e1d4288a0b20e2657a2438b3d1df8a07bc3c65dc16eed469a0e7bf7e/pyyaml-6.0.5-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "33484b3c959ab405a3b120f664b0d8eb6aeae302b4e3fe3eab0e558d9eac7b5c"
  end

  resource "scipy" do
    url "https://files.pythonhosted.org/packages/05/4a/78c6285577c375e7cf27277ea8ee6961224327f1e1a0c44af5f17f23635c/scipy-1.18.1-cp312-cp312-macosx_12_0_arm64.whl", using: :nounzip
    sha256 "e708533e8b2ae2497d65346538a7dcc92814410b25b81432eac66de0f2af8265"
  end

  resource "setuptools" do
    url "https://files.pythonhosted.org/packages/ef/55/6dc6d6bb953bdfc52519a0059592c52b6e3b8ad51cf8256dffceb55b0610/setuptools-84.2.1-py3-none-any.whl", using: :nounzip
    sha256 "ca140b45d5325a9478f880e351484f62fef15f336462e449ca0c03c873d589c2"
  end

  resource "sympy" do
    url "https://files.pythonhosted.org/packages/a2/09/77d55d46fd61b4a135c444fc97158ef34a095e5681d0a6c10b75bf356191/sympy-1.14.0-py3-none-any.whl", using: :nounzip
    sha256 "e091cc3e99d2141a0ba2847328f5479b05d94a6635cb96148ccb3f34671bd8f5"
  end

  resource "tomlkit" do
    url "https://files.pythonhosted.org/packages/c3/49/6b0a22e69c844c0b18cb66c206bdd791693d0cf845badc5f84e6448f2192/tomlkit-0.15.3-py3-none-any.whl", using: :nounzip
    sha256 "a83ce6de3b648e68dd9b50aabadad749ba823eb58b1d026f3c0a283c4767a9c1"
  end

  resource "torch" do
    url "https://files.pythonhosted.org/packages/17/24/7b9b755e8c4dd2395c6a94bab6a4ed8aded1735ff2538bc63cbba8abeddd/torch-2.15.0-cp312-cp312-macosx_14_0_arm64.whl", using: :nounzip
    sha256 "593e5fd0c204284890d1c3dff643be34e549e1d24523e13402510f960d4da438"
  end

  resource "tqdm" do
    url "https://files.pythonhosted.org/packages/62/3b/1be88874b4a3ba59026e1eb28bf3a1e9b56641162e86cbfd38baeb3282d9/tqdm-4.70.2-py3-none-any.whl", using: :nounzip
    sha256 "5420da0446299e28e4ffacbf567e78f76c304202c830ce2d8333284137ec592e"
  end

  resource "trove-classifiers" do
    url "https://files.pythonhosted.org/packages/30/81/0da8afb52a71d0a4f2bd3152357b1a441e393b286374802b9d3addab4ab5/trove_classifiers-2026.9.21.13-py3-none-any.whl", using: :nounzip
    sha256 "8b1ff4f9c191b1040b71c37f1e445ab99732911e3cd91de52838453a854d7a17"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl", using: :nounzip
    sha256 "481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8"
  end

  def install
    (pkgshare/"models").install resource("models")
    wheels = libexec/"wheels"
    (resources.map(&:name) - ["models", "kociemba"]).each { |name| wheels.install resource(name) }

    # The app itself and kociemba, built with the wheels just fetched.
    python = formula_opt_bin("python@3.12")/"python3.12"
    tools = buildpath/"tools"
    needs = %w[
      cffi
      hatchling
      packaging
      pathspec
      pluggy
      pycparser
      setuptools
      tomlkit
      trove_classifiers
    ]
    system python, "-m", "venv", "--without-pip", tools
    system python, "-m", "pip", "--python=#{tools}/bin/python", "install", "--no-deps",
           "--no-index", "--disable-pip-version-check",
           *needs.map { |name| Dir[wheels/"#{name}-*.whl"].fetch(0) }
    buildpath.install resource("kociemba")
    system python, "-m", "pip", "--python=#{tools}/bin/python", "wheel", "--no-deps",
           "--no-index", "--no-build-isolation", "--disable-pip-version-check",
           "--wheel-dir", wheels,
           Dir["kociemba-*.tar.gz"].fetch(0), "."

    (libexec/"make-environment").write <<~SH
      #!/bin/bash
      set -e
      cd "$(dirname "$0")"
      rm -rf venv
      "#{python}" -m venv --without-pip venv
      "#{python}" -m pip --python=venv/bin/python install --no-deps --no-index \
        --disable-pip-version-check --quiet wheels/*.whl
    SH
    chmod 0755, libexec/"make-environment"

    (bin/"fastqubes").write_env_script opt_libexec/"venv/bin/fastqubes",
                                       FASTQUBES_MODELS: opt_pkgshare/"models"
  end

  post_install_steps do
    run "make-environment", base: :libexec, writable_paths: ["."], writable_base: :libexec
  end

  def caveats
    <<~EOS
      Start the timer with:
        fastqubes
      The first time, macOS asks to let your terminal use the camera.

      Solves and their videos are kept in:
        ~/Library/Application Support/FastQubes
    EOS
  end

  test do
    assert_match "Cube timer", shell_output("#{bin}/fastqubes --help")
  end
end
