cask "libreoffice-language-pack" do
  arch arm: "aarch64", intel: "x86-64"
  folder = on_arch_conditional arm: "aarch64", intel: "x86_64"

  version "26.8.4"

  language "af" do
    sha256 arm:   "04bde6d4c2c984ee1522df2f6cd4db630dc68104f008926e37d4a14f68d82edc",
           intel: "a35d4624947f5a67a76d5b6ce9ba7555f96688a01d1323fb6cff342d61af13a2"
    "af"
  end
  language "am" do
    sha256 arm:   "511f0011555e2859c67f5f6981957c94f194a4cd2eb7aff18152d0cc669874f6",
           intel: "ce186485fb9c8517f9c12d24f659bad145d4e4796166b3dd01453e1a548ab282"
    "am"
  end
  language "ar" do
    sha256 arm:   "8e9dad9a8f4e47f3672c4e389e6e81b91500ef655fb4a0b9cecaeba8a7e3b681",
           intel: "cba95ef6ad45dbed3fad0e95aea22d3886462d240ab2b05e5ad5262bd641377f"
    "ar"
  end
  language "as" do
    sha256 arm:   "2bf4558b4d413fc038b715649f9bd577998f11ff3ad91e507d9cfbc51171af44",
           intel: "df8288d4cdc3a63aed187a95ad6462ea96150e30a0e520a379be4e4667d21852"
    "as"
  end
  language "be" do
    sha256 arm:   "896bc75b55bbf9f7252da1405a3a38320d228590d2dcda6c12a9c21a82a2ad7f",
           intel: "9b4252ff8858e027e7e00549741e0d4a89fdbb15982af424547708467ba805fb"
    "be"
  end
  language "bg" do
    sha256 arm:   "1bbd1d0ca8c3eebb675a04aaabe920d16e18f80ac20df022dcc78dbef1d4e813",
           intel: "6893b2316a7dfe1118aaeafb5cb1e1ca4dfbde0d249ee2e0211ec6a492fd10c4"
    "bg"
  end
  language "bn-IN" do
    sha256 arm:   "eff0e12614358b5e63044aae4918226f90d8509001def763f8ea5730b7054874",
           intel: "25fc4a438a0bdb95bc5e8e15b4f98b2107d65eee98acbf4089c4e150a5010842"
    "bn-IN"
  end
  language "bn" do
    sha256 arm:   "cdf8c57d1d9ddeab963a5eaaaef708bc142b9605d311fa2f5ea52fb5c52d6ae3",
           intel: "0f1162f71006e364e118cb61b4fc8ca37efb50369e88909ed3ae09c88cee8c9a"
    "bn"
  end
  language "bo" do
    sha256 arm:   "a0d467304f43921e8501182fe6027f67a20aac1a1637a88fedff0bebb0d583e1",
           intel: "72b7e9f9e46e88e01047ae6af45fd5433eba887f130d938f7fa1006476315edf"
    "bo"
  end
  language "br" do
    sha256 arm:   "4e1e8df27fc6e3bdcb895ad4a989e0c60145c02065c63aa2a84ed6c6a346b7b0",
           intel: "21d561146442c9bb847c0f1e284ae9e3791556561034d736fd23239aa6591736"
    "br"
  end
  language "bs" do
    sha256 arm:   "fec53d9d8df921ba3a6cd67018ef91f37573129e6bcf1375f7da5f1e3fec7f74",
           intel: "35550f7b47c8eb9d4f9a4310c0437c30a56bfe288da9d86a9a6be85e7c32ecd9"
    "bs"
  end
  language "ca" do
    sha256 arm:   "29df01a06d171e264605f475b151cd974f8bd5218806002e48012ae00598d218",
           intel: "f4715fd5fc9ec26ad3f20ffe6ed4165c52c18c1689c1be619d94c4576e05c4ee"
    "ca"
  end
  language "cs" do
    sha256 arm:   "29bc6b5e899ab39675ebadfb8cf912b75eef8189e0fb1aee035e9b9c3e45ddd5",
           intel: "5e2fd5454f9be048991df030ee0c23ed1f2d954b0411890f49e9c3436023af00"
    "cs"
  end
  language "cy" do
    sha256 arm:   "2ca42f4ef774552a17ed570e637d50b58db0ecd7c5f75088927f59298d85b456",
           intel: "f424e226d112d9292476470a00defff84444dd8caf9e7e80b6cfe8f6a999bca2"
    "cy"
  end
  language "da" do
    sha256 arm:   "5e631bc0d29e0a240fc452291009e1cff9f785e7bd12c386347f467d9e5a32a4",
           intel: "ad5a5630f20222ed37062291172b2f2a127c907de4cc8e61d7d2993d04d127e6"
    "da"
  end
  language "de" do
    sha256 arm:   "914190d73260751a45a4492e321fe895045752fb7fb2d1332b485e8fa222fc3a",
           intel: "f9248151019774c35c162f7e2aee784aec5de1d7d03a69738625000eef146bb9"
    "de"
  end
  language "dz" do
    sha256 arm:   "965893837d7f39de01fb64af4271e3b5b8483a84d1b48213d1242096e9ddc930",
           intel: "fa239c63e2c5033e8b797ec4ada2651eae4d3d657cd04ecb5972c938f932e0dd"
    "dz"
  end
  language "el" do
    sha256 arm:   "6943e4190959b2224fe481db01a30150919f4fbf1eccf2ecdec52547000afdaf",
           intel: "8d77443f8c228018c97f99a0aaa1aa78922041c4a06d274c7e3cbe4dd256d16a"
    "el"
  end
  language "en-GB", default: true do
    sha256 arm:   "e390d4e3c2b665c619bb712330ef58cfc02b75213d1116ff48e1d8b2dbb5e1d3",
           intel: "fe26425df9049498dcd4c2d5028bc290866a69ba0fe159e203937eeffd22cef2"
    "en-GB"
  end
  language "en-ZA" do
    sha256 arm:   "c9393d0331f15dd072c2db17c04ab5beda7c976a9a2781e9fc2a5431a3574fad",
           intel: "4abdcf367bbc909281aad924e5fa17f0897d35f0b7dcddc99e08f6c3cb0a3f19"
    "en-ZA"
  end
  language "eo" do
    sha256 arm:   "fb255489427a79567c3217d0a1fc12bf9eb631ed9b304ccd9594b00413811e07",
           intel: "05a7d91efe5fb856b245bc4c4debc1b5c73c06efc75c8e30772cf6ea5e88a4b1"
    "eo"
  end
  language "es" do
    sha256 arm:   "f29674eaa816532280e8ea02c56b4e529e4fba5c3ebded6f04bbabec50732d0b",
           intel: "ed24f0c9cbfce0f744413cc748b0d14e51691155df787463816ea21743cb520e"
    "es"
  end
  language "et" do
    sha256 arm:   "f5570b53762930c5bf5110830dc28f14cf5dc0ac3e5738bad9714abd903f89aa",
           intel: "09542b6c0b9a59dd98085714c2fb8deac102524fb427a8fe6825944d3b29f11c"
    "et"
  end
  language "eu" do
    sha256 arm:   "4a7e84153377f00af9bc465a9691af82823900427403f457f7bd4a861536377d",
           intel: "1863d96bd2687047236c77987b19f16f0eb1216f1abebc36ba668b7d0f6beb19"
    "eu"
  end
  language "fa" do
    sha256 arm:   "00bc5dfadc5f261891fce13deecdebf289ceb00e40c6455082e72e50f6c871f2",
           intel: "2a54db2b754ffc5d62058ad5cfa82ba1707aa90663d1f25f48c3e5fc8f3b1a02"
    "fa"
  end
  language "fi" do
    sha256 arm:   "93f5e5f53f233734c14cb63d81184f13b4b11d85339c1c0e0d817c43a18b9cfc",
           intel: "633862e46010f94f3554b4f523db9b93be8f30dc341f5c4d41e0a53bd932fde6"
    "fi"
  end
  language "fr" do
    sha256 arm:   "d95a6eb815942a948b8e844afacb16beba25aed7c75d43571f918313edb8bc68",
           intel: "e924bb83c9af75a03fb5ef0d30afffe385bf7e8acec0cf785eb29af4291f297b"
    "fr"
  end
  language "fy" do
    sha256 arm:   "fc592a6447d2b5bc73989e422dcbfc760df01bc8d3ed9f7271f4a8b209ccd426",
           intel: "4be32c2ce56628ae9bd3876ae62d66e322d023f58415a0db8c7aa53bb09f4edf"
    "fy"
  end
  language "ga" do
    sha256 arm:   "e083d73aa618787ef6e73b2dbb341769b11079a82c394ae36ada49c8b9101412",
           intel: "9f96043e72cbc7b9aa65d70cb731a4750a63bc3ce52c7dc8659cc5ab95d3a9a4"
    "ga"
  end
  language "gd" do
    sha256 arm:   "cc003a7a5043fe1a8479c067201291093caae06036377b2ae6b29c45b3928530",
           intel: "a91b29be6f3d25d92e677531109f389f613aac22d885fccd18d8f6f029504731"
    "gd"
  end
  language "gl" do
    sha256 arm:   "96b671066278f7aedb4a806384a021845bb20e59d7a8a811e6b9e087b77bb973",
           intel: "8ee6ba290c923e73482416f8abed73b2a91b69634aec2a9276c5602fc4ee599a"
    "gl"
  end
  language "gu" do
    sha256 arm:   "a613bc415bd3279385a0363be658871b29e2a658a5f2feb7c490fa26ae6f23d8",
           intel: "dca9015b53967396658400e1814661bb913935e2775f6d489beb985182c9e0e3"
    "gu"
  end
  language "he" do
    sha256 arm:   "6c9431fae784ba20fa14f730b54f6d3ea109527085742af0c29a0422f5918f8f",
           intel: "19c9e45c404d26a9d50a6aedebe5259767f70c888eb8af911eded29576b9b2ba"
    "he"
  end
  language "hi" do
    sha256 arm:   "ca9330fdfc26f11beab378f95686f97c2cbe7a95ccb874b30a64f5b605f1f7f1",
           intel: "ce0f02671d234a2bda92f0c740201043c828a6c652861648dcdef26f5eea27e1"
    "hi"
  end
  language "hr" do
    sha256 arm:   "7cebe1983e7b25cb0916a48d46754cf46b36ff7fa97034a95c186baee85de58c",
           intel: "6e01ef90d1553ef92cce7dc0daeb0c89dfef940f12fbec8405210823c48bc3c1"
    "hr"
  end
  language "hu" do
    sha256 arm:   "18df3507c1c14c7eee4c9e71d60b77ebc07eb03b5bccd6ee4a2ee3fe7f8c8861",
           intel: "8c68723acef9127917336ea8a8dbb3a86fe940d83fd70083d8a54ec6ecb246af"
    "hu"
  end
  language "id" do
    sha256 arm:   "b3c8e6692764c0b1828e66bff448b12c7acaf1710092b841ec70a6cbf7e70afd",
           intel: "fcdc87df8d05b1129e18f11a8eb59c0ff3422c87cdcce054fb846f7e1c56a393"
    "id"
  end
  language "is" do
    sha256 arm:   "3a6b9422be8406cbd600dccc6b40ce31c3f390ebe0b94b857ee20dfaae1b90e0",
           intel: "eb9f9bbdeb6f0032419f47a9016ed2fc89119dfedcca374a37c5834f645954c8"
    "is"
  end
  language "it" do
    sha256 arm:   "c3f662b425cb547c4f5f86a4239eedf0df568a51ea48e7f5b13599a4894d95a3",
           intel: "1cb153cf9e999996131ab2cae5419f7c04e2e58f74fbd80805bee2fbf56adb70"
    "it"
  end
  language "ja" do
    sha256 arm:   "09fe83762950b10cc10f5b83932afd91cc2e31e603d2701b2000a13edfc328a6",
           intel: "480ffd0a9fe64140630b3acba2460f18216029c53ea71977a2f237b60de24e78"
    "ja"
  end
  language "ka" do
    sha256 arm:   "6530daefa003abd1471c33a0830b99c3e1506b6c792464b9cd632265f2759135",
           intel: "4a54f1cb5d5dd8c1ffe05fa14ecd6772775a5076352b0d7207a9b55e6bb2465a"
    "ka"
  end
  language "kk" do
    sha256 arm:   "6ed1490b449863b3f76362f8cfb6dd527a12b220cd81d91c6835c391e7cb8cb6",
           intel: "7ab6b2d73e214299cd3e9ef39c8001fefff59192a8143acf62b7cb4184ec506e"
    "kk"
  end
  language "km" do
    sha256 arm:   "33d417ee5dd3388ec065dec03b79e2192f984352f546792e49fe6d115d24e160",
           intel: "2244bc0194ee8104c13e61044e7bb628e69669ae1b576b9a917fb4e200862eb9"
    "km"
  end
  language "kn" do
    sha256 arm:   "48167194828be2a56f99c44bb9042fa7fad127ffced3f8de9dcaa43fcc6c543f",
           intel: "12f9cbe44b4b6bb8c59c4a368a9985b4140ad1b5ebde5ab456324d2c17982b8e"
    "kn"
  end
  language "ko" do
    sha256 arm:   "48ce0b977d874f2365837acfac2de590a85a75babdb0b7018c767522b4d61f60",
           intel: "2e9516f1aa9f365938064cb1c29a0c68972b6bb1cde6ef251cda345bf7a231cd"
    "ko"
  end
  language "ks" do
    sha256 arm:   "7df1fad1bfcdba9afcff4225bef57dd4e090d133be1e585db7502c27007369ec",
           intel: "6bfa7a70c24cf94ad819ce4dc784c8ba0a9f98f32c63247362e883df9a2ce29a"
    "ks"
  end
  language "lb" do
    sha256 arm:   "bd75017e7ebaa918916121706651c077c483c74db11c1d5a90dd3ad713517c75",
           intel: "a7b2470f9cc597b034b04b3fdfb4954170d4692b958a61f4386fce5b60369c11"
    "lb"
  end
  language "lo" do
    sha256 arm:   "6544c4a2e8946cafb04aa311778bc61b0e38bb4f07ca4397a0ae9e37eee0d3f1",
           intel: "303d165ac8f8d2521eb73315dcb3243fbd3d566a62225ae4971bcfd06a60e96c"
    "lo"
  end
  language "lt" do
    sha256 arm:   "f87273370df872d21e755580729b7f7d2e744ab7db4761f59a0e08899037d8cf",
           intel: "f86b366cd331456804a51a8fb50642f8f1b3102586bc32a06711ffbbfb8666ac"
    "lt"
  end
  language "lv" do
    sha256 arm:   "cde6a4756167689a30096d4b4d12176ee2f107373c121f77113ded82ed9c9f46",
           intel: "40573fe104d24dfdf4014a859a5dcd41c5f8b547c9b1dda0bf53cc44a3beb806"
    "lv"
  end
  language "mk" do
    sha256 arm:   "4f5e024c59a96e12ee256becffb29d992bf90d9d0490db23886057a0f18a962d",
           intel: "c6b64822c12ea21eba204042f6b26b2910b8dc9de2382d06cca4232211bb61f3"
    "mk"
  end
  language "ml" do
    sha256 arm:   "ed4c00defba4efa02a6e7ce36b3ed2c2084e37ef2dd031d4a3fdb26e3b5c1c9a",
           intel: "2c04bfc1a0ca2fa116c7365f663c84e43a104001e01a5d9a3f0e593d49efa655"
    "ml"
  end
  language "mn" do
    sha256 arm:   "a8ac8de31fe06e84a4ef3fb9686ee189ecab2aaffec3d11fd2fb7422c0202958",
           intel: "d4cbc30ce8c40b7943a5c4209952a5c76c558ecd6de5e3f9c335497dacdf68f1"
    "mn"
  end
  language "mr" do
    sha256 arm:   "7aa234bdb5e5fcd912dd1a6644892a4acc2b96891c8d56e5ad7a1a4d35435a01",
           intel: "1d7bb8b35904135a816781684ed848b08af3a674817deae660cd737913b5344b"
    "mr"
  end
  language "my" do
    sha256 arm:   "343415717c26e633b0168c19a500ba36f6d4e66b1cc7b2a64ae026466d28c352",
           intel: "0f2a8eebab6b688a07f5919c8a2452aec1552e3cc1e18967be8df7b8710463c0"
    "my"
  end
  language "nb" do
    sha256 arm:   "f9a61b5816bc1cc63a2e3e44276bff745d75770cde5493dd8459d69c54380094",
           intel: "35939be4bb97a5608a287abca087c1286401c871e1d8b8e8a8527dc4593a8ca2"
    "nb"
  end
  language "ne" do
    sha256 arm:   "201214af62eb9b5f9afbc9f2e7ea8acfa65ec762aaa1ef737e9da33a25b71a77",
           intel: "9a2c9430aad51e7fd61e43120dc497895cc2685c2d1bf00190ded80bb8c174eb"
    "ne"
  end
  language "nl" do
    sha256 arm:   "ab04753a9d920b738f8b2751cb7bb331e55f0d34f6d270272e7884b4b2d2a978",
           intel: "7df56ca4150325ce5ea1d072a60781d884f8de5625753732f7c4f806f4a0881a"
    "nl"
  end
  language "nn" do
    sha256 arm:   "3e22efbf5a4847d1a3b05d01956f841ac8bf791a74930acec8e1e2f800ad4881",
           intel: "a5ad3e9530f214fa0722d3771bd6b729d9d37f7b5bd99162766f434690a0a7e7"
    "nn"
  end
  language "nr" do
    sha256 arm:   "d2ce960c923bcc494af74af48b7e291fc18f85e406ae653ff79e6b0c75691032",
           intel: "09db9e49d93fd1bef1ad4e5c72d51c9cd7f0ffaf9813781e11de4227b2f79afb"
    "nr"
  end
  language "oc" do
    sha256 arm:   "f3935a0dd77b99914407879a10bb6254cc0f69b8bbb34655a3296cf16debedf6",
           intel: "7c2559fc4ddee7a53d6bca429cf5be8e1a12cb3f48d3e0e9da1b555768d6eb5b"
    "oc"
  end
  language "om" do
    sha256 arm:   "1e76a4e7f3a24e174e43a6994338fdf08e709674809c967a8d3ba41e74ae43be",
           intel: "d5f3de99e2928d376e544f50318a5e63b43ab5023d2047af7c0c06dfc31455cc"
    "om"
  end
  language "or" do
    sha256 arm:   "d3b59ffc180aa534397ebb8223dbd999f526a815c9a1c0f7b7655666f7f5e470",
           intel: "128468b71963bea2907bf3012a1e765895d3bf9bb243eb7dbad312be70a457b8"
    "or"
  end
  language "pa-IN" do
    sha256 arm:   "ebd27df6c84cc18b7354abdb9c0b151ba2bd4da3a7647b59c054e94961f97917",
           intel: "c972debc2c2b8b19d48b4c3b8b0b427e374a17e29db9861785f7b11ec21ec368"
    "pa-IN"
  end
  language "pl" do
    sha256 arm:   "a06b29f34d32b7f291ec3d5b5cf7599d70349e9ae89c39cfaebc46d02518dbf6",
           intel: "52d0f35c506355e231810973257fb3e94fee12b11e818990a2e78a86e3167935"
    "pl"
  end
  language "pt-BR" do
    sha256 arm:   "941914790a341c14cc9036b2afbc123db5f9bd0569efdcefd5f7fd912bd55e90",
           intel: "9ba3fef7b9026fc1de5bf19116ce3143c4ffc116aaf04186d4b657873c40cf30"
    "pt-BR"
  end
  language "pt" do
    sha256 arm:   "e48be8b22e1df97435fb2f3acc539bafacc7a220058125865a061159af46d138",
           intel: "da163dc0e4c3ba14ea6d119fcb05ea528f2e10bfc7caf49919bc6914205bb04f"
    "pt"
  end
  language "ro" do
    sha256 arm:   "5ea595ba5b5db163cda79558a045993ef7b06ffa7abde42e559a3ded17dffef0",
           intel: "afde073f47aa57afa34348707cffeafcff0d01881c5f824a6dce6da52b8008f8"
    "ro"
  end
  language "ru" do
    sha256 arm:   "e29fe9651003560abc9020644c2efd739dc60b79a89a9c8826fadc8653f41380",
           intel: "3dc6399a02c19ce7be71cbe78b6c2916436849977b53eb9491778fe14ce926d9"
    "ru"
  end
  language "rw" do
    sha256 arm:   "dc88bedbe1a40d54c4f1044bed9a88967fba991fd2fabe6fb7198e22da35d32c",
           intel: "c8e55972ebcbb74b942b1bd62ebdc4df2f4a3d305111551cc5bc4903f3ae4eca"
    "rw"
  end
  language "sa-IN" do
    sha256 arm:   "9a98abbea9bb7d00e9b9e34edd13cf2215a4527a547ef1c94e843238ac08038a",
           intel: "85f3dc1de8403954fcf031406740dfec7d673bd68ddfe1ea0859b7e1b06a8be9"
    "sa-IN"
  end
  language "sd" do
    sha256 arm:   "a2d81467214be2e9651fe410062163297f66fdfb3a0d535e593721b490b982be",
           intel: "3a459af44e13ec1476727010e2952a0ce5f38d1b602eef03bb60996d9dbfdbdb"
    "sd"
  end
  language "si" do
    sha256 arm:   "c0fd644ed99618bdfc12c39b71d18db3695cca93df6dfcc5b6bceb21d9aa289e",
           intel: "53d4fe429aa5eaff98f84afa495bfd1533885ba7819ceedd44148192247b90d5"
    "si"
  end
  language "sk" do
    sha256 arm:   "0a3827630d4514134eaf2a574b21f7840e671f29ee38aaee670f999565f4ab0b",
           intel: "d70860cd33a165fc65425fe9815afcee0d6a40f1e43b501bb27fb17ecbdad70c"
    "sk"
  end
  language "sl" do
    sha256 arm:   "9fbdb7cb0ad6c9796c3d5ed6bff5e75911d303263bc39ca1ca5321f6050dec19",
           intel: "7561c28c6fccd44447db892b0051d05771194691c9b2bf65bf00bd39ca08dd58"
    "sl"
  end
  language "sq" do
    sha256 arm:   "923a1f4f9fb9a058add3fd37c87fabb42221bc6446e4e6a3eb594eb78d47d23c",
           intel: "e8ed742fbde89341cfa04c922148dbd82141ca0dec5344140e43fd4127a1a0ef"
    "sq"
  end
  language "sr" do
    sha256 arm:   "71d832f46bf0f34a4db64f9c7038aac8cfa4a6a5a30064a997fabdcfac6b2871",
           intel: "0c9d0fb4ad8dbc665bcd44aa8557b26ced2f8b5cf4f6bafa4a71d7af73eeab21"
    "sr"
  end
  language "ss" do
    sha256 arm:   "6517db73980fc28e83c0b9cc13cdc1ebe34e30036c9fb65bbcba76d5760badc9",
           intel: "71d769da8de4a929813e40fa29022484fbcb023bcc5793fbfaf655f312c5f0f3"
    "ss"
  end
  language "st" do
    sha256 arm:   "91c0b816c25aaaa42cabfcf4c0939225365022eca6e3d6b1698144eb8d66d19b",
           intel: "50b6a85e48d588fcbdd0ab20ab8aae5ffb5f60de95c1210dba6ffc29d95f7b4b"
    "st"
  end
  language "sv" do
    sha256 arm:   "203c6f01d19b92d2ed04a0dff92a933fec49e2529a8e3015fc97da96d602f66f",
           intel: "6eff846a01ad8a30dd428eec30380ae52b098e751cad8d234d20e585e8a2b455"
    "sv"
  end
  language "sw-TZ" do
    sha256 arm:   "7c8b78b8bd9e590a33dbe13ce5574f0f1e3db2d2c19215e4d5a193ac983ba953",
           intel: "1ae867e490bc0267340eebaffa2a20941aaaae6264bd609aa4c71574b79ccda6"
    "sw-TZ"
  end
  language "ta" do
    sha256 arm:   "48af90265917bfd8e25dd8c4830575639c3437f4f6ffd930da3ddca683845b2f",
           intel: "f5d24024cfecd055d00871980aefa23e1a935e30c1edec54bebd77d4ea2d6347"
    "ta"
  end
  language "te" do
    sha256 arm:   "2a646ccabfa0a87b1494eee9c9b33f6a3463979131a1fce3cf4434c7a350df00",
           intel: "45db7cf9b08a3e370a2dbdf7a0400d3bc664eb425658e065e978d83d3e7258f3"
    "te"
  end
  language "tg" do
    sha256 arm:   "297d0c7e8e7c8b1e7488669c819fbdd376822e4dffe93d9fcf1cc878f2b5cf0f",
           intel: "1bcf6bec2c226fb7d4f70fbca4203bf5b7d96e047e09210a79e2fd501bcd1de9"
    "tg"
  end
  language "th" do
    sha256 arm:   "f89887fa0a4f145ce96dbfac824d95bb6853bdd4f8dee07f72294473f6a9a939",
           intel: "356e6f0aafd7c02843d965c2a4b52d5913626325b47569ff84f8cac063dc484c"
    "th"
  end
  language "tn" do
    sha256 arm:   "4d98f7e9d629aaba04d0790e14cef491b07207f59bfab16420fc891c95985497",
           intel: "8babae56424c13acd53faf7dc2dceec62b4ef86dcac96d2306a5cee069545b84"
    "tn"
  end
  language "tr" do
    sha256 arm:   "ffaae1794b341668d8b2ddfb0810eb1308518ac2fa42d9a7d9ff92dfa3f40f7a",
           intel: "a5373e819996f702568b5cca7b622a8fed01b73559e139ca3fe8b8a62dcfc9c8"
    "tr"
  end
  language "ts" do
    sha256 arm:   "74a624b872d391d15181a8f7f03699d8aec24b550ecc12eab7e429b98ada44b5",
           intel: "461ea671b740561bf2865dce8a8e5b119234f3cfa7d75ed57a8292b0221abd1b"
    "ts"
  end
  language "tt" do
    sha256 arm:   "e048ac352473892ff2473ee708f1917e262129d2f3f0a753b294242169fb9d0c",
           intel: "549a5aef64e8e6a84f6d3f3547b4176db8b45c03790e1c62965a5f9e0f9488c7"
    "tt"
  end
  language "ug" do
    sha256 arm:   "907fa2d43aee330fe8ec15b0c7f4ffeb2b6d220f5ea62928e930748224c8432d",
           intel: "b94c23d06fb818f84b1198183eaf562b9c0fdb5784373c67078aed8f62beec2b"
    "ug"
  end
  language "uk" do
    sha256 arm:   "50cc023233991b72eed1eccd7f2d29c02eb6469df31510c75d7f5c02bef3f1af",
           intel: "8f4e299c2fe3da55030941f5bc7ee21323391a3f78b118cf4fb1ca3f0aabedab"
    "uk"
  end
  language "uz" do
    sha256 arm:   "8cb839c8a4a754ce7a90913d02ecfadd997b5aa678b834ee6d1be4647c200b9f",
           intel: "a175eec53ded38d32d5a0701330b8bd0c057efeb39d03379bd8dd5c6870ff83e"
    "uz"
  end
  language "ve" do
    sha256 arm:   "f4db808916e1a966567fe5eec2804d41f85622952dc0bd361058a1748ae3f7cf",
           intel: "35868b987673d962772dcf81159d921ccce9e51b341e2bc4b1bd3af0b63f8020"
    "ve"
  end
  language "vi" do
    sha256 arm:   "a14e33b233b9e20117d6c08ff8b547d9d5b5ed33ff75bc897f421bb98e38b3bd",
           intel: "b069c0b0ad1ea07d991a8430c24912a3c25b66663d6168459849bc4d9ef41b2f"
    "vi"
  end
  language "xh" do
    sha256 arm:   "c1e7bb70104541b128254319f4b3da9cd22bb4e5fa210d6111ebecaf72438e5e",
           intel: "cc99770a2ff63c0cb2b9e66aa442c336b0031433ca449b6ff5ff812b30160bfc"
    "xh"
  end
  language "zh-CN" do
    sha256 arm:   "17e66f37f9ca7d541857f7c2dcedd17d675365f73d1eb90d3d65d8c6659e9267",
           intel: "2ee9b0bd291d9a59fb71ee302480dbc596d2d33e5782a38b16ceb4162d6f2b9c"
    "zh-CN"
  end
  language "zh-TW" do
    sha256 arm:   "4937b9491f07b81f4b8b42a768df0297180668b2b306a3acb6971df3671d8b50",
           intel: "552ed4886285aa015cb7fe329f399472d56fcadb46609caf3a3c6727ce23a567"
    "zh-TW"
  end
  language "zu" do
    sha256 arm:   "a8fbfbb8c2887a31b93f41c874d22e253d988d9532c141d8da4663842279c1b5",
           intel: "96aff521b50fd2b2f2bf48b9d90086bf6d7425ea93951bb73e25b061f980bab5"
    "zu"
  end

  url "https://download.documentfoundation.org/libreoffice/stable/#{version}/mac/#{folder}/LibreOffice_#{version}_MacOS_#{arch}_langpack_#{language}.dmg"
  name "LibreOffice Language Pack"
  desc "Collection of alternate languages for LibreOffice"
  homepage "https://www.libreoffice.org/"

  livecheck do
    cask "libreoffice"
  end

  depends_on cask: "libreoffice"
  depends_on :macos

  generated_script "SilentInstall.sh", content: <<~EOS
    #!/bin/bash
    pathOfApp=$(mdfind "kMDItemContentType == 'com.apple.application-bundle' && kMDItemFSName == 'LibreOffice.app'" -onlyin '#{appdir}')
    if [[ $(mdls --raw --name kMDItemFSName --name kMDItemVersion "$pathOfApp" | xargs -0) == "LibreOffice.app #{version}"* ]]
    then
      #Test if the .app have quarantine attribute, or if they are already launched once.
      if [[ $(xattr -l "$pathOfApp") != *'com.apple.quarantine'* || $(xattr -p com.apple.quarantine "$pathOfApp") != '0181;'* ]]
      then
        echo "Silent installation has started, you didn't need to use the .app"
        echo "Add language pack support for $pathOfApp"
        /usr/bin/tar -C "$pathOfApp" -xjf "#{staged_path}/LibreOffice Language Pack.app/Contents/Resources/tarball.tar.bz2" && touch "$pathOfApp"
      else
        echo "You need to run $pathOfApp once before you can silently install language pack"
      fi
    else
      echo 'Silent installation cannot match the prerequisite'
      echo "To complete the installation of Cask #{token}, you must also run the installer at:"
      echo "#{staged_path}/LibreOffice Language Pack.app"
    fi
  EOS
  # Start the silent install
  installer script: {
    executable: "#{staged_path}/SilentInstall.sh",
    sudo:       true,
  }

  postflight_steps do
    remove "SilentInstall.sh"
  end

  # Not actually necessary, since it would be deleted anyway.
  # It is present to make clear an uninstall was not forgotten
  # and that for this cask it is indeed this simple.
  # See https://github.com/Homebrew/homebrew-cask/pull/52893
  uninstall delete: "#{staged_path}/#{token}"

  zap :not_required

  caveats <<~EOS
    #{token} cannot be upgraded, instead use:

      brew reinstall --cask #{token}
  EOS
end
