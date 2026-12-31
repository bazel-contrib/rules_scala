"""Maven artifact repository metadata.

Mostly generated and updated by scripts/create_repository.py.
"""

scala_version = "3.2.2"

artifacts = {
    "com_fasterxml_jackson_core_jackson_annotations": {
        "artifact": "com.fasterxml.jackson.core:jackson-annotations:2.13.3",
        "sha256": "5326a6fbcde7cf8817f36c254101cd45f6acea4258518cd3c80ee5b89f4e4b9b",
        "srcjar_sha256": "841e1db40465cc7d52bf2a3c4c263803b32d8b87b188dc7cbbf7ec491c2966ed",
    },
    "com_fasterxml_jackson_core_jackson_core": {
        "artifact": "com.fasterxml.jackson.core:jackson-core:2.13.3",
        "sha256": "ab119a8ea3cc69472ebc0e870b849bfbbe536ad57d613dc38453ccd592ca6a3d",
        "srcjar_sha256": "fab796a7dbb986009bb81fc06de860e53400ffb7f2216dabd018d5e89557ad9f",
    },
    "com_fasterxml_jackson_core_jackson_databind": {
        "artifact": "com.fasterxml.jackson.core:jackson-databind:2.13.3",
        "sha256": "6444bf08d8cd4629740afc3db1276938f494728deb663ce585c4e91f6b45eb84",
        "srcjar_sha256": "9f6454486d8ad2830791ff272060f30005a37f5debc7df58f735e2c51509f41c",
        "deps": [
            "@com_fasterxml_jackson_core_jackson_annotations",
            "@com_fasterxml_jackson_core_jackson_core",
        ],
    },
    "com_fasterxml_jackson_dataformat_jackson_dataformat_yaml": {
        "artifact": "com.fasterxml.jackson.dataformat:jackson-dataformat-yaml:2.13.3",
        "sha256": "d164dad0b4e25aea7db8f96f4ba356af570ccc1a9c188a0b4cd2dda595231636",
        "srcjar_sha256": "fc8eadb37b94c1c3d5226ff1e751e54befc314b189e7d61e785478291bbb185b",
        "deps": [
            "@com_fasterxml_jackson_core_jackson_core",
            "@com_fasterxml_jackson_core_jackson_databind",
            "@org_yaml_snakeyaml",
        ],
    },
    "com_fasterxml_jackson_datatype_jackson_datatype_jsr310": {
        "artifact": "com.fasterxml.jackson.datatype:jackson-datatype-jsr310:2.12.1",
        "sha256": "b1b34405c980766cce6c283fdc5039a274ea3b911f097b6807c21e1213b10292",
        "srcjar_sha256": "b99ae335e94822194ab14de4dbee6d6fa75393a1c6788b13a3eab167e40177a9",
        "deps": [
            "@com_fasterxml_jackson_core_jackson_annotations",
            "@com_fasterxml_jackson_core_jackson_core",
            "@com_fasterxml_jackson_core_jackson_databind",
        ],
    },
    "com_google_android_annotations": {
        "artifact": "com.google.android:annotations:4.1.1.4",
        "sha256": "ba734e1e84c09d615af6a09d33034b4f0442f8772dec120efb376d86a565ae15",
        "srcjar_sha256": "e9b667aa958df78ea1ad115f7bbac18a5869c3128b1d5043feb360b0cfce9d40",
    },
    "com_google_code_findbugs_jsr305": {
        "artifact": "com.google.code.findbugs:jsr305:3.0.2",
        "sha256": "766ad2a0783f2687962c8ad74ceecc38a28b9f72a2d085ee438b7813e928d0c7",
        "srcjar_sha256": "1c9e85e272d0708c6a591dc74828c71603053b48cc75ae83cce56912a2aa063b",
    },
    "com_google_code_gson_gson": {
        "artifact": "com.google.code.gson:gson:2.15.0",
        "sha256": "96d3dd843dc2911de01cdabcd50064cb9e860353102a0a78c96fd833d396fc7d",
        "srcjar_sha256": "e689856e33f12904741d481825ee582fa160f751c741836601bc16666dbc7249",
        "deps": [
            "@com_google_errorprone_error_prone_annotations",
        ],
    },
    "com_google_errorprone_error_prone_annotations": {
        "artifact": "com.google.errorprone:error_prone_annotations:2.51.0",
        "sha256": "51a6d8348c7e307e47183859c07597dc8a2899c5d1b6f18a471bccaa3203d5cf",
        "srcjar_sha256": "bb2412a58d45a34b5cdd1baef3f9f5e3ca5a5d6754174f7ba0789dfe164a4afe",
    },
    "com_google_j2objc_j2objc_annotations": {
        "artifact": "com.google.j2objc:j2objc-annotations:3.1",
        "sha256": "84d3a150518485f8140ea99b8a985656749629f6433c92b80c75b36aba3b099b",
        "srcjar_sha256": "295938307f4016b3f128f7347101b236ada1394808104519c9e93cd61b64602b",
    },
    "com_google_protobuf_protobuf_java": {
        "artifact": "com.google.protobuf:protobuf-java:4.37.1",
        "sha256": "fd095d0dfc1823c6278def082433c7d644def7518d81f033f13592b1e3c143b3",
        "srcjar_sha256": "b3a0f7bef1cd58b6a0f340993bd76b5e0a7f7cd5475dd3d2fe4331b429bed5fb",
    },
    "com_lihaoyi_fansi": {
        "artifact": "com.lihaoyi:fansi_2.13:0.5.1",
        "sha256": "e50796c69261fac857469122ab75f5aab4aeef855ca414f184cb132b318c2d9d",
        "srcjar_sha256": "b28dc640b3b412023f605d29320adc89f50b0511d7e1376f9bbf9b1032a1de5d",
        "deps": [
            "@com_lihaoyi_sourcecode",
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "com_lihaoyi_fastparse": {
        "artifact": "com.lihaoyi:fastparse_2.13:2.1.3",
        "sha256": "5064d3984aab8c48d2dbd6285787ac5c6d84a6bebfc02c6d431ce153cf91dec1",
        "deps": [
            "@com_lihaoyi_sourcecode",
        ],
    },
    "com_lihaoyi_geny": {
        "artifact": "com.lihaoyi:geny_3:1.1.1",
        "sha256": "39658649f90b631a4fd63187724f16ba8a045e1b10a513528f34517fb2edf98b",
    },
    "com_lihaoyi_pprint": {
        "artifact": "com.lihaoyi:pprint_3:0.9.0",
        "sha256": "61afea0579ee81727b44cdd490d13bedeb57cb50ad437797fd9c8c9865d0b795",
        "deps": [
            "@com_lihaoyi_fansi",
            "@com_lihaoyi_sourcecode",
        ],
    },
    "com_lihaoyi_sourcecode": {
        "artifact": "com.lihaoyi:sourcecode_2.13:0.4.4",
        "sha256": "bd4e99aef8267a410b6ed716c487cf5256f801425f158a8c9cbd056eb032d80d",
        "srcjar_sha256": "854238ec90912d0621ec068cddd8854a81f67242785b5e6fbe42f87c255641e9",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "com_typesafe_config": {
        "artifact": "com.typesafe:config:1.4.5",
        "sha256": "4a4b0affb22a9572409d3a6bde99ce3f2045c551cadc1ca7fe09690892c526c3",
        "srcjar_sha256": "4e17ad7d6a83922a9f1f7b65a33a2d33052a85314303d6f6e318ca3caf9c5d75",
    },
    "com_vladsch_flexmark_flexmark": {
        "artifact": "com.vladsch.flexmark:flexmark:0.42.12",
        "sha256": "2eab20000aa29504d8342d34a7c33dcb925cb2acdb365879ae5d1659b5f0a664",
        "srcjar_sha256": "aec1fc81eec108ff7aad237fec85c621706964ba6ee3ebd2ea58d583cb474b67",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_anchorlink": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-anchorlink:0.42.12",
        "sha256": "f808cefd4b7ea9009023cf1c0c466a82ec3c0fca934d42791e2aaf18adeb2bba",
        "srcjar_sha256": "1b2849b533cc37c613ec25eade63cc25d4c6cb19de291d09b6496acce17d6768",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_autolink": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-autolink:0.42.12",
        "sha256": "74e560037c32c2d01107e64190ff75529f22fc5ba87c4bbba435e02400a4e63d",
        "srcjar_sha256": "954531ebac5d22093cfe3283a3308cd631f75c925843f2a2d35eaeeeadec0e12",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
            "@org_nibor_autolink_autolink",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_emoji": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-emoji:0.42.12",
        "sha256": "45f8b0fad2ae77f16d24e8f93260405635c9b085f388ecb9b870ac19ff54ff5e",
        "srcjar_sha256": "fd81b33bd62f2f3f881279ff8bd4a61549daa6723c71d09ee943962a7f2e3414",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_jira_converter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_gfm_strikethrough": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-gfm-strikethrough:0.42.12",
        "sha256": "13bf5d2848d8905df9ba8361e61af871b03c10185933588dc0b16ffa66f33b9d",
        "srcjar_sha256": "6045f41444b7ea276926eb63834c064321f298a4e263a0e5d3c06359e10f28c2",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_gfm_tables": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-gfm-tables:0.42.12",
        "sha256": "314f63acfc95e4eb56d7e4ab1f75505912ddd0664d97953a281a7e78bb4deb53",
        "srcjar_sha256": "9184869e3a5e36d6e222642b8f725a426ebd50236cc917bb8b1b92d4bd00e937",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_gfm_tasklist": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-gfm-tasklist:0.42.12",
        "sha256": "587dd5e9c6dfacb458ee305e17d0f2a0881bc78ce08650c05921a0daff88928c",
        "srcjar_sha256": "0d54209bdae933e4ceb41aae2598ec1818e35139281a7f9990f485a6e343c1dd",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_ins": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-ins:0.42.12",
        "sha256": "fa2ff6cc9507c9c4dc157ba31ef5cb8a5e055e2fc865cd1f4b101a6d78a5cb00",
        "srcjar_sha256": "5315c2d6edf88812b3823b3ee9da2201f438502820cec68c9ca0fd369b85d0c6",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_superscript": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-superscript:0.42.12",
        "sha256": "73f7cc74b83eae916f1b4a192414fd8e31237c01647ac087c3163f560714270d",
        "srcjar_sha256": "e769d491c9904abad69e6f25c569e717ec12e8df54faaf06b516a22d3bc22223",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_tables": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-tables:0.42.12",
        "sha256": "24787209a24ae0ac32897e9a575afe9f6e4175319f08ef23ebb0ce4b8467706b",
        "srcjar_sha256": "c76d0122023e7ddeaaa6c762b94ff0c9e2a140124e5270d811b8b1de6fd37cd4",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_wikilink": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-wikilink:0.42.12",
        "sha256": "c92fff460efccd202ab87a90b13352ffa3d6aef07ba9b926f6629a16612c0cd4",
        "srcjar_sha256": "95e96d9d58b28014b890c2f1c3fcdaa083a1b6a9e2cb2b51ea601f42b261db8e",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_yaml_front_matter": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-yaml-front-matter:0.42.12",
        "sha256": "4d4402aa19e9b27266fdde925b90e8df6de82c809b9157584fb73080a0092e5f",
        "srcjar_sha256": "d9e906fe48476fd8851b0ceb6643c406379a30802013cee212cbfd4f03d04507",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_formatter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_formatter": {
        "artifact": "com.vladsch.flexmark:flexmark-formatter:0.42.12",
        "sha256": "b47f6765693648820a56b2042ff732f9d45a07312b80eb8fce176c091b3226c8",
        "srcjar_sha256": "4b2e8f5dbf00bb253c10fddb98c313a86331c8ea28002151267b983c7ce5491c",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_html_parser": {
        "artifact": "com.vladsch.flexmark:flexmark-html-parser:0.42.12",
        "sha256": "6d7c4ed535624c38f8df9965b2825f1605490a79fc8861ffc441b9c9631f31a1",
        "srcjar_sha256": "3eabed01a15633d8839567ed77d225144cfcd6c8c77f6b60057cac274e6f1aad",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_ext_emoji",
            "@com_vladsch_flexmark_flexmark_util",
            "@org_jsoup_jsoup",
        ],
    },
    "com_vladsch_flexmark_flexmark_jira_converter": {
        "artifact": "com.vladsch.flexmark:flexmark-jira-converter:0.42.12",
        "sha256": "ea17e478af63bb088304584755b4d281c9d72dc0dadd4fc8b3bf6dd266ebc5d3",
        "srcjar_sha256": "1e399d93ed84d5364c59613dacc2b6e75dbaddc3f9053e6fb26c3e6ae92dbac0",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_ext_gfm_strikethrough",
            "@com_vladsch_flexmark_flexmark_ext_ins",
            "@com_vladsch_flexmark_flexmark_ext_superscript",
            "@com_vladsch_flexmark_flexmark_ext_tables",
            "@com_vladsch_flexmark_flexmark_ext_wikilink",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_util": {
        "artifact": "com.vladsch.flexmark:flexmark-util:0.42.12",
        "sha256": "5b7c2ecf4ad503f4e45d17f599c2ad6c60b4997a7aa54dcf4fa85521b0eae0c8",
        "srcjar_sha256": "f0d907d80ff131481df3cfa3bc5422da60214bbcda8a340fef340b37dad1bdce",
    },
    "dev_dirs_directories": {
        "artifact": "dev.dirs:directories:26",
        "sha256": "6d18fe25aa30b7e08b908cd21151d8f96e22965c640acd7751add9bbfe6137d4",
        "srcjar_sha256": "192050e3a2a0eba7f22745765aaaf567ce6d515fe6a992688b4e262e9f14947b",
    },
    "io_bazel_rules_scala_failureaccess": {
        "artifact": "com.google.guava:failureaccess:1.0.3",
        "sha256": "cbfc3906b19b8f55dd7cfd6dfe0aa4532e834250d7f080bd8d211a3e246b59cb",
        "srcjar_sha256": "6fef4dfd2eb9f961655f2a3c4ea87c023618d9fcbfb6b104c17862e5afe66b97",
    },
    "io_bazel_rules_scala_guava": {
        "artifact": "com.google.guava:guava:33.7.2-jre",
        "sha256": "b530942257fb935f8b2cfaa5f8eb5bd59c555fd8e8d01b8ce98912e077ea606c",
        "srcjar_sha256": "ab6a8934d352629e6d87087a79808b827b64ed18cff6c6b551be99cd8e03244c",
        "deps": [
            "@com_google_errorprone_error_prone_annotations",
            "@com_google_j2objc_j2objc_annotations",
            "@io_bazel_rules_scala_failureaccess",
            "@org_jspecify_jspecify",
        ],
    },
    "io_bazel_rules_scala_javax_annotation_api": {
        "artifact": "javax.annotation:javax.annotation-api:1.3.2",
        "sha256": "e04ba5195bcd555dc95650f7cc614d151e4bcd52d29a10b8aa2197f3ab89ab9b",
    },
    "io_bazel_rules_scala_junit_junit": {
        "artifact": "junit:junit:4.12",
        "sha256": "59721f0805e223d84b90677887d9ff567dc534d7c502ca903c0c2b17f05c116a",
    },
    "io_bazel_rules_scala_mustache": {
        "artifact": "com.github.spullara.mustache.java:compiler:0.8.18",
        "sha256": "ddabc1ef897fd72319a761d29525fd61be57dc25d04d825f863f83cc89000e66",
    },
    "io_bazel_rules_scala_net_sf_jopt_simple_jopt_simple": {
        "artifact": "net.sf.jopt-simple:jopt-simple:5.0.4",
        "sha256": "df26cc58f235f477db07f753ba5a3ab243ebe5789d9f89ecf68dd62ea9a66c28",
    },
    "io_bazel_rules_scala_org_apache_commons_commons_math3": {
        "artifact": "org.apache.commons:commons-math3:3.6.1",
        "sha256": "1e56d7b058d28b65abd256b8458e3885b674c1d588fa43cd7d1cbb9c7ef2b308",
    },
    "io_bazel_rules_scala_org_hamcrest_hamcrest_core": {
        "artifact": "org.hamcrest:hamcrest-core:1.3",
        "sha256": "66fdef91e9739348df7a096aa384a5685f4e875584cce89386a7a47251c4d8e9",
    },
    "io_bazel_rules_scala_org_openjdk_jmh_jmh_core": {
        "artifact": "org.openjdk.jmh:jmh-core:1.36",
        "sha256": "f90974e37d0da8886b5c05e6e3e7e20556900d747c5a41c1023b47c3301ea73c",
    },
    "io_bazel_rules_scala_org_openjdk_jmh_jmh_generator_asm": {
        "artifact": "org.openjdk.jmh:jmh-generator-asm:1.36",
        "sha256": "7460b11b823dee74b3e19617d35d5911b01245303d6e31c30f83417cfc2f54b5",
    },
    "io_bazel_rules_scala_org_openjdk_jmh_jmh_generator_reflection": {
        "artifact": "org.openjdk.jmh:jmh-generator-reflection:1.36",
        "sha256": "a9c72760e12c199e2a2c28f1a126ebf0cc5b51c0b58d46472596fc32f7f92534",
    },
    "io_bazel_rules_scala_org_ow2_asm_asm": {
        "artifact": "org.ow2.asm:asm:9.0",
        "sha256": "0df97574914aee92fd349d0cb4e00f3345d45b2c239e0bb50f0a90ead47888e0",
    },
    "io_bazel_rules_scala_org_portable_scala_portable_scala_reflect_2_13": {
        "artifact": "org.portable-scala:portable-scala-reflect_2.13:1.1.1",
        "sha256": "11f2f59d0c228912811095025b36ce58a025a8397851d773295c8ad7862d8488",
    },
    "io_bazel_rules_scala_org_specs2_specs2_common": {
        "artifact": "org.specs2:specs2-common_3:jar:5.0.0-RC-21",
        "sha256": "bfbc91a136493483ed5d2beba7f48520e72b66a9987ebec5b8f0ca38bda02801",
        "deps": [
            "@io_bazel_rules_scala_org_specs2_specs2_fp",
        ],
    },
    "io_bazel_rules_scala_org_specs2_specs2_core": {
        "artifact": "org.specs2:specs2-core_3:jar:5.0.0-RC-21",
        "sha256": "ad4197e181c5921e685ce30b38f8a536745c8f3728172df49f7be2256e675608",
        "deps": [
            "@io_bazel_rules_scala_org_specs2_specs2_common",
            "@io_bazel_rules_scala_org_specs2_specs2_matcher",
        ],
    },
    "io_bazel_rules_scala_org_specs2_specs2_fp": {
        "artifact": "org.specs2:specs2-fp_3:jar:5.0.0-RC-21",
        "sha256": "60f26aa132decb52682bba7ce0355b0b749b1b5fe283ec8929b050bb794cc1b8",
        "deps": [
            "@io_bazel_rules_scala_org_portable_scala_portable_scala_reflect_2_13",
        ],
    },
    "io_bazel_rules_scala_org_specs2_specs2_junit": {
        "artifact": "org.specs2:specs2-junit_3:jar:5.0.0-RC-21",
        "sha256": "7e8b2c8ab10e6ea1ee471fb0313ad4c81963f326aa66efc4a2f476815ac4f8d9",
        "deps": [
            "@io_bazel_rules_scala_org_specs2_specs2_core",
        ],
    },
    "io_bazel_rules_scala_org_specs2_specs2_matcher": {
        "artifact": "org.specs2:specs2-matcher_3:jar:5.0.0-RC-21",
        "sha256": "e747c4f40f3a96bfec5ac4a4af7d6b8b8f6f74b2412513752730888f75050e0b",
        "deps": [
            "@io_bazel_rules_scala_org_specs2_specs2_common",
        ],
    },
    "io_bazel_rules_scala_scala_asm": {
        "artifact": "org.scala-lang.modules:scala-asm:9.3.0-scala-1",
        "sha256": "26bc3a72b537997e289b50b490d72c1b8827208241020d86de2cdf6a7df0f2f5",
        "srcjar_sha256": "688ecd0669c1266979ab177b597d99c09b496774d44322e81d2b804c84b79a30",
    },
    "io_bazel_rules_scala_scala_compiler": {
        "artifact": "org.scala-lang:scala3-compiler_3:3.2.2",
        "sha256": "4b350ee6f6bc5b33f882f0ade788fac930e0f99285bb08d996f59946f8d3889a",
        "srcjar_sha256": "669d580fc4a8d3c2e2d13d5735ae9be05d567613fe44482de5bcc5e2e2ee89ea",
        "deps": [
            "@io_bazel_rules_scala_scala_asm",
        ],
    },
    "io_bazel_rules_scala_scala_compiler_2": {
        "artifact": "org.scala-lang:scala-compiler:2.13.18",
        "sha256": "2f15891fcae7aad30a3892194fb2abb6224cf7ce5d2bd90fba7f1c48682fca21",
        "srcjar_sha256": "08d9984b0e8c553bdfd7b5fa6aa8c1d2f2f1cd6904399b9a0ab8eba345ded335",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@io_bazel_rules_scala_scala_reflect_2",
            "@io_github_java_diff_utils_java_diff_utils",
            "@org_jline_jline",
        ],
    },
    "io_bazel_rules_scala_scala_interfaces": {
        "artifact": "org.scala-lang:scala3-interfaces:3.2.2",
        "sha256": "f07bab6250d718613f0f8250cc61cc23217c4fd84c410c3af43b8098fff31f69",
        "srcjar_sha256": "bc66b5c458c367e88914175a67fcc30976af3a7f3e8ff66803acde53840be459",
    },
    "io_bazel_rules_scala_scala_library": {
        "artifact": "org.scala-lang:scala3-library_3:3.2.2",
        "sha256": "f96317c57a5beae2cb16607d2b99cba7b136a96416e736966e5955e6608d868b",
        "srcjar_sha256": "b39cc0b46b95cfdb7774291cf25b66c708c9ecd1c0a1b5d98dcb30108a3755e3",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "io_bazel_rules_scala_scala_library_2": {
        "artifact": "org.scala-lang:scala-library:2.13.18",
        "sha256": "4e85d96ff7bc7dc627985523c3541b9917aaa08e956391380c42db21a2c4e5a0",
        "srcjar_sha256": "bac5952705c53dce8a1a0ade4b6ca40900ac3421cd84dd6458ac683d768c3d18",
    },
    "io_bazel_rules_scala_scala_parallel_collections": {
        "artifact": "org.scala-lang.modules:scala-parallel-collections_2.13:1.2.0",
        "sha256": "4eae6e68cf44e9f709970355590ae981883edf6484608d747376a56cbb285432",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "io_bazel_rules_scala_scala_parser_combinators": {
        "artifact": "org.scala-lang.modules:scala-parser-combinators_2.13:2.4.0",
        "sha256": "e36dccdc21fd4bc770907a9e126d7e3901e71a191eb9ea8e93a0227774e0945d",
        "srcjar_sha256": "d400578b2eae8bcd251ff2fe3236fe7cf091cb38ec013982fc101ff102d6d8ee",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "io_bazel_rules_scala_scala_reflect_2": {
        "artifact": "org.scala-lang:scala-reflect:2.13.18",
        "sha256": "6935ff1982b2ac93d695f15aa66921be2f602921277afe002f018fd8c7d6e29b",
        "srcjar_sha256": "22c70ff11e4e38b9cc1bc3eb0131f3d4c3e46869f468c91829b97dc125d31fa1",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "io_bazel_rules_scala_scala_tasty_core": {
        "artifact": "org.scala-lang:tasty-core_3:3.2.2",
        "sha256": "df0690721532323a3c533385a06a4f532231d012d38f65bd75864718cfabace4",
        "srcjar_sha256": "36ed2cc5641a7aecd1998a66fcf281c57e941d191fa2e9e682fb8d7721e57b31",
    },
    "io_bazel_rules_scala_scala_tasty_inspector": {
        "artifact": "org.scala-lang:scala3-tasty-inspector_3:3.2.2",
        "sha256": "7ccaba0ad2551f840cf2779a6624b93656eb91205f21067b424d749f7b421824",
        "srcjar_sha256": "9fabc09b43a76bc88ed7a44a3217d6988a90c89b19c7f71f3deb9ba2f51e459c",
        "deps": [
            "@io_bazel_rules_scala_scala_compiler",
        ],
    },
    "io_bazel_rules_scala_scala_xml": {
        "artifact": "org.scala-lang.modules:scala-xml_3:2.1.0",
        "sha256": "48f22343575f4b1d6550eecc42d4b7f0a0d30223c72f015d8d893feab4cbeecd",
        "srcjar_sha256": "b2f5f01c669f29dc03a8127f7a8ca2cdb40dff3e29ba416e3de4f6bef0480aca",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
        ],
    },
    "io_bazel_rules_scala_scalactic": {
        "artifact": "org.scalactic:scalactic_3:3.2.19",
        "sha256": "26ef71a6d0993301d28d9693bada18ff81b373336b70368fcff01ed4eb4b958e",
        "srcjar_sha256": "bbfa9bf00870adf3587cc98dd374a32394e817c0a22a0285deed3fa20ef3e82c",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
        ],
    },
    "io_bazel_rules_scala_scaladoc": {
        "artifact": "org.scala-lang:scaladoc_3:3.2.2",
        "sha256": "8bd46d6a21d36c064059d58ba1d3bfbc235987c37fa66871da733886f9dcec0a",
        "srcjar_sha256": "39ad523e136a4d42805182bf402a729c2bddbb5fbff13a16f75934c2ef6f6134",
        "deps": [
            "@com_fasterxml_jackson_dataformat_jackson_dataformat_yaml",
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_ext_anchorlink",
            "@com_vladsch_flexmark_flexmark_ext_autolink",
            "@com_vladsch_flexmark_flexmark_ext_emoji",
            "@com_vladsch_flexmark_flexmark_ext_gfm_strikethrough",
            "@com_vladsch_flexmark_flexmark_ext_gfm_tables",
            "@com_vladsch_flexmark_flexmark_ext_gfm_tasklist",
            "@com_vladsch_flexmark_flexmark_ext_wikilink",
            "@com_vladsch_flexmark_flexmark_ext_yaml_front_matter",
            "@com_vladsch_flexmark_flexmark_html_parser",
            "@io_bazel_rules_scala_scala_compiler",
            "@io_bazel_rules_scala_scala_tasty_inspector",
            "@nl_big_o_liqp",
            "@org_jsoup_jsoup",
        ],
    },
    "io_bazel_rules_scala_scalatest": {
        "artifact": "org.scalatest:scalatest_3:3.2.19",
        "sha256": "cd886ba42615fe0d730dd57197e6ee53eeb062cfd0b4d8c5d9757c977c0fdcf8",
        "srcjar_sha256": "abbe71617ec5902d762fde00a9525262e5b3d9c1ed19dc2d58765eeb64eee373",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
            "@io_bazel_rules_scala_scalatest_diagrams",
            "@io_bazel_rules_scala_scalatest_featurespec",
            "@io_bazel_rules_scala_scalatest_flatspec",
            "@io_bazel_rules_scala_scalatest_freespec",
            "@io_bazel_rules_scala_scalatest_funspec",
            "@io_bazel_rules_scala_scalatest_funsuite",
            "@io_bazel_rules_scala_scalatest_matchers_core",
            "@io_bazel_rules_scala_scalatest_mustmatchers",
            "@io_bazel_rules_scala_scalatest_propspec",
            "@io_bazel_rules_scala_scalatest_refspec",
            "@io_bazel_rules_scala_scalatest_shouldmatchers",
            "@io_bazel_rules_scala_scalatest_wordspec",
        ],
    },
    "io_bazel_rules_scala_scalatest_compatible": {
        "artifact": "org.scalatest:scalatest-compatible:3.2.19",
        "sha256": "5dc6b8fa5396fe9e1a7c2b72df174a8eb3e92770cdc3e70636d3eba673cd0da3",
        "srcjar_sha256": "3e4471354f33698d9eeef51813f45747a9657ccc0dc615e284890936366f70a7",
    },
    "io_bazel_rules_scala_scalatest_core": {
        "artifact": "org.scalatest:scalatest-core_3:3.2.19",
        "sha256": "f6e3d38c2034a9cab7313f644d8a933bf1b5241ff35002cc76916a427a826223",
        "srcjar_sha256": "35d5214b0a97b1ca60d45244abd2c7d7b812edef856d8dbe1395fb10d14d2a8a",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scala_xml",
            "@io_bazel_rules_scala_scalactic",
            "@io_bazel_rules_scala_scalatest_compatible",
        ],
    },
    "io_bazel_rules_scala_scalatest_diagrams": {
        "artifact": "org.scalatest:scalatest-diagrams_3:3.2.19",
        "sha256": "835acf8ec2cb0d39beb1052ee2139029fdac28d172fc867db89ff49d640b255e",
        "srcjar_sha256": "c2d5f3735cc8d2f1b02e894378cb609c6104b106c6a64cd7cc3b67b4473d701e",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_featurespec": {
        "artifact": "org.scalatest:scalatest-featurespec_3:3.2.19",
        "sha256": "3d49deeede2cd01578e037065862d7734afd3a6330c35dc3c4906f53f57302db",
        "srcjar_sha256": "d195c96360999c4bf21de34157e5d5859d58072df671adb9abd78047d11056ab",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_flatspec": {
        "artifact": "org.scalatest:scalatest-flatspec_3:3.2.19",
        "sha256": "85a6fb2285f20445615c6780a498c3bca99e4c2aad32fab6f74202bdc61e56a9",
        "srcjar_sha256": "3ce482355e5041f7011416b7f3263df41a366dc5de532f76d22519aec37694a5",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_freespec": {
        "artifact": "org.scalatest:scalatest-freespec_3:3.2.19",
        "sha256": "ebc8573874766368316366495dcdfe0cca6d8082dc9cc08b5a2fd0834cdaecc0",
        "srcjar_sha256": "0e502172cf787b3d7f589bfdd73c51f5aa9196e3ab31b245f7f490a957c30db3",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_funspec": {
        "artifact": "org.scalatest:scalatest-funspec_3:3.2.19",
        "sha256": "872b6889fac777aa813d21fb5f1e89710407785a61eb18a570142b6be10389a7",
        "srcjar_sha256": "50f3212eb85e590e15a425e9bb59031e84d034d91d339672b7c2b38b3f464a4e",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_funsuite": {
        "artifact": "org.scalatest:scalatest-funsuite_3:3.2.19",
        "sha256": "42129cc156bd8978d9a438abd57001fc42ababf18f6178cbee91d0a9489334e0",
        "srcjar_sha256": "4c7491e0ec87e5cef5952986294caa04bd261d823d31390abbed42baa3fe461e",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_matchers_core": {
        "artifact": "org.scalatest:scalatest-matchers-core_3:3.2.19",
        "sha256": "723fecdf0ea4542947ef5174068c4e05cd2145a3dcb6ffc797079368c94a187e",
        "srcjar_sha256": "58dedc4aa2fc18c024245f0f780a5cd6f20769c63a2c15ccf8a93917a7fe1fd2",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_mustmatchers": {
        "artifact": "org.scalatest:scalatest-mustmatchers_3:3.2.19",
        "sha256": "837f76b73ff299fb6748ba0aff4eb7c9d9c00252741ad2bc15af3998d2e0558c",
        "srcjar_sha256": "699bbffcafb430285f72aec43d700b92a076ea6a322cf59d12d132381dcdbf6e",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_matchers_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_propspec": {
        "artifact": "org.scalatest:scalatest-propspec_3:3.2.19",
        "sha256": "6b033e73f3a53717a32a0d4d35ae2021a0afe8a028c42da62fb937932934bce3",
        "srcjar_sha256": "304fb62b45deb001c8bfd8cf26603fb7362e585980bc2b806219674bce97ecd5",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_refspec": {
        "artifact": "org.scalatest:scalatest-refspec_3:3.2.19",
        "sha256": "827b78a65c25a1dc4af747a7711e24c785fae92c39600fd357a7d486fcce2e7a",
        "srcjar_sha256": "c1886564cfd390cadf8b0dff85bef4c14a71c54a77fde660cebfa5c36fcbd80c",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_shouldmatchers": {
        "artifact": "org.scalatest:scalatest-shouldmatchers_3:3.2.19",
        "sha256": "76ddce37f710ea96bdb3eebcb4bb0a0125fc70fb2ebaa7cc74c9bd28284b6a23",
        "srcjar_sha256": "04e7e9601964516aa2d896574dac12b55fe96385e38f6fe80cb3514fcd9c82ba",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_matchers_core",
        ],
    },
    "io_bazel_rules_scala_scalatest_wordspec": {
        "artifact": "org.scalatest:scalatest-wordspec_3:3.2.19",
        "sha256": "c6acce0958b086cb857c4da6107f903b6166a46dfa251f54d3a0869212e229c7",
        "srcjar_sha256": "7276bb382a85b38d8870da1dad80a98384c7da2a5ecc149d21101151e2e5ed2c",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scalatest_core",
        ],
    },
    "io_bazel_rules_scala_scopt": {
        "artifact": "com.github.scopt:scopt_2.13:4.0.0-RC2",
        "sha256": "07c1937cba53f7509d2ac62a0fc375943a3e0fef346625414c15d41b5a6cfb34",
    },
    "io_bazel_rules_scala_scrooge_core": {
        "artifact": "com.twitter:scrooge-core_2.13:21.2.0",
        "sha256": "a93f179b96e13bd172e5164c587a3645122f45f6d6370304e06d52e2ab0e456f",
    },
    "io_bazel_rules_scala_scrooge_generator": {
        "artifact": "com.twitter:scrooge-generator_2.13:21.2.0",
        "sha256": "1293391da7df25497cad7c56cf8ecaeb672496a548d144d7a2a1cfcf748bed6c",
        "runtime_deps": [
            "@io_bazel_rules_scala_guava",
            "@io_bazel_rules_scala_mustache",
            "@io_bazel_rules_scala_scopt",
        ],
    },
    "io_bazel_rules_scala_util_core": {
        "artifact": "com.twitter:util-core_2.13:21.2.0",
        "sha256": "da8e149b8f0646316787b29f6e254250da10b4b31d9a96c32e42f613574678cd",
    },
    "io_bazel_rules_scala_util_logging": {
        "artifact": "com.twitter:util-logging_2.13:21.2.0",
        "sha256": "90bd8318329907dcf7e161287473e27272b38ee6857e9d56ee8a1958608cc49d",
    },
    "io_github_java_diff_utils_java_diff_utils": {
        "artifact": "io.github.java-diff-utils:java-diff-utils:4.16",
        "sha256": "620403030d676a4a27f780a3acec7438dee1b1651a1c804fa6bb11bb07399a6f",
        "srcjar_sha256": "1307a36819f8dac34187402947e2a9e850b9e7ce95dd5044524e4860c3378ab0",
    },
    "libthrift": {
        "artifact": "org.apache.thrift:libthrift:0.8.0",
        "sha256": "adea029247c3f16e55e29c1708b897812fd1fe335ac55fe3903e5d2f428ef4b3",
    },
    "net_java_dev_jna_jna": {
        "artifact": "net.java.dev.jna:jna:5.17.0",
        "sha256": "b3a9408e7c51e08ef0e3bfcc08f443f6ec0f6191ba8cd7c18d53d2b22e5bdbc0",
        "srcjar_sha256": "1e8dd4205deab6eb9d6045ad9e69a8754fc21029d56ede1dcd9f22a5e06571a7",
    },
    "nl_big_o_liqp": {
        "artifact": "nl.big-o:liqp:0.8.2",
        "sha256": "a948c26558e31fb445b5f1a2561c4518136a5d74046e4ab12bfb6010f6b0cc5b",
        "srcjar_sha256": "c3d1225f1ed152b979e9d43c76b8421abbc7fbc424d1b57286c3040e8ede59ac",
        "deps": [
            "@com_fasterxml_jackson_core_jackson_annotations",
            "@com_fasterxml_jackson_core_jackson_core",
            "@com_fasterxml_jackson_core_jackson_databind",
            "@com_fasterxml_jackson_datatype_jackson_datatype_jsr310",
            "@org_antlr_antlr4_runtime",
            "@org_jsoup_jsoup",
            "@ua_co_k_strftime4j",
        ],
    },
    "org_antlr_antlr4_runtime": {
        "artifact": "org.antlr:antlr4-runtime:4.7.2",
        "sha256": "4c518b87d4bdff8b44cd8cbc1af816e944b62a3fe5b80b781501cf1f4759bbc4",
        "srcjar_sha256": "6290b44cc5abaae2d747c966704e80cdfd742b4e2e0c8f9597f84a550e0d7f47",
    },
    "org_checkerframework_checker_qual": {
        "artifact": "org.checkerframework:checker-qual:3.43.0",
        "sha256": "3fbc2e98f05854c3df16df9abaa955b91b15b3ecac33623208ed6424640ef0f6",
    },
    "org_codehaus_mojo_animal_sniffer_annotations": {
        "artifact": "org.codehaus.mojo:animal-sniffer-annotations:1.28",
        "sha256": "9f13635596a6f8bd12f5557c3c88e0bb4ab15c314ed1c816f9172dae5897f917",
        "srcjar_sha256": "35347775e170c548c0b934c9a14f3c9fab04ac98998b4d3fa091ede7a3027142",
    },
    "org_jline_jline": {
        "artifact": "org.jline:jline:jar:jdk8:3.30.6",
        "sha256": "beb0039b0ebd18b68240082715ba57cec1b85e43e667758df4a9c34e4f9dd0a3",
        "srcjar_sha256": "19ddde85f755e73bcae0f9d542e5b8207cb9472f6e11367fde1bf4eda3ea04ae",
    },
    "org_jline_jline_native": {
        "artifact": "org.jline:jline-native:3.30.6",
        "sha256": "43c36f0934545a9549fb3c8ff3afa361c320efe1c94759ecd09b340648397c80",
        "srcjar_sha256": "a0bcb1cc9bb3a9902ee4a6b1f7a16cac06734e7b44b6d7b85ba6b92693b67008",
    },
    "org_jline_jline_reader": {
        "artifact": "org.jline:jline-reader:3.30.6",
        "sha256": "065ca5599713a8bf80fb11b24401ebe5be92816cda0fa9b73450d767a86dd07f",
        "srcjar_sha256": "8c923f814f3fdffd432d42c4e2aa320c353d5fdfc39e0b0dd4754587e592fad2",
        "deps": [
            "@org_jline_jline_terminal",
        ],
    },
    "org_jline_jline_terminal": {
        "artifact": "org.jline:jline-terminal:3.30.6",
        "sha256": "9a8dfde8a25b0a9687cf11e0dd4a128665e831f14f9ced85ffc284d3adbad374",
        "srcjar_sha256": "5d52ad88f8b83c7e82f72c6d66795cbd9f605aa48b40c2d475e597af2c5d73ef",
        "deps": [
            "@org_jline_jline_native",
        ],
    },
    "org_jline_jline_terminal_jna": {
        "artifact": "org.jline:jline-terminal-jna:3.30.6",
        "sha256": "0104b9ae3fc3ac12b6810c31587a9c3c2a6a384cd42d4fcfed166e65c21f59f9",
        "srcjar_sha256": "e179977744b8b84c9d5812bbdbc40e1f27fd781171c7b6d6e7fadc0c3f356904",
        "deps": [
            "@net_java_dev_jna_jna",
            "@org_jline_jline_terminal",
        ],
    },
    "org_jline_jline_terminal_jni": {
        "artifact": "org.jline:jline-terminal-jni:3.30.6",
        "sha256": "f42a21ac1121e253673a377aafec24330d8b646d831e1e02ac856c16a92de95e",
        "srcjar_sha256": "c778016c9fb60e726eb50c28530195db222f25983c4c369d7de15eaa0a704e73",
        "deps": [
            "@org_jline_jline_native",
            "@org_jline_jline_terminal",
        ],
    },
    "org_jsoup_jsoup": {
        "artifact": "org.jsoup:jsoup:1.14.3",
        "sha256": "92af19ec57cc77637db4490f0f5011f0444d353209ce36083bac428f9b81a39c",
        "srcjar_sha256": "8a8120654188ccb1a10ca7b84d2be13340cb7500743b257896193c192a2ed8e3",
    },
    "org_jspecify_jspecify": {
        "artifact": "org.jspecify:jspecify:1.0.1",
        "sha256": "070d75f261fe4c5b8202508366715f7f2d4660f88c8ef7e6d3575e48c9683b66",
        "srcjar_sha256": "230c491aac6d2a2b7e66b68d4331b1d2626f1bf3a372c33bbe2b077297e46c45",
    },
    "org_nibor_autolink_autolink": {
        "artifact": "org.nibor.autolink:autolink:0.6.0",
        "sha256": "a80be030f6386f18111cad9161c0b6983157352a1b59a59e6002172f0d321c04",
        "srcjar_sha256": "26d6fba888c9e332f6357773ef0500a7552c2453779a7d3e5d163e079546d8a8",
    },
    "org_scala_lang_modules_scala_collection_compat": {
        "artifact": "org.scala-lang.modules:scala-collection-compat_2.13:2.14.0",
        "sha256": "95986ac32df70c9ebdd96edfb276cdc038deedbe600177a45f6584022f34a13f",
        "srcjar_sha256": "56672b16b5573d4c91e66ae6682ab3ef6d0ff4335ebffc4fdfe408bb4117b409",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "org_scala_lang_scalap": {
        "artifact": "org.scala-lang:scalap:2.13.18",
        "sha256": "278216a595f34d0cfb78ae710cb487f31d468fa5e883ffae8af0947b6f67c517",
        "srcjar_sha256": "c166028ba4a31b8ca9423389e1c5b2ca7d870695e217e7f1299507e3a4bb02c9",
        "deps": [
            "@io_bazel_rules_scala_scala_compiler_2",
        ],
    },
    "org_scala_sbt_compiler_interface": {
        "artifact": "org.scala-sbt:compiler-interface:1.12.0",
        "sha256": "92f487a505eafdd0a033e4ff4f38a81509a655c76257c64e6808dd873cc145c3",
        "srcjar_sha256": "6e59d8fd35f900e2f96c2e3defe0c55c0a3577dde712a0912ffd1e7eae2fbaf0",
        "deps": [
            "@org_scala_sbt_util_interface",
        ],
    },
    "org_scala_sbt_util_interface": {
        "artifact": "org.scala-sbt:util-interface:1.12.4",
        "sha256": "cd6916d1e622c3e662bf58d739babae022a582ec48107f5fb84b25cc56b0c3dc",
        "srcjar_sha256": "293a0e9dd418801e9dfa90d1f65d88fe0063fa2d8dc477b50aa9e5b3b68a70f4",
    },
    "org_scalameta_common": {
        "artifact": "org.scalameta:common_2.13:4.15.0",
        "sha256": "530eaeeeebf8caf0183526fac90ca6691384840c02b390c373f685c9cf6a3a1c",
        "srcjar_sha256": "7fb15ab14147774bad75f8e044ff757655737e32e76f16658fa4b9b32ab65418",
        "deps": [
            "@com_lihaoyi_sourcecode",
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "org_scalameta_fastparse": {
        "artifact": "org.scalameta:fastparse-v2_2.13:2.3.1",
        "sha256": "8fca8597ad6d7c13c48009ee13bbe80c176b08ab12e68af54a50f7f69d8447c5",
        "deps": [
            "@com_lihaoyi_geny",
            "@com_lihaoyi_sourcecode",
        ],
    },
    "org_scalameta_fastparse_utils": {
        "artifact": "org.scalameta:fastparse-utils_2.13:1.0.1",
        "sha256": "9d650543903836684a808bb4c5ff775a4cae4b38c3a47ce946b572237fde340f",
        "deps": [
            "@com_lihaoyi_sourcecode",
            "@io_bazel_rules_scala_scala_library",
        ],
    },
    "org_scalameta_io": {
        "artifact": "org.scalameta:io_2.13:4.15.0",
        "sha256": "b218f83d291d7860789dbc19998a70ff51ab8519d077c7dea66a3bb369cde8f3",
        "srcjar_sha256": "9078cf60f01f8f226d6f098f59354f7e118e4aba15e78e7f45a4fa90177bc468",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "org_scalameta_mdoc_parser": {
        "artifact": "org.scalameta:mdoc-parser_2.13:2.8.2",
        "sha256": "d4123f01f875810f43379819527d1dc310a33b91fdcb48a423a760f21cd8aa05",
        "srcjar_sha256": "62bcd8509f7e0fc9e148c7668f86765c02e27c87acedf077306e1ff86789c32b",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "org_scalameta_metaconfig_core": {
        "artifact": "org.scalameta:metaconfig-core_2.13:0.18.2",
        "sha256": "a7c38a68fb2d215e68842828255359b4ab36ca3a9c4b0652a736cee094ee500d",
        "srcjar_sha256": "b968cd04a80098a6e308e522733b984e7529c0b5d107a89e9641236f469a5630",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@io_bazel_rules_scala_scala_reflect_2",
            "@org_scala_lang_modules_scala_collection_compat",
            "@org_scalameta_metaconfig_pprint",
            "@org_typelevel_paiges_core",
        ],
    },
    "org_scalameta_metaconfig_pprint": {
        "artifact": "org.scalameta:metaconfig-pprint_2.13:0.18.2",
        "sha256": "2d8b1615d92684e5bb8b3bece69dfe6ed81508403b025ee8bcb43b856ad83674",
        "srcjar_sha256": "498254a90b97ff04a4d23a17486194ab3d49fb378ecb3d2eefa9a7691951035f",
        "deps": [
            "@com_lihaoyi_fansi",
            "@io_bazel_rules_scala_scala_compiler_2",
            "@io_bazel_rules_scala_scala_library_2",
            "@io_bazel_rules_scala_scala_reflect_2",
        ],
    },
    "org_scalameta_metaconfig_typesafe_config": {
        "artifact": "org.scalameta:metaconfig-typesafe-config_2.13:0.18.2",
        "sha256": "66279b219190fbe52899c120c231a63a562e2ca7b67e69cc78a79ce58da57cd0",
        "srcjar_sha256": "f769fafc6a7158a2dda3d3c69742f4a0b209affc278c011872a95230295ee485",
        "deps": [
            "@com_typesafe_config",
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scalameta_metaconfig_core",
        ],
    },
    "org_scalameta_parsers": {
        "artifact": "org.scalameta:parsers_2.13:4.15.0",
        "sha256": "f6a295241a5aea7412f41d8fb4f28e40d88b7748bcf91684ec36827c0ccce84e",
        "srcjar_sha256": "b2053e1f57aced06d167be5e2de71695c2bd9c2b0337293b7aa27731f3d829e3",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scalameta_trees",
        ],
    },
    "org_scalameta_scalafmt_config": {
        "artifact": "org.scalameta:scalafmt-config_2.13:3.10.7",
        "sha256": "77ffba85d2a674bb1cd8574a6433407aa63ba045ef5c3b07904f110d3e269a2c",
        "srcjar_sha256": "78e1cc11f7d9557d526151219f33c3f7042f207ce30bd4bf8122cbe574663dc4",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scalameta_metaconfig_core",
            "@org_scalameta_metaconfig_typesafe_config",
        ],
    },
    "org_scalameta_scalafmt_core": {
        "artifact": "org.scalameta:scalafmt-core_2.13:3.10.7",
        "sha256": "0be2991c2e0cbb454404eee062fa32c356b48361b0541b2cd3e5fbeed57a9d8f",
        "srcjar_sha256": "ca79bccf0b22578b0790d23de49c9e5ea242a386cc93e33509b2abf29d2767b4",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scalameta_mdoc_parser",
            "@org_scalameta_scalafmt_config",
            "@org_scalameta_scalafmt_macros",
            "@org_scalameta_scalafmt_sysops",
        ],
    },
    "org_scalameta_scalafmt_macros": {
        "artifact": "org.scalameta:scalafmt-macros_2.13:3.10.7",
        "sha256": "54cee00115b7d9e17706f839a68e3cc3530a31326bb189e82f17e62fa964d862",
        "srcjar_sha256": "e27cbf49845418c9f4d1dd94902ab23b6d58dbe9955ec6c3865b8bb631bf5f81",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@io_bazel_rules_scala_scala_reflect_2",
            "@org_scalameta_scalameta",
        ],
    },
    "org_scalameta_scalafmt_sysops": {
        "artifact": "org.scalameta:scalafmt-sysops_2.13:3.10.7",
        "sha256": "eb82049ecf849da04e7296669b4a8c2cdde82288b2e16b3973be5a346015264a",
        "srcjar_sha256": "b26086902e63fb49e89fedd38c15605bbe75ac60f0d26541b7719563bc35c80e",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "org_scalameta_scalameta": {
        "artifact": "org.scalameta:scalameta_2.13:4.15.0",
        "sha256": "b3e3d85d87a3ccae0136ce056c9f3ab3bab35c350f70a4227c8f382df5cb5957",
        "srcjar_sha256": "6fc8c041be1923dc147d103d32b627d5e02dbc89580447c0c129912406b8855d",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scalameta_parsers",
        ],
    },
    "org_scalameta_trees": {
        "artifact": "org.scalameta:trees_2.13:4.15.0",
        "sha256": "a5374fc65313e5e6bf3abef2d6ed7365ef205e088ac52fd3a02451a030e3719d",
        "srcjar_sha256": "0516430e32571fc374818ec005e0c4f40dae46ed41e54b95345c636ae7f5a8cd",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scalameta_common",
            "@org_scalameta_io",
        ],
    },
    "org_typelevel_paiges_core": {
        "artifact": "org.typelevel:paiges-core_2.13:0.4.4",
        "sha256": "ffbd59d3648e71c5b8f4474a54121fb3512707e7901245831669aa9e85f3bbf0",
        "srcjar_sha256": "6eb5088d030c407040531668fe32ff87d0ec3313751228fdb261da8554c12784",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "org_yaml_snakeyaml": {
        "artifact": "org.yaml:snakeyaml:1.30",
        "sha256": "f43a4e40a946b8cdfd0321bc1c9a839bc3f119c57e4ca84fb87c367f51c8b2b3",
        "srcjar_sha256": "042794985f01ed193e126d2bb912b4d098c125f3a81258e886157153be3b558a",
    },
    "scala_proto_rules_disruptor": {
        "artifact": "com.lmax:disruptor:3.4.2",
        "sha256": "f412ecbb235c2460b45e63584109723dea8d94b819c78c9bfc38f50cba8546c0",
    },
    "scala_proto_rules_grpc_api": {
        "artifact": "io.grpc:grpc-api:1.86.0",
        "sha256": "3e048f3dc30deafb3e0439c6fdcedd52147aa410085d34284200a2f561938817",
        "srcjar_sha256": "74b8aa4cdb64145816918acb1448ecf0b22b6c1a649ead0999f65b9b8d47f2de",
        "deps": [
            "@com_google_code_findbugs_jsr305",
            "@com_google_errorprone_error_prone_annotations",
            "@io_bazel_rules_scala_guava",
        ],
    },
    "scala_proto_rules_grpc_context": {
        "artifact": "io.grpc:grpc-context:1.86.0",
        "sha256": "449dbd2f312f278cc0f75f46a7621f51de0f56f7fe6808453083f19df9830906",
        "srcjar_sha256": "b95f635399c70136e7fe6d3c1bf07fd6a77287599dcbc890592d9c3fb398060d",
        "deps": [
            "@scala_proto_rules_grpc_api",
        ],
    },
    "scala_proto_rules_grpc_core": {
        "artifact": "io.grpc:grpc-core:1.86.0",
        "sha256": "52ae254adab51964b8b9493bdfdc89355c5459a04e63d3a4b7f964f31b74064f",
        "srcjar_sha256": "d6c413bd60fee21cac7606bcc68f66e0cc415f03b56aa1b41af64dc066c441a9",
        "deps": [
            "@com_google_android_annotations",
            "@com_google_code_gson_gson",
            "@com_google_errorprone_error_prone_annotations",
            "@io_bazel_rules_scala_guava",
            "@org_codehaus_mojo_animal_sniffer_annotations",
            "@scala_proto_rules_grpc_api",
            "@scala_proto_rules_grpc_context",
            "@scala_proto_rules_perfmark_api",
        ],
    },
    "scala_proto_rules_grpc_netty": {
        "artifact": "io.grpc:grpc-netty:1.86.0",
        "sha256": "eea254167d154640435866ac6607901179dc7594ba735565cc8a87a70d68da92",
        "srcjar_sha256": "dec0ab32b8b3ca7f99f137cac65dca191f1af6daa3c28769b39790170fdafee8",
        "deps": [
            "@com_google_errorprone_error_prone_annotations",
            "@io_bazel_rules_scala_guava",
            "@org_codehaus_mojo_animal_sniffer_annotations",
            "@scala_proto_rules_grpc_api",
            "@scala_proto_rules_grpc_core",
            "@scala_proto_rules_grpc_util",
            "@scala_proto_rules_netty_codec_http2",
            "@scala_proto_rules_netty_handler_proxy",
            "@scala_proto_rules_netty_transport_native_unix_common",
            "@scala_proto_rules_perfmark_api",
        ],
    },
    "scala_proto_rules_grpc_protobuf": {
        "artifact": "io.grpc:grpc-protobuf:1.86.0",
        "sha256": "ae40df2c07a21df6d0a89620fe2e1956bf7054b3778bd67c45d0a32089703d4e",
        "srcjar_sha256": "5e0102827e38afe9e5f197cde55be12cb6641124c80d3d23811bae562dfcb60b",
        "deps": [
            "@com_google_code_findbugs_jsr305",
            "@com_google_protobuf_protobuf_java",
            "@io_bazel_rules_scala_guava",
            "@scala_proto_rules_grpc_api",
            "@scala_proto_rules_grpc_protobuf_lite",
            "@scala_proto_rules_proto_google_common_protos",
        ],
    },
    "scala_proto_rules_grpc_protobuf_lite": {
        "artifact": "io.grpc:grpc-protobuf-lite:1.86.0",
        "sha256": "cb88d44187f2cdddccf590953b4cc132342fd61e42e48722061b251e61ad033d",
        "srcjar_sha256": "069a77cb756f9661f82932b74f9ece9d2bf23af60eac7429bffd3e5b57f0191b",
        "deps": [
            "@com_google_code_findbugs_jsr305",
            "@io_bazel_rules_scala_guava",
            "@scala_proto_rules_grpc_api",
        ],
    },
    "scala_proto_rules_grpc_stub": {
        "artifact": "io.grpc:grpc-stub:1.86.0",
        "sha256": "ff4a45fa9bfbedf9f5cda3a2e9834d4da5ed32fc9ed003cc0823d69cd00a65f4",
        "srcjar_sha256": "916ed530b60c122484a59ec6458732a5b771a3c3d74c31b94305d83a603161f7",
        "deps": [
            "@com_google_errorprone_error_prone_annotations",
            "@io_bazel_rules_scala_guava",
            "@org_codehaus_mojo_animal_sniffer_annotations",
            "@scala_proto_rules_grpc_api",
        ],
    },
    "scala_proto_rules_grpc_util": {
        "artifact": "io.grpc:grpc-util:1.86.0",
        "sha256": "22dc43b43ed5d51e8ae22bfd363c00c8931486026285c50d66ee0531154dedf1",
        "srcjar_sha256": "fda53936c9a0909aeca1bdae00ffe7382d2179eb5af2174974929c5ee23b689d",
        "deps": [
            "@io_bazel_rules_scala_guava",
            "@org_codehaus_mojo_animal_sniffer_annotations",
            "@scala_proto_rules_grpc_api",
            "@scala_proto_rules_grpc_core",
        ],
    },
    "scala_proto_rules_instrumentation_api": {
        "artifact": "com.google.instrumentation:instrumentation-api:0.3.0",
        "sha256": "671f7147487877f606af2c7e39399c8d178c492982827305d3b1c7f5b04f1145",
    },
    "scala_proto_rules_netty_buffer": {
        "artifact": "io.netty:netty-buffer:4.2.17.Final",
        "sha256": "0d249178ec0204b35a6ad3e5ac8a6c2ecb3eb496c6cdae40b8eca4fa3cb6a0c7",
        "srcjar_sha256": "9028d0c6be13d77d4520e8bfd812a85242886a31901242954cdb5381a2e25768",
        "deps": [
            "@scala_proto_rules_netty_common",
        ],
    },
    "scala_proto_rules_netty_codec_base": {
        "artifact": "io.netty:netty-codec-base:4.2.17.Final",
        "sha256": "3b92bc3b7d231fa6f4889b2b9281cae6b634428b8121fb1b9b5fccba1543d352",
        "srcjar_sha256": "6ceeb96652e02933159e23de5d86b84d82353f3492c2e56e45a5707f006d1453",
        "deps": [
            "@scala_proto_rules_netty_buffer",
            "@scala_proto_rules_netty_common",
            "@scala_proto_rules_netty_transport",
        ],
    },
    "scala_proto_rules_netty_codec_compression": {
        "artifact": "io.netty:netty-codec-compression:4.2.17.Final",
        "sha256": "425b287a1f36986a5c8edd76379a49decdf99d284f3454f3fa607a073bfb2c18",
        "srcjar_sha256": "ba92c60e168243ca415b7221c6b83754f77d654e719a2368bfd059d92fb9ac4c",
        "deps": [
            "@scala_proto_rules_netty_buffer",
            "@scala_proto_rules_netty_codec_base",
            "@scala_proto_rules_netty_common",
            "@scala_proto_rules_netty_transport",
        ],
    },
    "scala_proto_rules_netty_codec_http": {
        "artifact": "io.netty:netty-codec-http:4.2.17.Final",
        "sha256": "a5bde91ac82ab90579df6559c0bd7ea6ae37460e3f18116ab4122194283b3669",
        "srcjar_sha256": "741db7d729dedf51a6a98f577fedaf658001a74940d215028a9b6671d4eb3cf5",
        "deps": [
            "@scala_proto_rules_netty_buffer",
            "@scala_proto_rules_netty_codec_base",
            "@scala_proto_rules_netty_codec_compression",
            "@scala_proto_rules_netty_common",
            "@scala_proto_rules_netty_handler",
            "@scala_proto_rules_netty_transport",
        ],
    },
    "scala_proto_rules_netty_codec_http2": {
        "artifact": "io.netty:netty-codec-http2:4.2.17.Final",
        "sha256": "450af97424cf58d2d72ad4d476d9e290f2fdf69fa181c289a6e6dd176bb86a7b",
        "srcjar_sha256": "c1ccc67b32aab6e26c7cca2162d4f5b37d7e6c8512ace31e7b16885d343a5b44",
        "deps": [
            "@scala_proto_rules_netty_buffer",
            "@scala_proto_rules_netty_codec_base",
            "@scala_proto_rules_netty_codec_http",
            "@scala_proto_rules_netty_common",
            "@scala_proto_rules_netty_handler",
            "@scala_proto_rules_netty_transport",
        ],
    },
    "scala_proto_rules_netty_codec_socks": {
        "artifact": "io.netty:netty-codec-socks:4.2.17.Final",
        "sha256": "6b5760cc512cee1f7515e25010892471f3995045f84cd6c1d1b6e6cee534733c",
        "srcjar_sha256": "9588c937dd4d45924366b8b3cc26d5b2fefd28d3c99a1dfd22f246d37f0ba755",
        "deps": [
            "@scala_proto_rules_netty_buffer",
            "@scala_proto_rules_netty_codec_base",
            "@scala_proto_rules_netty_common",
            "@scala_proto_rules_netty_transport",
        ],
    },
    "scala_proto_rules_netty_common": {
        "artifact": "io.netty:netty-common:4.2.17.Final",
        "sha256": "502aae2a6680e9bca3558a3fa098f06dc4d87340b8b714e925a6d690871c092a",
        "srcjar_sha256": "1031986cface34d2b85c956358e30930633e2be8dbccc0082786c88fb7fa6f1d",
    },
    "scala_proto_rules_netty_handler": {
        "artifact": "io.netty:netty-handler:4.2.17.Final",
        "sha256": "4df11c7520b556c5e2c84b939182699d48fcbb09e97a6bb5e1c0b6835227d126",
        "srcjar_sha256": "aef5ab6dff6ab194ba950a07a32d0e301adab0e3323994e5a7d52b575089ac9d",
        "deps": [
            "@scala_proto_rules_netty_buffer",
            "@scala_proto_rules_netty_codec_base",
            "@scala_proto_rules_netty_common",
            "@scala_proto_rules_netty_resolver",
            "@scala_proto_rules_netty_transport",
            "@scala_proto_rules_netty_transport_native_unix_common",
        ],
    },
    "scala_proto_rules_netty_handler_proxy": {
        "artifact": "io.netty:netty-handler-proxy:4.2.17.Final",
        "sha256": "94089bea6ba6f3248725f2bf233aa2bc70ac1547c21b9bdfc7548f710a845aa0",
        "srcjar_sha256": "4f75431f2002496392f6d41bab00789233e098a49e4d2e8ad05d44149c71e84f",
        "deps": [
            "@scala_proto_rules_netty_buffer",
            "@scala_proto_rules_netty_codec_base",
            "@scala_proto_rules_netty_codec_http",
            "@scala_proto_rules_netty_codec_socks",
            "@scala_proto_rules_netty_common",
            "@scala_proto_rules_netty_handler",
            "@scala_proto_rules_netty_transport",
        ],
    },
    "scala_proto_rules_netty_resolver": {
        "artifact": "io.netty:netty-resolver:4.2.17.Final",
        "sha256": "7a4b599b9c0c29a505d3b7311f142df883fb27d0f67495a7cbaf533b0e456623",
        "srcjar_sha256": "4664feb4826b7e7a64ac31c1478b2353956e6f008782242efbf0617f93afc53c",
        "deps": [
            "@scala_proto_rules_netty_common",
        ],
    },
    "scala_proto_rules_netty_transport": {
        "artifact": "io.netty:netty-transport:4.2.17.Final",
        "sha256": "d2409ce3a735cbab4188d0ea5d82abed823a6a07a8389f49af4a9e1243a562bc",
        "srcjar_sha256": "df26e134f607686089a07679f8265316dc9c87e6c1d70608473a8c098a6ecbbe",
        "deps": [
            "@scala_proto_rules_netty_buffer",
            "@scala_proto_rules_netty_common",
            "@scala_proto_rules_netty_resolver",
        ],
    },
    "scala_proto_rules_netty_transport_native_unix_common": {
        "artifact": "io.netty:netty-transport-native-unix-common:4.2.17.Final",
        "sha256": "e01aa467b9104de54a57c08c290f70b22e53ec97cf5583c87c112170ef5832cc",
        "srcjar_sha256": "f2d2503822aeea34087bdf7a817b266f3604bee2e61c9cf5dcbefe50a9a5689c",
        "deps": [
            "@scala_proto_rules_netty_buffer",
            "@scala_proto_rules_netty_common",
            "@scala_proto_rules_netty_transport",
        ],
    },
    "scala_proto_rules_opencensus_api": {
        "artifact": "io.opencensus:opencensus-api:0.22.1",
        "sha256": "62a0503ee81856ba66e3cde65dee3132facb723a4fa5191609c84ce4cad36127",
    },
    "scala_proto_rules_opencensus_contrib_grpc_metrics": {
        "artifact": "io.opencensus:opencensus-contrib-grpc-metrics:0.22.1",
        "sha256": "3f6f4d5bd332c516282583a01a7c940702608a49ed6e62eb87ef3b1d320d144b",
    },
    "scala_proto_rules_opencensus_impl": {
        "artifact": "io.opencensus:opencensus-impl:0.22.1",
        "sha256": "9e8b209da08d1f5db2b355e781b9b969b2e0dab934cc806e33f1ab3baed4f25a",
    },
    "scala_proto_rules_opencensus_impl_core": {
        "artifact": "io.opencensus:opencensus-impl-core:0.22.1",
        "sha256": "04607d100e34bacdb38f93c571c5b7c642a1a6d873191e25d49899668514db68",
    },
    "scala_proto_rules_perfmark_api": {
        "artifact": "io.perfmark:perfmark-api:0.27.0",
        "sha256": "c7b478503ec524e55df19b424d46d27c8a68aeb801664fadd4f069b71f52d0f6",
        "srcjar_sha256": "311551ab29cf51e5a8abee6a019e88dee47d1ea71deb9fcd3649db9c51b237bc",
    },
    "scala_proto_rules_proto_google_common_protos": {
        "artifact": "com.google.api.grpc:proto-google-common-protos:2.66.0",
        "sha256": "e50c79240ba7391bf860fb2661fe6354d25a42cba69ca4a30bcf4e3117368588",
        "srcjar_sha256": "2a54e6a470bf07d66b0774fff57ac5c91f080c8e300eae78a8294b298bceb08f",
        "deps": [
            "@com_google_protobuf_protobuf_java",
        ],
    },
    "scala_proto_rules_scalapb_compilerplugin": {
        "artifact": "com.thesamet.scalapb:compilerplugin_2.13:1.0.0",
        "sha256": "fe54d852ef250510d647fe213ee34c8da814642e9174bb91329f613f1a03216c",
        "srcjar_sha256": "542f20912045f9e9264bdb7d8699f203baa75d449d3a5322eefef25afb0eb1c5",
        "deps": [
            "@com_google_protobuf_protobuf_java",
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scala_lang_modules_scala_collection_compat",
            "@scala_proto_rules_scalapb_protoc_gen",
        ],
    },
    "scala_proto_rules_scalapb_lenses": {
        "artifact": "com.thesamet.scalapb:lenses_2.13:1.0.0",
        "sha256": "eb446159c3a7f7a8fc90b493c32cd6d44a044ffb0c6aea2db6f7b159bb6f0288",
        "srcjar_sha256": "5376b9b2318505f4a47808451b23a4e85c5b0400f4c4ac2e3f7dd86d81721676",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scala_lang_modules_scala_collection_compat",
        ],
    },
    "scala_proto_rules_scalapb_protoc_bridge": {
        "artifact": "com.thesamet.scalapb:protoc-bridge_2.13:0.10.0",
        "sha256": "6d1ca2f47280a4c7997ac395bf5bbf5a1ae0fcdbe7caf091ef7b4d4aed50ec9f",
        "srcjar_sha256": "ec722a321524b872e2db80289920e9e55178bc81926ff3ff5ad31ec75dfc820e",
        "deps": [
            "@dev_dirs_directories",
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "scala_proto_rules_scalapb_protoc_gen": {
        "artifact": "com.thesamet.scalapb:protoc-gen_2.13:0.10.0",
        "sha256": "9046a34872d755c5b9fadb11166dcc62f2b2e1032fdbcce0bfc679870aa4b9a3",
        "srcjar_sha256": "10f810921e9736831cefff9c0c44651ff83691a94a1418076e633905d5057bb7",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@scala_proto_rules_scalapb_protoc_bridge",
        ],
    },
    "scala_proto_rules_scalapb_runtime": {
        "artifact": "com.thesamet.scalapb:scalapb-runtime_2.13:1.0.0",
        "sha256": "fe6f3236b84461e3d9ea4b1f704fc9f75bd3ccc2a3267cc5b6693a0590551b8c",
        "srcjar_sha256": "2dee053aae6c705e11bc605ce1cd2913cfdf2b11b825fdb8609d2e36003ea6ec",
        "deps": [
            "@com_google_protobuf_protobuf_java",
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scala_lang_modules_scala_collection_compat",
            "@scala_proto_rules_scalapb_lenses",
        ],
    },
    "scala_proto_rules_scalapb_runtime_grpc": {
        "artifact": "com.thesamet.scalapb:scalapb-runtime-grpc_2.13:1.0.0",
        "sha256": "9f1d283ae8f496db7aed5e2ca679b8fb64cdf26775c09f15364eb6d8fabf338a",
        "srcjar_sha256": "21b52e712b14435829ef121c91eac7003a8e35a8c57037027b413566ac039a63",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
            "@org_scala_lang_modules_scala_collection_compat",
            "@scala_proto_rules_grpc_protobuf",
            "@scala_proto_rules_grpc_stub",
            "@scala_proto_rules_scalapb_runtime",
        ],
    },
    "ua_co_k_strftime4j": {
        "artifact": "ua.co.k:strftime4j:1.0.5",
        "sha256": "8ee3be181a1d3871d2b14e1e145cbc48918abbbf3596268fdd4b3d7292b07fc9",
        "srcjar_sha256": "33a2cc43eee1c2c1c3a57e68783b5b93ca05041c1505e67799da43b0595e966c",
    },
}
