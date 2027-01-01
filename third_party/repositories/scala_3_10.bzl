"""Maven artifact repository metadata.

Mostly generated and updated by scripts/create_repository.py.
"""

scala_version = "3.10.1"

artifacts = {
    "com_fasterxml_jackson_core_jackson_annotations": {
        "artifact": "com.fasterxml.jackson.core:jackson-annotations:2.22",
        "sha256": "21ddb598807d3a51a876704eb979d9296e1c6a6f47ab1826ff88c6d6a127a2d0",
        "srcjar_sha256": "f5375c756ee3c585808f9937eb087d074743fd3f05f6aeff9b183cf19230c9f7",
    },
    "com_fasterxml_jackson_core_jackson_core": {
        "artifact": "com.fasterxml.jackson.core:jackson-core:2.13.4",
        "sha256": "4c2e043200edd9ee7ba6fc378bd5c17784a5bf2388e152d208068b51fd0839cf",
        "srcjar_sha256": "6abd09c8116e11fc2b51b577161208e6364b0aaf454bc7b2004bd981e32b4868",
    },
    "com_fasterxml_jackson_core_jackson_databind": {
        "artifact": "com.fasterxml.jackson.core:jackson-databind:2.13.4.2",
        "sha256": "ba1a368137f9b92f48dd07f299ff7a782a69487b853ef5578215426fcde8f08b",
        "srcjar_sha256": "200709b6228820c13f77d5627197b387c42d26ff15f7a737662f12e193e072b1",
        "deps": [
            "@com_fasterxml_jackson_core_jackson_annotations",
            "@com_fasterxml_jackson_core_jackson_core",
        ],
    },
    "com_fasterxml_jackson_datatype_jackson_datatype_jsr310": {
        "artifact": "com.fasterxml.jackson.datatype:jackson-datatype-jsr310:2.13.2",
        "sha256": "cf5034791afbbec5139d539c1a94194f172d52a516ad9c25aad5f235a937c747",
        "srcjar_sha256": "bd4af65370497f452bdac399c9d88f348a2fbae98d3c30a3854f85e3ad8fd85a",
        "deps": [
            "@com_fasterxml_jackson_core_jackson_annotations",
            "@com_fasterxml_jackson_core_jackson_core",
            "@com_fasterxml_jackson_core_jackson_databind",
        ],
    },
    "com_github_jnr_jffi_native": {
        "testonly": True,
        "artifact": "com.github.jnr:jffi:jar:native:1.2.17",
        "sha256": "4eb582bc99d96c8df92fc6f0f608fd123d278223982555ba16219bf8be9f75a9",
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
    "com_google_guava_guava_21_0": {
        "testonly": True,
        "artifact": "com.google.guava:guava:21.0",
        "sha256": "972139718abc8a4893fa78cba8cf7b2c903f35c97aaf44fa3031b0669948b480",
        "deps": [
            "@org_springframework_spring_core",
        ],
    },
    "com_google_guava_guava_21_0_with_file": {
        "testonly": True,
        "artifact": "com.google.guava:guava:21.0",
        "sha256": "972139718abc8a4893fa78cba8cf7b2c903f35c97aaf44fa3031b0669948b480",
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
    "com_twitter__scalding_date": {
        "testonly": True,
        "artifact": "com.twitter:scalding-date_2.13:0.17.0",
        "sha256": "973a7198121cc8dac9eeb3f325c93c497fe3b682f68ba56e34c1b210af7b15b4",
    },
    "com_typesafe_config": {
        "artifact": "com.typesafe:config:1.4.5",
        "sha256": "4a4b0affb22a9572409d3a6bde99ce3f2045c551cadc1ca7fe09690892c526c3",
        "srcjar_sha256": "4e17ad7d6a83922a9f1f7b65a33a2d33052a85314303d6f6e318ca3caf9c5d75",
    },
    "com_vladsch_flexmark_flexmark": {
        "artifact": "com.vladsch.flexmark:flexmark:0.64.8",
        "sha256": "3133878d108f0e1964d7d427f379a7433e1b71a45f9f3c1fab7ed0ac0301d3b0",
        "srcjar_sha256": "41740277308867e41377ef4f60331ebbe03ab7b2f49362de80d18c6b8798773a",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_ast",
            "@com_vladsch_flexmark_flexmark_util_builder",
            "@com_vladsch_flexmark_flexmark_util_collection",
            "@com_vladsch_flexmark_flexmark_util_data",
            "@com_vladsch_flexmark_flexmark_util_dependency",
            "@com_vladsch_flexmark_flexmark_util_format",
            "@com_vladsch_flexmark_flexmark_util_html",
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@com_vladsch_flexmark_flexmark_util_sequence",
            "@com_vladsch_flexmark_flexmark_util_visitor",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_anchorlink": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-anchorlink:0.64.8",
        "sha256": "36d6849df8548a71b0f87eb97d3690864b960a8e4979fedf865418c8903453a6",
        "srcjar_sha256": "617772031194b87f04fca825f45034597557bd26e82d3d2d4c7842d864ce0c91",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_autolink": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-autolink:0.64.8",
        "sha256": "4850d6f895ec3f2932635829d74ff9a2fb00918965bb91c000ab497d603e11b8",
        "srcjar_sha256": "44fd15f2753b803a82f9b02b9e88eacb7aa7a2ea9e6a6dd48f906aa93e1a30c7",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
            "@org_nibor_autolink_autolink",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_emoji": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-emoji:0.64.8",
        "sha256": "012d2db51463afd84702627e493fedce42eb7deb1bae309ddcefd181ab283cbe",
        "srcjar_sha256": "e01bdf91dfedc722fa5ee5989ac150871f27695145901721e6950ce80c7d448a",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_jira_converter",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_footnotes": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-footnotes:0.64.8",
        "sha256": "ae5244254e270ae6479803870fa791fe0ae12be242f72e47979412a8ae16df06",
        "srcjar_sha256": "e8fc55fd57cebb683b0886667f40029d23a4e1d2c6a5fabf70b692bfde8dc502",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_gfm_strikethrough": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-gfm-strikethrough:0.64.8",
        "sha256": "fc6cad026fbd036b3ffd0448264360a5f1b572756ef3427ff022715b7fc5f1c3",
        "srcjar_sha256": "e51a1672d372423aaad44bf0429d14dd062ca6982dd47ec45e0463bf513d54c2",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_gfm_tasklist": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-gfm-tasklist:0.64.8",
        "sha256": "c86754ba8f0ffe997fa448da2a6ab2cfdbea9b381884cfed6f74bf513b77f5a9",
        "srcjar_sha256": "db06db3c564d14044fa7365f7143cf5ca271671e94740b56831854a1abca25fb",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_ins": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-ins:0.64.8",
        "sha256": "5b61b83c31cb0bd3273cbf12aed3887b63b8bdc6dfa17b03ecf479cf1ce176bd",
        "srcjar_sha256": "8ee12a6e34044eaafb058798602c4bb2b46ab235a94f5e72482b0540e6cf6b60",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_superscript": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-superscript:0.64.8",
        "sha256": "457933324d1ca9f283bc15a1842777c6df0385f318fcceade4de41621395e402",
        "srcjar_sha256": "628711efc1998df2f5b2af310918be89e73f96f326bd884285ff73601f926485",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_tables": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-tables:0.64.8",
        "sha256": "cdf82d26e112e96ade7e370138aeb16920b7e2d411d20c6c15cb1acfacd1ef1f",
        "srcjar_sha256": "52c8e007ae8f1fe8179817061cb26e8d0bb4b610fa0c2d3cf3c4fcec2039544c",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_wikilink": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-wikilink:0.64.8",
        "sha256": "f32ef779eefb4c3b80d5bebf3c4b7ad7206fc46e083a5901cf51db7b4535ff79",
        "srcjar_sha256": "1725a70c052e3429231f8ef0a62127192c76a680df2aa5cdf2821728dc99ce6b",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_ext_yaml_front_matter": {
        "artifact": "com.vladsch.flexmark:flexmark-ext-yaml-front-matter:0.64.8",
        "sha256": "6c60b85db4cc851301c1a52d712dc0909c5d2da9bd17ebae4d97a3a03afe22ee",
        "srcjar_sha256": "b94144340803e5ccd4ccda01e0554edaca5e54030b8fd72cbbdb48d2c3ed8367",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_util",
        ],
    },
    "com_vladsch_flexmark_flexmark_jira_converter": {
        "artifact": "com.vladsch.flexmark:flexmark-jira-converter:0.64.8",
        "sha256": "ccc1c3a9659a104b75a53a2321e9c1d4cedb05acd867d4366d8b8e1647bd37dd",
        "srcjar_sha256": "227d96a52bc99cd04ebbcad779b10a7a672828f0103cca7814865ef62081079b",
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
        "artifact": "com.vladsch.flexmark:flexmark-util:0.64.8",
        "sha256": "1e24c891dac9532bb722be7122c7026fb47868c3de36c02400eed8e9ad535727",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_ast",
            "@com_vladsch_flexmark_flexmark_util_builder",
            "@com_vladsch_flexmark_flexmark_util_collection",
            "@com_vladsch_flexmark_flexmark_util_data",
            "@com_vladsch_flexmark_flexmark_util_dependency",
            "@com_vladsch_flexmark_flexmark_util_format",
            "@com_vladsch_flexmark_flexmark_util_html",
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@com_vladsch_flexmark_flexmark_util_options",
            "@com_vladsch_flexmark_flexmark_util_sequence",
            "@com_vladsch_flexmark_flexmark_util_visitor",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_ast": {
        "artifact": "com.vladsch.flexmark:flexmark-util-ast:0.64.8",
        "sha256": "a5342f644c6a5f37d502f225c3a0cb699c263621c82e720d9c08eba5a9f3b8d3",
        "srcjar_sha256": "4e36e21ec7a4ac9e976ae35a6c09544585c24f5fe7682178014e53f755aa3456",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_collection",
            "@com_vladsch_flexmark_flexmark_util_data",
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@com_vladsch_flexmark_flexmark_util_sequence",
            "@com_vladsch_flexmark_flexmark_util_visitor",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_builder": {
        "artifact": "com.vladsch.flexmark:flexmark-util-builder:0.64.8",
        "sha256": "afb9c88d9f652451e75f1ab069ad7ddd791d712eb211c51d8d2a83494240875d",
        "srcjar_sha256": "e1250a03bf9f478193094e25c8e8193d64a5290c8dfacd2322a8d277d90d03e9",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_data",
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_collection": {
        "artifact": "com.vladsch.flexmark:flexmark-util-collection:0.64.8",
        "sha256": "031ff01408d0f54c6235db18d451dc6e6b15b859b0ec1e40ff3429a82375082a",
        "srcjar_sha256": "a1484f5cb100b2a8a9f732748bf6d4ee75f72892e3915900d901c134403dedcf",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_data": {
        "artifact": "com.vladsch.flexmark:flexmark-util-data:0.64.8",
        "sha256": "83ceb5989ab0205054bf1b42446f55cb6da14c10aa7c2bda05d6a2504670f353",
        "srcjar_sha256": "12dbc4e9e5fa92c20113ad6381fdc9ed2f4eed4ee3f6c29eb12b911e17a99b45",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_dependency": {
        "artifact": "com.vladsch.flexmark:flexmark-util-dependency:0.64.8",
        "sha256": "e41adb5e8144699b61b78d50eb004eeb7de84f90c4c63626609e6cee5ea28b42",
        "srcjar_sha256": "6606ced6643520748893fa39186705c9f99406178240fa06a08f131e06c139f6",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_collection",
            "@com_vladsch_flexmark_flexmark_util_data",
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_format": {
        "artifact": "com.vladsch.flexmark:flexmark-util-format:0.64.8",
        "sha256": "6c9ac87686474edf0117b3f838d9dcb3b965fa72be4998d2177b598013679f73",
        "srcjar_sha256": "e5200a49b80877159ce13e1ea588f315d0f62e27ae05685dc9420ba2d3660649",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_ast",
            "@com_vladsch_flexmark_flexmark_util_collection",
            "@com_vladsch_flexmark_flexmark_util_data",
            "@com_vladsch_flexmark_flexmark_util_html",
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@com_vladsch_flexmark_flexmark_util_sequence",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_html": {
        "artifact": "com.vladsch.flexmark:flexmark-util-html:0.64.8",
        "sha256": "5b19e6506aff7913c74ad725af7c2b8a9f23958e6324bf0710c5a645a4663017",
        "srcjar_sha256": "88fabc24d8c94f9ef27204f8c9cf679daeff61ae970c71eafd5a9a94891fdec9",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@com_vladsch_flexmark_flexmark_util_sequence",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_misc": {
        "artifact": "com.vladsch.flexmark:flexmark-util-misc:0.64.8",
        "sha256": "74472ca81a9080e51ea1a4f11c270898e3d6c242c92275fab47eb993806c8f2b",
        "srcjar_sha256": "93d87943c488545fa7e4ec5f6d7a1869febeb9ab781852afa51930c3d67628fb",
        "deps": [
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_options": {
        "artifact": "com.vladsch.flexmark:flexmark-util-options:0.64.8",
        "sha256": "2489f41e9caf1d9f8061833b311b25403925cbb631fff2b8c069192804d6fc88",
        "srcjar_sha256": "384dd1c89b76482f9938a59f53626c944877f5bc5f02662ae965a09d4402e495",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@com_vladsch_flexmark_flexmark_util_sequence",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_sequence": {
        "artifact": "com.vladsch.flexmark:flexmark-util-sequence:0.64.8",
        "sha256": "6e22976fe4e9b8de94fd529991ecb2d79cc482aad94985367470a93be1d82631",
        "srcjar_sha256": "d83ac60aff8c7f55b2dff38ea89c2cc8c57b8a36db91943136f355303cb73f14",
        "deps": [
            "@com_vladsch_flexmark_flexmark_util_collection",
            "@com_vladsch_flexmark_flexmark_util_data",
            "@com_vladsch_flexmark_flexmark_util_misc",
            "@org_jetbrains_annotations",
        ],
    },
    "com_vladsch_flexmark_flexmark_util_visitor": {
        "artifact": "com.vladsch.flexmark:flexmark-util-visitor:0.64.8",
        "sha256": "d9b3002a833a078c45e139568b306dab0ac117ff9046c6a1f9e180c0154563fc",
        "srcjar_sha256": "ac98028eb53715db30ae025e90394e8ad6c276e26dfe47b77d6c18369873673e",
        "deps": [
            "@org_jetbrains_annotations",
        ],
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
        "artifact": "org.ow2.asm:asm:9.11.1",
        "sha256": "ae4e6e10d59d0a1500317764b21881ad883f8550e33c66e6142f7032c6fb566c",
        "srcjar_sha256": "3cfc56ad047260d8ccff50cd55af8922a9c9e2b0439c6eba801dbfaf0870a3ae",
    },
    "io_bazel_rules_scala_org_ow2_asm_asm_analysis": {
        "artifact": "org.ow2.asm:asm-analysis:9.11.1",
        "sha256": "3a91769287d0a186333d6e384e5d4eec37e4b8f705dcf920ff4aea4cc452fac2",
        "srcjar_sha256": "44341d32582772e438aea69c4a5a3b060fda1d5004e93e4f09857bc548ab7c14",
        "deps": [
            "@io_bazel_rules_scala_org_ow2_asm_asm_tree",
        ],
    },
    "io_bazel_rules_scala_org_ow2_asm_asm_commons": {
        "artifact": "org.ow2.asm:asm-commons:9.11.1",
        "sha256": "6a5095ec53726156a78b2cd2efd45bc4e877754eca7c234f61224a53d6bfa661",
        "srcjar_sha256": "3a432534d33bed91412c6dcf8b75805e21c5a360844c01f48dab9bb68aedb314",
        "deps": [
            "@io_bazel_rules_scala_org_ow2_asm_asm",
            "@io_bazel_rules_scala_org_ow2_asm_asm_tree",
        ],
    },
    "io_bazel_rules_scala_org_ow2_asm_asm_tree": {
        "artifact": "org.ow2.asm:asm-tree:9.11.1",
        "sha256": "2b15c3c1b288a9fad3bb2cd6d988ba9521554914ed1f2a2029141fa3f483154a",
        "srcjar_sha256": "203604136ea5f116a261aa10a415d25a8e74897749c128e532853ec4a748c572",
        "deps": [
            "@io_bazel_rules_scala_org_ow2_asm_asm",
        ],
    },
    "io_bazel_rules_scala_org_ow2_asm_asm_util": {
        "artifact": "org.ow2.asm:asm-util:9.11.1",
        "sha256": "23fdffacdfc38f447cbd8b80e058f462451fa5d4709e437067d530fa6513579d",
        "srcjar_sha256": "cf9be492118a6c8e2ebf8ec7f2389eb904b21eef0d8419897c7e7ed93aafc244",
        "deps": [
            "@io_bazel_rules_scala_org_ow2_asm_asm",
            "@io_bazel_rules_scala_org_ow2_asm_asm_analysis",
            "@io_bazel_rules_scala_org_ow2_asm_asm_tree",
        ],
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
        "artifact": "org.scala-lang.modules:scala-asm:9.9.0-scala-1",
        "sha256": "75ac366e8ecb691e06a7e85041eed0f67919a646e5262fa0901225698c104375",
    },
    "io_bazel_rules_scala_scala_compiler": {
        "artifact": "org.scala-lang:scala3-compiler_3:3.10.1",
        "sha256": "786e93def1988c1c59d6348d335333f3624cfaee0d4191cbcc9040b46aa11992",
        "srcjar_sha256": "006f707b278696a21261e0b6b722360b00f20830114e8ad5b7a21801cb45cccf",
        "deps": [
            "@io_bazel_rules_scala_org_ow2_asm_asm_commons",
            "@io_bazel_rules_scala_org_ow2_asm_asm_util",
            "@io_bazel_rules_scala_scala_interfaces",
            "@io_bazel_rules_scala_scala_library",
            "@io_bazel_rules_scala_scala_tasty_core",
            "@org_scala_sbt_compiler_interface",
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
    "io_bazel_rules_scala_scala_directives_parser": {
        "artifact": "org.scala-lang:scala3-directives-parser_3:3.10.1",
        "sha256": "25dff9d1cb98fe00cefde42374f91e6be4d9d0ee453e9fcb2d7154826964c21f",
        "srcjar_sha256": "8a111bd2f0394859f10d429b901d4c4072b2896384027bf2e2912cfe21440829",
    },
    "io_bazel_rules_scala_scala_interfaces": {
        "artifact": "org.scala-lang:scala3-interfaces:3.10.1",
        "sha256": "a39fb9ea2bbacfc9a4c602a28bc9954fea8d2c48ee9e366fb3485160eb151dfc",
        "srcjar_sha256": "1f8c1858d5bd989da3ea443583926ea650fb0e7923a7f307af4174c8d5e78c55",
    },
    "io_bazel_rules_scala_scala_library": {
        "artifact": "org.scala-lang:scala3-library_3:3.10.1",
        "sha256": "de6f5d7f9175fd0c1043bb2ca26f349959e00d4c9dbfd1a1f30f6144843a3d13",
        "srcjar_sha256": "ec17be592150a328c83d5fb936226fd8aaae011d72bc69026206e51ba463ae62",
        "deps": [
            "@io_bazel_rules_scala_scala_library_2",
        ],
    },
    "io_bazel_rules_scala_scala_library_2": {
        "artifact": "org.scala-lang:scala-library:3.10.1",
        "sha256": "ff0a773187f827ea7b596e4f370098abc417d6a4de24858ff907bbb6af97b9a5",
        "srcjar_sha256": "382de23b9a6faa8e7bc7175e604e459393aa912a04263dc092192aa654d8d5ad",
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
    "io_bazel_rules_scala_scala_repl": {
        "artifact": "org.scala-lang:scala3-repl_3:3.10.1",
        "sha256": "88cfa65d3bd8b7581de1f78bb7b02dc172e6d675d7f52a180956490143e933a7",
        "srcjar_sha256": "11df035e4f872acb041909fb2de9d9cf59f553541cee2e384523a5078774b3b9",
        "deps": [
            "@io_get_coursier_interface",
            "@org_jline_jline_native",
            "@org_jline_jline_reader",
            "@org_jline_jline_terminal",
            "@org_jline_jline_terminal_jni",
            "@io_bazel_rules_scala_scala_directives_parser",
        ],
    },
    "io_bazel_rules_scala_scala_tasty_core": {
        "artifact": "org.scala-lang:tasty-core_3:3.10.1",
        "sha256": "536b6c5b85ee5a59986b218bc8143fd8a8b59d1bbbb218a9c780f96b1bcca6fc",
        "srcjar_sha256": "662ed9e4453ec0df99ed946be7a81613e3b6bb6c220fdd94033c610c984d04a5",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
        ],
    },
    "io_bazel_rules_scala_scala_tasty_inspector": {
        "artifact": "org.scala-lang:scala3-tasty-inspector_3:3.10.1",
        "sha256": "fe8ca32de2484877bd588949000ae531608a91c682ec9fbeafa961b4a119c173",
        "srcjar_sha256": "01a7d13753cb94fdc642588ccac014616d976f7905a74606141ded3f8908e697",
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
        "artifact": "org.scala-lang:scaladoc_3:3.10.1",
        "sha256": "2c4a7c0122621162c8446d4b792ee8ddb70e682cd38c0695ab88ebb9c22c3708",
        "srcjar_sha256": "946f6fb6510019747437fa1a7f7c8223f8ad86edb95a9b86b9c520b040606d54",
        "deps": [
            "@com_vladsch_flexmark_flexmark",
            "@com_vladsch_flexmark_flexmark_ext_anchorlink",
            "@com_vladsch_flexmark_flexmark_ext_autolink",
            "@com_vladsch_flexmark_flexmark_ext_emoji",
            "@com_vladsch_flexmark_flexmark_ext_footnotes",
            "@com_vladsch_flexmark_flexmark_ext_gfm_strikethrough",
            "@com_vladsch_flexmark_flexmark_ext_gfm_tasklist",
            "@com_vladsch_flexmark_flexmark_ext_tables",
            "@com_vladsch_flexmark_flexmark_ext_wikilink",
            "@com_vladsch_flexmark_flexmark_ext_yaml_front_matter",
            "@com_vladsch_flexmark_flexmark_util_ast",
            "@com_vladsch_flexmark_flexmark_util_data",
            "@com_vladsch_flexmark_flexmark_util_html",
            "@io_bazel_rules_scala_scala_compiler",
            "@io_bazel_rules_scala_scala_tasty_inspector",
            "@nl_big_o_liqp",
            "@org_jsoup_jsoup",
            "@tools_jackson_dataformat_jackson_dataformat_yaml",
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
    "io_get_coursier_interface": {
        "artifact": "io.get-coursier:interface:1.0.29-M4",
        "sha256": "a9173f8348005f7a64ae4748854c473e8acdc3433afad0cd37d82167aec272fc",
        "srcjar_sha256": "472e004350e18061382dc97ac276d8f7e2b85c13d2a720593a44dc5886c025f8",
        "deps": [
            "@org_slf4j_slf4j_api",
        ],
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
        "artifact": "nl.big-o:liqp:0.9.2.3",
        "sha256": "1f7dc450a0e116dcf9be7f7285f531bd59c6f9a88a85377bb0f716678e2d838a",
        "srcjar_sha256": "effe55f82f8b5e048da1cd72653724cf238129c6ad1d5bf8fc12e876e871bb49",
        "deps": [
            "@com_fasterxml_jackson_core_jackson_annotations",
            "@com_fasterxml_jackson_core_jackson_core",
            "@com_fasterxml_jackson_core_jackson_databind",
            "@com_fasterxml_jackson_datatype_jackson_datatype_jsr310",
            "@ua_co_k_strftime4j",
        ],
    },
    "org_apache_commons_commons_lang_3_5": {
        "testonly": True,
        "artifact": "org.apache.commons:commons-lang3:3.5",
        "sha256": "8ac96fc686512d777fca85e144f196cd7cfe0c0aec23127229497d1a38ff651c",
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
    "org_jetbrains_annotations": {
        "artifact": "org.jetbrains:annotations:24.0.1",
        "sha256": "61666dbce7e42e6c85b43c04fcfb8293a21dcb55b3c80e869270ce42c01a6b35",
        "srcjar_sha256": "40978d2ac2fe28e0fc2e1eddc443057572ab775986d7afc83cc0c48cc65652ab",
    },
    "org_jline_jline": {
        "artifact": "org.jline:jline:jar:jdk8:3.30.6",
        "sha256": "beb0039b0ebd18b68240082715ba57cec1b85e43e667758df4a9c34e4f9dd0a3",
        "srcjar_sha256": "19ddde85f755e73bcae0f9d542e5b8207cb9472f6e11367fde1bf4eda3ea04ae",
    },
    "org_jline_jline_native": {
        "artifact": "org.jline:jline-native:4.3.1",
        "sha256": "ff94ab4bccc3c1549444082ce07a2760cbf1ad4dae04e43508597bd802bcb231",
        "srcjar_sha256": "bc19d0539f602db947f5d94fc9f53c13cc22d1cbecf5d47636daceefe3cbf9ce",
    },
    "org_jline_jline_reader": {
        "artifact": "org.jline:jline-reader:4.3.1",
        "sha256": "02aa899906086ce9d9c992bb05aed776045e5915a180e717dcb661fb87ab84d3",
        "srcjar_sha256": "4b282beaedd903ef59bb2697155f914d7954a47e278350e0eca648dec2ca8c9e",
        "deps": [
            "@org_jline_jline_terminal",
        ],
    },
    "org_jline_jline_terminal": {
        "artifact": "org.jline:jline-terminal:4.3.1",
        "sha256": "272927363471fdbf2f38710befbfe866acc1ed3472062a8ced02b16686f27bcc",
        "srcjar_sha256": "9290648ed190add84fa15f482d92d760a4217e4f26d79255d1770ccd7015d72c",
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
        "artifact": "org.jline:jline-terminal-jni:4.3.1",
        "sha256": "1c4873798f36412827087013e424199bced29da7c8421f3850cfe7f31f274c1c",
        "srcjar_sha256": "c75238127017279e956c85608ccd2aa40ff9dd18542e2e7ad534db9348c4c534",
        "deps": [
            "@org_jline_jline_native",
            "@org_jline_jline_terminal",
        ],
    },
    "org_jsoup_jsoup": {
        "artifact": "org.jsoup:jsoup:1.23.2",
        "sha256": "e9d8c856856680427f096d156f02a414289985c930998fcb519ce5be39b42003",
        "srcjar_sha256": "f0ed21735857df93c3e461d1aecf89d28c3eda552f2e043d68959d341376aa17",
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
        "artifact": "org.scala-sbt:compiler-interface:1.12.1",
        "sha256": "8571d6dae6c3f7f4e782d0bda16ca832e06f749f60cd0e1c66d28dba621c27a9",
        "srcjar_sha256": "21b3bc1d67ab6b29d19eee0aa88d4382af0ba348b98b6a252c421f639287d3ed",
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
    "org_slf4j_slf4j_api": {
        "artifact": "org.slf4j:slf4j-api:1.7.36",
        "sha256": "d3ef575e3e4979678dc01bf1dcce51021493b4d11fb7f1be8ad982877c16a1c0",
        "srcjar_sha256": "15bc04357a3725b7a5153f132db71379f95e83b7b8590a86cc6d4ad77bfc150a",
    },
    "org_snakeyaml_snakeyaml_engine": {
        "artifact": "org.snakeyaml:snakeyaml-engine:3.0.1",
        "sha256": "0b638c8806112215e02e58e95cbd9e9a69d4bd540991f47553d053919994cc94",
        "srcjar_sha256": "a9ff0dd1deb1781fb478bb17dd5b9758859a0419531a543608d6ca391449562c",
    },
    "org_springframework_spring_core": {
        "testonly": True,
        "artifact": "org.springframework:spring-core:5.1.5.RELEASE",
        "sha256": "f771b605019eb9d2cf8f60c25c050233e39487ff54d74c93d687ea8de8b7285a",
    },
    "org_springframework_spring_tx": {
        "testonly": True,
        "artifact": "org.springframework:spring-tx:5.1.5.RELEASE",
        "sha256": "666f72b73c7e6b34e5bb92a0d77a14cdeef491c00fcb07a1e89eb62b08500135",
        "deps": [
            "@org_springframework_spring_core",
        ],
    },
    "org_typelevel__cats_core": {
        "testonly": True,
        "artifact": "org.typelevel:cats-core_3:jar:2.7.0",
        "sha256": "6f3e17cb666886b7f21998e981ebf45966fe951898f851437a518a93cab667bd",
    },
    "org_typelevel_kind_projector": {
        "artifact": "org.typelevel:kind-projector_2.13.16:0.13.4",
        "sha256": "e4bac237aae1a530cc5c7f0c98723a2f9e4890b8ef02a8d0aa2afa8c79dce6c0",
        "deps": [
            "@io_bazel_rules_scala_scala_compiler_2",
            "@io_bazel_rules_scala_scala_library_2",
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
        "artifact": "com.thesamet.scalapb:compilerplugin_3:1.0.0",
        "sha256": "bb9934ef69a2c7f2622e295e46a50c3c947391899c0cc47e70fb42e586241dad",
        "srcjar_sha256": "fa6700bc2b3611966b92cc4240173993510c1f00f9ecedc7a9a3666405b56a83",
        "deps": [
            "@com_google_protobuf_protobuf_java",
            "@io_bazel_rules_scala_scala_library",
            "@org_scala_lang_modules_scala_collection_compat",
            "@scala_proto_rules_scalapb_protoc_gen",
        ],
    },
    "scala_proto_rules_scalapb_lenses": {
        "artifact": "com.thesamet.scalapb:lenses_3:1.0.0",
        "sha256": "1897c7db11f719f1f86f61954426770677909a8e84d64b2f770f29736e462850",
        "srcjar_sha256": "b76bf678af24623a44481ba8f3150e7d24a9af14de75bdc1e31382a6de9c6882",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@org_scala_lang_modules_scala_collection_compat",
        ],
    },
    "scala_proto_rules_scalapb_protoc_bridge": {
        "artifact": "com.thesamet.scalapb:protoc-bridge_3:0.10.0",
        "sha256": "6f2dbf7a125e3e2e150b1925f068e0d6fb13a7f3c798d5e19d63f20ede36c882",
        "srcjar_sha256": "ec722a321524b872e2db80289920e9e55178bc81926ff3ff5ad31ec75dfc820e",
        "deps": [
            "@dev_dirs_directories",
            "@io_bazel_rules_scala_scala_library",
        ],
    },
    "scala_proto_rules_scalapb_protoc_gen": {
        "artifact": "com.thesamet.scalapb:protoc-gen_3:0.10.0",
        "sha256": "556222fb6df5ae116b632909e2774722cabd9e0928d7c894ec5c97550b8bf4a5",
        "srcjar_sha256": "10f810921e9736831cefff9c0c44651ff83691a94a1418076e633905d5057bb7",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@scala_proto_rules_scalapb_protoc_bridge",
        ],
    },
    "scala_proto_rules_scalapb_runtime": {
        "artifact": "com.thesamet.scalapb:scalapb-runtime_3:1.0.0",
        "sha256": "cbff12ef260b0d22539c7e82d766a24d3572da4e1c43a1e898e963058bb842bd",
        "srcjar_sha256": "8ee6b482f26a440e4918fff29702588092512ce0426232782a3679c226d50e8b",
        "deps": [
            "@com_google_protobuf_protobuf_java",
            "@io_bazel_rules_scala_scala_library",
            "@org_scala_lang_modules_scala_collection_compat",
            "@scala_proto_rules_scalapb_lenses",
        ],
    },
    "scala_proto_rules_scalapb_runtime_grpc": {
        "artifact": "com.thesamet.scalapb:scalapb-runtime-grpc_3:1.0.0",
        "sha256": "0cac3e7c1695576c898167e73eb17fc6fb04d8b45df0b314dcc5314d0a40a087",
        "srcjar_sha256": "21b52e712b14435829ef121c91eac7003a8e35a8c57037027b413566ac039a63",
        "deps": [
            "@io_bazel_rules_scala_scala_library",
            "@org_scala_lang_modules_scala_collection_compat",
            "@scala_proto_rules_grpc_protobuf",
            "@scala_proto_rules_grpc_stub",
            "@scala_proto_rules_scalapb_runtime",
        ],
    },
    "tools_jackson_core_jackson_core": {
        "artifact": "tools.jackson.core:jackson-core:3.2.2",
        "sha256": "93d9090b8c505b2f942ad85dd5821e8c401bfbafafff11708a3fbe2ef9da18ca",
        "srcjar_sha256": "3d20867513cc78a44f56f1152f85f94492ba3e1f89a1065a3bd7629dbfdb3b94",
    },
    "tools_jackson_core_jackson_databind": {
        "artifact": "tools.jackson.core:jackson-databind:3.2.2",
        "sha256": "d27509f990d990fc779a01f3f612005ff6c67dc3bb0a720f5f4d9b2f5c713401",
        "srcjar_sha256": "da9d8f260e7cf527e9f26ccd2ccc7dec65d5c6eaad03bf6842b3a29425c644b7",
        "deps": [
            "@com_fasterxml_jackson_core_jackson_annotations",
            "@tools_jackson_core_jackson_core",
        ],
    },
    "tools_jackson_dataformat_jackson_dataformat_yaml": {
        "artifact": "tools.jackson.dataformat:jackson-dataformat-yaml:3.2.2",
        "sha256": "c2c24e93676832dbb14196685e24292bb04258165c70d6c1e41e475e34fc93d3",
        "srcjar_sha256": "6d7f8a4c3c6c21fed71e951999291aa3d5de00f3e214ec605372f8258f3995f7",
        "deps": [
            "@org_snakeyaml_snakeyaml_engine",
            "@tools_jackson_core_jackson_core",
            "@tools_jackson_core_jackson_databind",
        ],
    },
    "ua_co_k_strftime4j": {
        "artifact": "ua.co.k:strftime4j:1.0.6",
        "sha256": "d37cabad2f97a746fa811f04c01c9e4b5f6636fff05e294f4e5324c051dd7495",
        "srcjar_sha256": "c4e97074d607a1f2195a8b10b026a957ceb8f70de4b13a2c59529af27fccc1f7",
    },
}
