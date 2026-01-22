	.arch	armv7-a
	.syntax unified
	.eabi_attribute 67, "2.09"	@ Tag_conformance
	.eabi_attribute 6, 10	@ Tag_CPU_arch
	.eabi_attribute 7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute 8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute 9, 2	@ Tag_THUMB_ISA_use
	.fpu	vfpv3-d16
	.eabi_attribute 34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute 15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute 16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute 17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute 20, 2	@ Tag_ABI_FP_denormal
	.eabi_attribute 21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute 23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute 24, 1	@ Tag_ABI_align_needed
	.eabi_attribute 25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute 38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute 18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute 26, 2	@ Tag_ABI_enum_size
	.eabi_attribute 14, 0	@ Tag_ABI_PCS_R9_use
	.file	"typemaps.armeabi-v7a.s"

/* map_module_count: START */
	.section	.rodata.map_module_count,"a",%progbits
	.type	map_module_count, %object
	.p2align	2
	.global	map_module_count
map_module_count:
	.size	map_module_count, 4
	.long	19
/* map_module_count: END */

/* java_type_count: START */
	.section	.rodata.java_type_count,"a",%progbits
	.type	java_type_count, %object
	.p2align	2
	.global	java_type_count
java_type_count:
	.size	java_type_count, 4
	.long	514
/* java_type_count: END */

	.include	"typemaps.armeabi-v7a-shared.inc"
	.include	"typemaps.armeabi-v7a-managed.inc"

/* Managed to Java map: START */
	.section	.data.rel.map_modules,"aw",%progbits
	.type	map_modules, %object
	.p2align	2
	.global	map_modules
map_modules:
	/* module_uuid: 1ef60720-2872-4973-9a3f-e801e9e99c67 */
	.byte	0x20, 0x07, 0xf6, 0x1e, 0x72, 0x28, 0x73, 0x49, 0x9a, 0x3f, 0xe8, 0x01, 0xe9, 0xe9, 0x9c, 0x67
	/* entry_count */
	.long	5
	/* duplicate_count */
	.long	3
	/* map */
	.long	module0_managed_to_java
	/* duplicate_map */
	.long	module0_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.Lifecycle.ViewModel */
	.long	.L.map_aname.0
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 03c71d24-cb10-482e-a912-3cf7dd0a0d01 */
	.byte	0x24, 0x1d, 0xc7, 0x03, 0x10, 0xcb, 0x2e, 0x48, 0xa9, 0x12, 0x3c, 0xf7, 0xdd, 0x0a, 0x0d, 0x01
	/* entry_count */
	.long	283
	/* duplicate_count */
	.long	143
	/* map */
	.long	module1_managed_to_java
	/* duplicate_map */
	.long	module1_managed_to_java_duplicates
	/* assembly_name: Mono.Android */
	.long	.L.map_aname.1
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: c0acd431-3aa7-4133-a340-6f1dbd90e20a */
	.byte	0x31, 0xd4, 0xac, 0xc0, 0xa7, 0x3a, 0x33, 0x41, 0xa3, 0x40, 0x6f, 0x1d, 0xbd, 0x90, 0xe2, 0x0a
	/* entry_count */
	.long	5
	/* duplicate_count */
	.long	4
	/* map */
	.long	module2_managed_to_java
	/* duplicate_map */
	.long	module2_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.Loader */
	.long	.L.map_aname.2
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: c2a1c53a-1e3a-4333-a9f0-cd35a4edd161 */
	.byte	0x3a, 0xc5, 0xa1, 0xc2, 0x3a, 0x1e, 0x33, 0x43, 0xa9, 0xf0, 0xcd, 0x35, 0xa4, 0xed, 0xd1, 0x61
	/* entry_count */
	.long	11
	/* duplicate_count */
	.long	9
	/* map */
	.long	module3_managed_to_java
	/* duplicate_map */
	.long	module3_managed_to_java_duplicates
	/* assembly_name: Xamarin.GooglePlayServices.Tasks */
	.long	.L.map_aname.3
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 5fdc2849-fc27-4dfb-a8c9-742bded7cccb */
	.byte	0x49, 0x28, 0xdc, 0x5f, 0x27, 0xfc, 0xfb, 0x4d, 0xa8, 0xc9, 0x74, 0x2b, 0xde, 0xd7, 0xcc, 0xcb
	/* entry_count */
	.long	2
	/* duplicate_count */
	.long	2
	/* map */
	.long	module4_managed_to_java
	/* duplicate_map */
	.long	module4_managed_to_java_duplicates
	/* assembly_name: Xamarin.GooglePlayServices.Basement */
	.long	.L.map_aname.4
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: e2c0d34a-dd41-46d1-85a7-e1daca936d88 */
	.byte	0x4a, 0xd3, 0xc0, 0xe2, 0x41, 0xdd, 0xd1, 0x46, 0x85, 0xa7, 0xe1, 0xda, 0xca, 0x93, 0x6d, 0x88
	/* entry_count */
	.long	14
	/* duplicate_count */
	.long	10
	/* map */
	.long	module5_managed_to_java
	/* duplicate_map */
	.long	module5_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.Activity */
	.long	.L.map_aname.5
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 7177074d-075d-46cc-a441-0ac5aac6f4c2 */
	.byte	0x4d, 0x07, 0x77, 0x71, 0x5d, 0x07, 0xcc, 0x46, 0xa4, 0x41, 0x0a, 0xc5, 0xaa, 0xc6, 0xf4, 0xc2
	/* entry_count */
	.long	2
	/* duplicate_count */
	.long	0
	/* map */
	.long	module6_managed_to_java
	/* duplicate_map */
	.long	0
	/* assembly_name: Xamarin.Essentials */
	.long	.L.map_aname.6
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 12950a7d-ee77-4c74-8ff2-a86c7e6121fc */
	.byte	0x7d, 0x0a, 0x95, 0x12, 0x77, 0xee, 0x74, 0x4c, 0x8f, 0xf2, 0xa8, 0x6c, 0x7e, 0x61, 0x21, 0xfc
	/* entry_count */
	.long	2
	/* duplicate_count */
	.long	2
	/* map */
	.long	module7_managed_to_java
	/* duplicate_map */
	.long	module7_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.Lifecycle.LiveData.Core */
	.long	.L.map_aname.7
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 99265a8b-e448-461a-b96c-14b73bc7d343 */
	.byte	0x8b, 0x5a, 0x26, 0x99, 0x48, 0xe4, 0x1a, 0x46, 0xb9, 0x6c, 0x14, 0xb7, 0x3b, 0xc7, 0xd3, 0x43
	/* entry_count */
	.long	3
	/* duplicate_count */
	.long	2
	/* map */
	.long	module8_managed_to_java
	/* duplicate_map */
	.long	module8_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.SavedState */
	.long	.L.map_aname.8
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 5d622e90-5687-48f8-bdc2-f6c1f0b32aa6 */
	.byte	0x90, 0x2e, 0x62, 0x5d, 0x87, 0x56, 0xf8, 0x48, 0xbd, 0xc2, 0xf6, 0xc1, 0xf0, 0xb3, 0x2a, 0xa6
	/* entry_count */
	.long	17
	/* duplicate_count */
	.long	9
	/* map */
	.long	module9_managed_to_java
	/* duplicate_map */
	.long	module9_managed_to_java_duplicates
	/* assembly_name: Xamarin.Google.Android.Material */
	.long	.L.map_aname.9
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: e4a9eeb4-7c70-4489-a3ca-16fe09b1c071 */
	.byte	0xb4, 0xee, 0xa9, 0xe4, 0x70, 0x7c, 0x89, 0x44, 0xa3, 0xca, 0x16, 0xfe, 0x09, 0xb1, 0xc0, 0x71
	/* entry_count */
	.long	3
	/* duplicate_count */
	.long	1
	/* map */
	.long	module10_managed_to_java
	/* duplicate_map */
	.long	module10_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.DrawerLayout */
	.long	.L.map_aname.10
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: fb9a57b6-5b69-4fc7-9670-990ef56c4a3e */
	.byte	0xb6, 0x57, 0x9a, 0xfb, 0x69, 0x5b, 0xc7, 0x4f, 0x96, 0x70, 0x99, 0x0e, 0xf5, 0x6c, 0x4a, 0x3e
	/* entry_count */
	.long	84
	/* duplicate_count */
	.long	29
	/* map */
	.long	module11_managed_to_java
	/* duplicate_map */
	.long	module11_managed_to_java_duplicates
	/* assembly_name: Xamarin.GooglePlayServices.Maps */
	.long	.L.map_aname.11
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 168b30d4-1f3c-4e15-b1ba-e9ad59430151 */
	.byte	0xd4, 0x30, 0x8b, 0x16, 0x3c, 0x1f, 0x15, 0x4e, 0xb1, 0xba, 0xe9, 0xad, 0x59, 0x43, 0x01, 0x51
	/* entry_count */
	.long	29
	/* duplicate_count */
	.long	14
	/* map */
	.long	module12_managed_to_java
	/* duplicate_map */
	.long	module12_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.Core */
	.long	.L.map_aname.12
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 22ab85d9-c40c-4739-b6fe-c7ac6cfd022e */
	.byte	0xd9, 0x85, 0xab, 0x22, 0x0c, 0xc4, 0x39, 0x47, 0xb6, 0xfe, 0xc7, 0xac, 0x6c, 0xfd, 0x02, 0x2e
	/* entry_count */
	.long	1
	/* duplicate_count */
	.long	1
	/* map */
	.long	module13_managed_to_java
	/* duplicate_map */
	.long	module13_managed_to_java_duplicates
	/* assembly_name: Xamarin.Google.Guava.ListenableFuture */
	.long	.L.map_aname.13
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: c1f2aae0-e269-4260-a3e9-9129d7f30a4b */
	.byte	0xe0, 0xaa, 0xf2, 0xc1, 0x69, 0xe2, 0x60, 0x42, 0xa3, 0xe9, 0x91, 0x29, 0xd7, 0xf3, 0x0a, 0x4b
	/* entry_count */
	.long	1
	/* duplicate_count */
	.long	1
	/* map */
	.long	module14_managed_to_java
	/* duplicate_map */
	.long	module14_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.CustomView */
	.long	.L.map_aname.14
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: d941ebe7-690e-4480-87d4-1ab8b67adba5 */
	.byte	0xe7, 0xeb, 0x41, 0xd9, 0x0e, 0x69, 0x80, 0x44, 0x87, 0xd4, 0x1a, 0xb8, 0xb6, 0x7a, 0xdb, 0xa5
	/* entry_count */
	.long	31
	/* duplicate_count */
	.long	18
	/* map */
	.long	module15_managed_to_java
	/* duplicate_map */
	.long	module15_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.AppCompat */
	.long	.L.map_aname.15
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 31c809eb-fae1-4637-a1af-e07456b5b395 */
	.byte	0xeb, 0x09, 0xc8, 0x31, 0xe1, 0xfa, 0x37, 0x46, 0xa1, 0xaf, 0xe0, 0x74, 0x56, 0xb5, 0xb3, 0x95
	/* entry_count */
	.long	14
	/* duplicate_count */
	.long	8
	/* map */
	.long	module16_managed_to_java
	/* duplicate_map */
	.long	module16_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.Fragment */
	.long	.L.map_aname.16
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: ad7a74eb-52af-4392-994c-e1c604104d62 */
	.byte	0xeb, 0x74, 0x7a, 0xad, 0xaf, 0x52, 0x92, 0x43, 0x99, 0x4c, 0xe1, 0xc6, 0x04, 0x10, 0x4d, 0x62
	/* entry_count */
	.long	3
	/* duplicate_count */
	.long	0
	/* map */
	.long	module17_managed_to_java
	/* duplicate_map */
	.long	0
	/* assembly_name: WMaps */
	.long	.L.map_aname.17
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	/* module_uuid: 819a43fc-a9c6-4af9-9b5a-018895995a9f */
	.byte	0xfc, 0x43, 0x9a, 0x81, 0xc6, 0xa9, 0xf9, 0x4a, 0x9b, 0x5a, 0x01, 0x88, 0x95, 0x99, 0x5a, 0x9f
	/* entry_count */
	.long	4
	/* duplicate_count */
	.long	3
	/* map */
	.long	module18_managed_to_java
	/* duplicate_map */
	.long	module18_managed_to_java_duplicates
	/* assembly_name: Xamarin.AndroidX.Lifecycle.Common */
	.long	.L.map_aname.18
	/* image */
	.long	0
	/* java_name_width */
	.long	0
	/* java_map */
	.long	0

	.size	map_modules, 912
/* Managed to Java map: END */

/* Java to managed map: START */
	.section	.rodata.map_java,"a",%progbits
	.type	map_java, %object
	.p2align	2
	.global	map_java
map_java:
	/* #0 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554799
	/* java_name */
	.ascii	"android/animation/Animator"
	.zero	75
	.zero	1

	/* #1 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/animation/Animator$AnimatorListener"
	.zero	58
	.zero	1

	/* #2 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/animation/Animator$AnimatorPauseListener"
	.zero	53
	.zero	1

	/* #3 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554805
	/* java_name */
	.ascii	"android/animation/AnimatorListenerAdapter"
	.zero	60
	.zero	1

	/* #4 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/animation/TimeInterpolator"
	.zero	67
	.zero	1

	/* #5 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554810
	/* java_name */
	.ascii	"android/app/Activity"
	.zero	81
	.zero	1

	/* #6 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554811
	/* java_name */
	.ascii	"android/app/Application"
	.zero	78
	.zero	1

	/* #7 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/app/Application$ActivityLifecycleCallbacks"
	.zero	51
	.zero	1

	/* #8 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554814
	/* java_name */
	.ascii	"android/app/Dialog"
	.zero	83
	.zero	1

	/* #9 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554815
	/* java_name */
	.ascii	"android/app/Fragment"
	.zero	81
	.zero	1

	/* #10 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554816
	/* java_name */
	.ascii	"android/app/FragmentManager"
	.zero	74
	.zero	1

	/* #11 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554818
	/* java_name */
	.ascii	"android/app/PendingIntent"
	.zero	76
	.zero	1

	/* #12 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554824
	/* java_name */
	.ascii	"android/content/ClipData"
	.zero	77
	.zero	1

	/* #13 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554825
	/* java_name */
	.ascii	"android/content/ClipData$Item"
	.zero	72
	.zero	1

	/* #14 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/content/ComponentCallbacks"
	.zero	67
	.zero	1

	/* #15 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/content/ComponentCallbacks2"
	.zero	66
	.zero	1

	/* #16 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554826
	/* java_name */
	.ascii	"android/content/ComponentName"
	.zero	72
	.zero	1

	/* #17 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554827
	/* java_name */
	.ascii	"android/content/ContentResolver"
	.zero	70
	.zero	1

	/* #18 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554829
	/* java_name */
	.ascii	"android/content/Context"
	.zero	78
	.zero	1

	/* #19 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554831
	/* java_name */
	.ascii	"android/content/ContextWrapper"
	.zero	71
	.zero	1

	/* #20 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/content/DialogInterface"
	.zero	70
	.zero	1

	/* #21 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554838
	/* java_name */
	.ascii	"android/content/Intent"
	.zero	79
	.zero	1

	/* #22 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554839
	/* java_name */
	.ascii	"android/content/IntentSender"
	.zero	73
	.zero	1

	/* #23 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/content/SharedPreferences"
	.zero	68
	.zero	1

	/* #24 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/content/SharedPreferences$Editor"
	.zero	61
	.zero	1

	/* #25 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/content/SharedPreferences$OnSharedPreferenceChangeListener"
	.zero	35
	.zero	1

	/* #26 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554852
	/* java_name */
	.ascii	"android/content/pm/ApplicationInfo"
	.zero	67
	.zero	1

	/* #27 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554853
	/* java_name */
	.ascii	"android/content/pm/PackageInfo"
	.zero	71
	.zero	1

	/* #28 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554854
	/* java_name */
	.ascii	"android/content/pm/PackageItemInfo"
	.zero	67
	.zero	1

	/* #29 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554855
	/* java_name */
	.ascii	"android/content/pm/PackageManager"
	.zero	68
	.zero	1

	/* #30 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554857
	/* java_name */
	.ascii	"android/content/pm/Signature"
	.zero	73
	.zero	1

	/* #31 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554848
	/* java_name */
	.ascii	"android/content/res/AssetFileDescriptor"
	.zero	62
	.zero	1

	/* #32 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554849
	/* java_name */
	.ascii	"android/content/res/ColorStateList"
	.zero	67
	.zero	1

	/* #33 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554850
	/* java_name */
	.ascii	"android/content/res/Configuration"
	.zero	68
	.zero	1

	/* #34 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554851
	/* java_name */
	.ascii	"android/content/res/Resources"
	.zero	72
	.zero	1

	/* #35 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554791
	/* java_name */
	.ascii	"android/database/CharArrayBuffer"
	.zero	69
	.zero	1

	/* #36 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554792
	/* java_name */
	.ascii	"android/database/ContentObserver"
	.zero	69
	.zero	1

	/* #37 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/database/Cursor"
	.zero	78
	.zero	1

	/* #38 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554794
	/* java_name */
	.ascii	"android/database/DataSetObserver"
	.zero	69
	.zero	1

	/* #39 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554773
	/* java_name */
	.ascii	"android/graphics/Bitmap"
	.zero	78
	.zero	1

	/* #40 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554774
	/* java_name */
	.ascii	"android/graphics/BitmapFactory"
	.zero	71
	.zero	1

	/* #41 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554775
	/* java_name */
	.ascii	"android/graphics/BlendMode"
	.zero	75
	.zero	1

	/* #42 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554776
	/* java_name */
	.ascii	"android/graphics/Canvas"
	.zero	78
	.zero	1

	/* #43 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554777
	/* java_name */
	.ascii	"android/graphics/ColorFilter"
	.zero	73
	.zero	1

	/* #44 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554778
	/* java_name */
	.ascii	"android/graphics/Matrix"
	.zero	78
	.zero	1

	/* #45 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554779
	/* java_name */
	.ascii	"android/graphics/Paint"
	.zero	79
	.zero	1

	/* #46 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554780
	/* java_name */
	.ascii	"android/graphics/Point"
	.zero	79
	.zero	1

	/* #47 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554781
	/* java_name */
	.ascii	"android/graphics/PorterDuff"
	.zero	74
	.zero	1

	/* #48 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554782
	/* java_name */
	.ascii	"android/graphics/PorterDuff$Mode"
	.zero	69
	.zero	1

	/* #49 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554783
	/* java_name */
	.ascii	"android/graphics/Rect"
	.zero	80
	.zero	1

	/* #50 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554784
	/* java_name */
	.ascii	"android/graphics/RectF"
	.zero	79
	.zero	1

	/* #51 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554785
	/* java_name */
	.ascii	"android/graphics/Typeface"
	.zero	76
	.zero	1

	/* #52 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554787
	/* java_name */
	.ascii	"android/graphics/drawable/Drawable"
	.zero	67
	.zero	1

	/* #53 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/graphics/drawable/Drawable$Callback"
	.zero	58
	.zero	1

	/* #54 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554772
	/* java_name */
	.ascii	"android/location/Location"
	.zero	76
	.zero	1

	/* #55 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554770
	/* java_name */
	.ascii	"android/net/Uri"
	.zero	86
	.zero	1

	/* #56 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554756
	/* java_name */
	.ascii	"android/os/BaseBundle"
	.zero	80
	.zero	1

	/* #57 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554757
	/* java_name */
	.ascii	"android/os/Build"
	.zero	85
	.zero	1

	/* #58 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554758
	/* java_name */
	.ascii	"android/os/Build$VERSION"
	.zero	77
	.zero	1

	/* #59 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554759
	/* java_name */
	.ascii	"android/os/Bundle"
	.zero	84
	.zero	1

	/* #60 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554760
	/* java_name */
	.ascii	"android/os/Environment"
	.zero	79
	.zero	1

	/* #61 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554761
	/* java_name */
	.ascii	"android/os/Handler"
	.zero	83
	.zero	1

	/* #62 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554766
	/* java_name */
	.ascii	"android/os/Looper"
	.zero	84
	.zero	1

	/* #63 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554767
	/* java_name */
	.ascii	"android/os/Parcel"
	.zero	84
	.zero	1

	/* #64 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/os/Parcelable"
	.zero	80
	.zero	1

	/* #65 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/os/Parcelable$Creator"
	.zero	72
	.zero	1

	/* #66 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554755
	/* java_name */
	.ascii	"android/preference/PreferenceManager"
	.zero	65
	.zero	1

	/* #67 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554746
	/* java_name */
	.ascii	"android/provider/DocumentsContract"
	.zero	67
	.zero	1

	/* #68 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554747
	/* java_name */
	.ascii	"android/provider/MediaStore"
	.zero	74
	.zero	1

	/* #69 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554748
	/* java_name */
	.ascii	"android/provider/MediaStore$Audio"
	.zero	68
	.zero	1

	/* #70 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554749
	/* java_name */
	.ascii	"android/provider/MediaStore$Audio$Media"
	.zero	62
	.zero	1

	/* #71 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554750
	/* java_name */
	.ascii	"android/provider/MediaStore$Images"
	.zero	67
	.zero	1

	/* #72 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554751
	/* java_name */
	.ascii	"android/provider/MediaStore$Images$Media"
	.zero	61
	.zero	1

	/* #73 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554752
	/* java_name */
	.ascii	"android/provider/MediaStore$Video"
	.zero	68
	.zero	1

	/* #74 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554753
	/* java_name */
	.ascii	"android/provider/MediaStore$Video$Media"
	.zero	62
	.zero	1

	/* #75 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554906
	/* java_name */
	.ascii	"android/runtime/JavaProxyThrowable"
	.zero	67
	.zero	1

	/* #76 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/text/Editable"
	.zero	80
	.zero	1

	/* #77 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/text/GetChars"
	.zero	80
	.zero	1

	/* #78 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/text/InputFilter"
	.zero	77
	.zero	1

	/* #79 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/text/NoCopySpan"
	.zero	78
	.zero	1

	/* #80 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/text/Spannable"
	.zero	79
	.zero	1

	/* #81 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/text/Spanned"
	.zero	81
	.zero	1

	/* #82 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554744
	/* java_name */
	.ascii	"android/text/TextPaint"
	.zero	79
	.zero	1

	/* #83 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/text/TextWatcher"
	.zero	77
	.zero	1

	/* #84 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/util/AttributeSet"
	.zero	76
	.zero	1

	/* #85 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554722
	/* java_name */
	.ascii	"android/util/DisplayMetrics"
	.zero	74
	.zero	1

	/* #86 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554725
	/* java_name */
	.ascii	"android/util/SparseArray"
	.zero	77
	.zero	1

	/* #87 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554629
	/* java_name */
	.ascii	"android/view/ActionMode"
	.zero	78
	.zero	1

	/* #88 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/ActionMode$Callback"
	.zero	69
	.zero	1

	/* #89 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554633
	/* java_name */
	.ascii	"android/view/ActionProvider"
	.zero	74
	.zero	1

	/* #90 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/ContextMenu"
	.zero	77
	.zero	1

	/* #91 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/ContextMenu$ContextMenuInfo"
	.zero	61
	.zero	1

	/* #92 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554635
	/* java_name */
	.ascii	"android/view/ContextThemeWrapper"
	.zero	69
	.zero	1

	/* #93 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554636
	/* java_name */
	.ascii	"android/view/Display"
	.zero	81
	.zero	1

	/* #94 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554637
	/* java_name */
	.ascii	"android/view/DragEvent"
	.zero	79
	.zero	1

	/* #95 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554650
	/* java_name */
	.ascii	"android/view/InputEvent"
	.zero	78
	.zero	1

	/* #96 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554662
	/* java_name */
	.ascii	"android/view/KeyEvent"
	.zero	80
	.zero	1

	/* #97 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/KeyEvent$Callback"
	.zero	71
	.zero	1

	/* #98 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554661
	/* java_name */
	.ascii	"android/view/KeyboardShortcutGroup"
	.zero	67
	.zero	1

	/* #99 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554665
	/* java_name */
	.ascii	"android/view/LayoutInflater"
	.zero	74
	.zero	1

	/* #100 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/LayoutInflater$Factory"
	.zero	66
	.zero	1

	/* #101 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/LayoutInflater$Factory2"
	.zero	65
	.zero	1

	/* #102 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/Menu"
	.zero	84
	.zero	1

	/* #103 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554671
	/* java_name */
	.ascii	"android/view/MenuInflater"
	.zero	76
	.zero	1

	/* #104 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/MenuItem"
	.zero	80
	.zero	1

	/* #105 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/MenuItem$OnActionExpandListener"
	.zero	57
	.zero	1

	/* #106 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/MenuItem$OnMenuItemClickListener"
	.zero	56
	.zero	1

	/* #107 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554672
	/* java_name */
	.ascii	"android/view/MotionEvent"
	.zero	77
	.zero	1

	/* #108 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554673
	/* java_name */
	.ascii	"android/view/SearchEvent"
	.zero	77
	.zero	1

	/* #109 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/SubMenu"
	.zero	81
	.zero	1

	/* #110 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554674
	/* java_name */
	.ascii	"android/view/View"
	.zero	84
	.zero	1

	/* #111 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/View$OnClickListener"
	.zero	68
	.zero	1

	/* #112 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/View$OnCreateContextMenuListener"
	.zero	56
	.zero	1

	/* #113 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/View$OnTouchListener"
	.zero	68
	.zero	1

	/* #114 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554684
	/* java_name */
	.ascii	"android/view/ViewGroup"
	.zero	79
	.zero	1

	/* #115 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554685
	/* java_name */
	.ascii	"android/view/ViewGroup$LayoutParams"
	.zero	66
	.zero	1

	/* #116 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554686
	/* java_name */
	.ascii	"android/view/ViewGroup$MarginLayoutParams"
	.zero	60
	.zero	1

	/* #117 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/ViewManager"
	.zero	77
	.zero	1

	/* #118 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/ViewParent"
	.zero	78
	.zero	1

	/* #119 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554688
	/* java_name */
	.ascii	"android/view/ViewPropertyAnimator"
	.zero	68
	.zero	1

	/* #120 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554689
	/* java_name */
	.ascii	"android/view/ViewTreeObserver"
	.zero	72
	.zero	1

	/* #121 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/ViewTreeObserver$OnGlobalLayoutListener"
	.zero	49
	.zero	1

	/* #122 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/ViewTreeObserver$OnPreDrawListener"
	.zero	54
	.zero	1

	/* #123 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/ViewTreeObserver$OnTouchModeChangeListener"
	.zero	46
	.zero	1

	/* #124 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554696
	/* java_name */
	.ascii	"android/view/Window"
	.zero	82
	.zero	1

	/* #125 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/Window$Callback"
	.zero	73
	.zero	1

	/* #126 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/WindowManager"
	.zero	75
	.zero	1

	/* #127 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554658
	/* java_name */
	.ascii	"android/view/WindowManager$LayoutParams"
	.zero	62
	.zero	1

	/* #128 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554700
	/* java_name */
	.ascii	"android/view/WindowMetrics"
	.zero	75
	.zero	1

	/* #129 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554715
	/* java_name */
	.ascii	"android/view/accessibility/AccessibilityEvent"
	.zero	56
	.zero	1

	/* #130 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/accessibility/AccessibilityEventSource"
	.zero	50
	.zero	1

	/* #131 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554716
	/* java_name */
	.ascii	"android/view/accessibility/AccessibilityRecord"
	.zero	55
	.zero	1

	/* #132 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554711
	/* java_name */
	.ascii	"android/view/animation/Animation"
	.zero	69
	.zero	1

	/* #133 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/view/animation/Interpolator"
	.zero	66
	.zero	1

	/* #134 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554628
	/* java_name */
	.ascii	"android/webkit/MimeTypeMap"
	.zero	75
	.zero	1

	/* #135 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554593
	/* java_name */
	.ascii	"android/widget/AbsListView"
	.zero	75
	.zero	1

	/* #136 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554595
	/* java_name */
	.ascii	"android/widget/AbsSeekBar"
	.zero	76
	.zero	1

	/* #137 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/widget/Adapter"
	.zero	79
	.zero	1

	/* #138 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554597
	/* java_name */
	.ascii	"android/widget/AdapterView"
	.zero	75
	.zero	1

	/* #139 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/widget/AdapterView$OnItemClickListener"
	.zero	55
	.zero	1

	/* #140 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/widget/AdapterView$OnItemSelectedListener"
	.zero	52
	.zero	1

	/* #141 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554607
	/* java_name */
	.ascii	"android/widget/BaseAdapter"
	.zero	75
	.zero	1

	/* #142 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554609
	/* java_name */
	.ascii	"android/widget/Button"
	.zero	80
	.zero	1

	/* #143 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554610
	/* java_name */
	.ascii	"android/widget/Filter"
	.zero	80
	.zero	1

	/* #144 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/widget/Filter$FilterListener"
	.zero	65
	.zero	1

	/* #145 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554614
	/* java_name */
	.ascii	"android/widget/FrameLayout"
	.zero	75
	.zero	1

	/* #146 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554615
	/* java_name */
	.ascii	"android/widget/HorizontalScrollView"
	.zero	66
	.zero	1

	/* #147 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/widget/ListAdapter"
	.zero	75
	.zero	1

	/* #148 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554622
	/* java_name */
	.ascii	"android/widget/ListView"
	.zero	78
	.zero	1

	/* #149 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554623
	/* java_name */
	.ascii	"android/widget/ProgressBar"
	.zero	75
	.zero	1

	/* #150 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554624
	/* java_name */
	.ascii	"android/widget/SeekBar"
	.zero	79
	.zero	1

	/* #151 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"android/widget/SpinnerAdapter"
	.zero	72
	.zero	1

	/* #152 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554625
	/* java_name */
	.ascii	"android/widget/TextView"
	.zero	78
	.zero	1

	/* #153 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	33554442
	/* java_name */
	.ascii	"androidx/activity/ComponentActivity"
	.zero	66
	.zero	1

	/* #154 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	33554447
	/* java_name */
	.ascii	"androidx/activity/OnBackPressedCallback"
	.zero	62
	.zero	1

	/* #155 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	33554449
	/* java_name */
	.ascii	"androidx/activity/OnBackPressedDispatcher"
	.zero	60
	.zero	1

	/* #156 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/activity/OnBackPressedDispatcherOwner"
	.zero	55
	.zero	1

	/* #157 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/activity/contextaware/ContextAware"
	.zero	58
	.zero	1

	/* #158 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/activity/contextaware/OnContextAvailableListener"
	.zero	44
	.zero	1

	/* #159 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/activity/result/ActivityResultCallback"
	.zero	54
	.zero	1

	/* #160 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/activity/result/ActivityResultCaller"
	.zero	56
	.zero	1

	/* #161 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	33554456
	/* java_name */
	.ascii	"androidx/activity/result/ActivityResultLauncher"
	.zero	54
	.zero	1

	/* #162 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	33554458
	/* java_name */
	.ascii	"androidx/activity/result/ActivityResultRegistry"
	.zero	54
	.zero	1

	/* #163 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/activity/result/ActivityResultRegistryOwner"
	.zero	49
	.zero	1

	/* #164 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	33554467
	/* java_name */
	.ascii	"androidx/activity/result/contract/ActivityResultContract"
	.zero	45
	.zero	1

	/* #165 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	33554468
	/* java_name */
	.ascii	"androidx/activity/result/contract/ActivityResultContract$SynchronousResult"
	.zero	27
	.zero	1

	/* #166 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554475
	/* java_name */
	.ascii	"androidx/appcompat/app/ActionBar"
	.zero	69
	.zero	1

	/* #167 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554476
	/* java_name */
	.ascii	"androidx/appcompat/app/ActionBar$LayoutParams"
	.zero	56
	.zero	1

	/* #168 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/app/ActionBar$OnMenuVisibilityListener"
	.zero	44
	.zero	1

	/* #169 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/app/ActionBar$OnNavigationListener"
	.zero	48
	.zero	1

	/* #170 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554483
	/* java_name */
	.ascii	"androidx/appcompat/app/ActionBar$Tab"
	.zero	65
	.zero	1

	/* #171 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/app/ActionBar$TabListener"
	.zero	57
	.zero	1

	/* #172 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554490
	/* java_name */
	.ascii	"androidx/appcompat/app/ActionBarDrawerToggle"
	.zero	57
	.zero	1

	/* #173 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/app/ActionBarDrawerToggle$Delegate"
	.zero	48
	.zero	1

	/* #174 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/app/ActionBarDrawerToggle$DelegateProvider"
	.zero	40
	.zero	1

	/* #175 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554495
	/* java_name */
	.ascii	"androidx/appcompat/app/AppCompatActivity"
	.zero	61
	.zero	1

	/* #176 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/app/AppCompatCallback"
	.zero	61
	.zero	1

	/* #177 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554496
	/* java_name */
	.ascii	"androidx/appcompat/app/AppCompatDelegate"
	.zero	61
	.zero	1

	/* #178 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554474
	/* java_name */
	.ascii	"androidx/appcompat/graphics/drawable/DrawerArrowDrawable"
	.zero	45
	.zero	1

	/* #179 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554513
	/* java_name */
	.ascii	"androidx/appcompat/view/ActionMode"
	.zero	67
	.zero	1

	/* #180 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/view/ActionMode$Callback"
	.zero	58
	.zero	1

	/* #181 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554517
	/* java_name */
	.ascii	"androidx/appcompat/view/menu/MenuBuilder"
	.zero	61
	.zero	1

	/* #182 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/view/menu/MenuBuilder$Callback"
	.zero	52
	.zero	1

	/* #183 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554528
	/* java_name */
	.ascii	"androidx/appcompat/view/menu/MenuItemImpl"
	.zero	60
	.zero	1

	/* #184 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/view/menu/MenuPresenter"
	.zero	59
	.zero	1

	/* #185 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/view/menu/MenuPresenter$Callback"
	.zero	50
	.zero	1

	/* #186 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/view/menu/MenuView"
	.zero	64
	.zero	1

	/* #187 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/view/menu/MenuView$ItemView"
	.zero	55
	.zero	1

	/* #188 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554529
	/* java_name */
	.ascii	"androidx/appcompat/view/menu/SubMenuBuilder"
	.zero	58
	.zero	1

	/* #189 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/widget/DecorToolbar"
	.zero	63
	.zero	1

	/* #190 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554511
	/* java_name */
	.ascii	"androidx/appcompat/widget/ScrollingTabContainerView"
	.zero	50
	.zero	1

	/* #191 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554512
	/* java_name */
	.ascii	"androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener"
	.zero	27
	.zero	1

	/* #192 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554500
	/* java_name */
	.ascii	"androidx/appcompat/widget/Toolbar"
	.zero	68
	.zero	1

	/* #193 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/appcompat/widget/Toolbar$OnMenuItemClickListener"
	.zero	44
	.zero	1

	/* #194 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554501
	/* java_name */
	.ascii	"androidx/appcompat/widget/Toolbar_NavigationOnClickEventDispatcher"
	.zero	35
	.zero	1

	/* #195 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554474
	/* java_name */
	.ascii	"androidx/core/app/ActivityCompat"
	.zero	69
	.zero	1

	/* #196 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/app/ActivityCompat$OnRequestPermissionsResultCallback"
	.zero	34
	.zero	1

	/* #197 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/app/ActivityCompat$PermissionCompatDelegate"
	.zero	44
	.zero	1

	/* #198 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/app/ActivityCompat$RequestPermissionsRequestCodeValidator"
	.zero	30
	.zero	1

	/* #199 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554481
	/* java_name */
	.ascii	"androidx/core/app/ActivityOptionsCompat"
	.zero	62
	.zero	1

	/* #200 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554482
	/* java_name */
	.ascii	"androidx/core/app/ComponentActivity"
	.zero	66
	.zero	1

	/* #201 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554483
	/* java_name */
	.ascii	"androidx/core/app/ComponentActivity$ExtraData"
	.zero	56
	.zero	1

	/* #202 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554484
	/* java_name */
	.ascii	"androidx/core/app/SharedElementCallback"
	.zero	62
	.zero	1

	/* #203 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/app/SharedElementCallback$OnSharedElementsReadyListener"
	.zero	32
	.zero	1

	/* #204 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554488
	/* java_name */
	.ascii	"androidx/core/app/TaskStackBuilder"
	.zero	67
	.zero	1

	/* #205 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/app/TaskStackBuilder$SupportParentable"
	.zero	49
	.zero	1

	/* #206 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554470
	/* java_name */
	.ascii	"androidx/core/content/ContextCompat"
	.zero	66
	.zero	1

	/* #207 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554471
	/* java_name */
	.ascii	"androidx/core/content/LocusIdCompat"
	.zero	66
	.zero	1

	/* #208 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554472
	/* java_name */
	.ascii	"androidx/core/content/PermissionChecker"
	.zero	62
	.zero	1

	/* #209 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554473
	/* java_name */
	.ascii	"androidx/core/content/pm/PackageInfoCompat"
	.zero	59
	.zero	1

	/* #210 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/internal/view/SupportMenu"
	.zero	62
	.zero	1

	/* #211 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/internal/view/SupportMenuItem"
	.zero	58
	.zero	1

	/* #212 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554465
	/* java_name */
	.ascii	"androidx/core/util/Pair"
	.zero	78
	.zero	1

	/* #213 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554491
	/* java_name */
	.ascii	"androidx/core/view/ActionProvider"
	.zero	68
	.zero	1

	/* #214 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/view/ActionProvider$SubUiVisibilityListener"
	.zero	44
	.zero	1

	/* #215 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/view/ActionProvider$VisibilityListener"
	.zero	49
	.zero	1

	/* #216 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554505
	/* java_name */
	.ascii	"androidx/core/view/DragAndDropPermissionsCompat"
	.zero	54
	.zero	1

	/* #217 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554510
	/* java_name */
	.ascii	"androidx/core/view/KeyEventDispatcher"
	.zero	64
	.zero	1

	/* #218 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/view/KeyEventDispatcher$Component"
	.zero	54
	.zero	1

	/* #219 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554513
	/* java_name */
	.ascii	"androidx/core/view/ViewPropertyAnimatorCompat"
	.zero	56
	.zero	1

	/* #220 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/view/ViewPropertyAnimatorListener"
	.zero	54
	.zero	1

	/* #221 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/core/view/ViewPropertyAnimatorUpdateListener"
	.zero	48
	.zero	1

	/* #222 */
	/* module_index */
	.long	14
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/customview/widget/Openable"
	.zero	66
	.zero	1

	/* #223 */
	/* module_index */
	.long	10
	/* type_token_id */
	.long	33554454
	/* java_name */
	.ascii	"androidx/drawerlayout/widget/DrawerLayout"
	.zero	60
	.zero	1

	/* #224 */
	/* module_index */
	.long	10
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/drawerlayout/widget/DrawerLayout$DrawerListener"
	.zero	45
	.zero	1

	/* #225 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	33554468
	/* java_name */
	.ascii	"androidx/fragment/app/Fragment"
	.zero	71
	.zero	1

	/* #226 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	33554469
	/* java_name */
	.ascii	"androidx/fragment/app/Fragment$SavedState"
	.zero	60
	.zero	1

	/* #227 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	33554467
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentActivity"
	.zero	63
	.zero	1

	/* #228 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	33554470
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentFactory"
	.zero	64
	.zero	1

	/* #229 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	33554471
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentManager"
	.zero	64
	.zero	1

	/* #230 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentManager$BackStackEntry"
	.zero	49
	.zero	1

	/* #231 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	33554474
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks"
	.zero	37
	.zero	1

	/* #232 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentManager$OnBackStackChangedListener"
	.zero	37
	.zero	1

	/* #233 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentOnAttachListener"
	.zero	55
	.zero	1

	/* #234 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentResultListener"
	.zero	57
	.zero	1

	/* #235 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentResultOwner"
	.zero	60
	.zero	1

	/* #236 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	33554484
	/* java_name */
	.ascii	"androidx/fragment/app/FragmentTransaction"
	.zero	60
	.zero	1

	/* #237 */
	/* module_index */
	.long	0
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/lifecycle/HasDefaultViewModelProviderFactory"
	.zero	48
	.zero	1

	/* #238 */
	/* module_index */
	.long	18
	/* type_token_id */
	.long	33554436
	/* java_name */
	.ascii	"androidx/lifecycle/Lifecycle"
	.zero	73
	.zero	1

	/* #239 */
	/* module_index */
	.long	18
	/* type_token_id */
	.long	33554437
	/* java_name */
	.ascii	"androidx/lifecycle/Lifecycle$State"
	.zero	67
	.zero	1

	/* #240 */
	/* module_index */
	.long	18
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/lifecycle/LifecycleObserver"
	.zero	65
	.zero	1

	/* #241 */
	/* module_index */
	.long	18
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/lifecycle/LifecycleOwner"
	.zero	68
	.zero	1

	/* #242 */
	/* module_index */
	.long	7
	/* type_token_id */
	.long	33554441
	/* java_name */
	.ascii	"androidx/lifecycle/LiveData"
	.zero	74
	.zero	1

	/* #243 */
	/* module_index */
	.long	7
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/lifecycle/Observer"
	.zero	74
	.zero	1

	/* #244 */
	/* module_index */
	.long	0
	/* type_token_id */
	.long	33554441
	/* java_name */
	.ascii	"androidx/lifecycle/ViewModelProvider"
	.zero	65
	.zero	1

	/* #245 */
	/* module_index */
	.long	0
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/lifecycle/ViewModelProvider$Factory"
	.zero	57
	.zero	1

	/* #246 */
	/* module_index */
	.long	0
	/* type_token_id */
	.long	33554444
	/* java_name */
	.ascii	"androidx/lifecycle/ViewModelStore"
	.zero	68
	.zero	1

	/* #247 */
	/* module_index */
	.long	0
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/lifecycle/ViewModelStoreOwner"
	.zero	63
	.zero	1

	/* #248 */
	/* module_index */
	.long	2
	/* type_token_id */
	.long	33554452
	/* java_name */
	.ascii	"androidx/loader/app/LoaderManager"
	.zero	68
	.zero	1

	/* #249 */
	/* module_index */
	.long	2
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/loader/app/LoaderManager$LoaderCallbacks"
	.zero	52
	.zero	1

	/* #250 */
	/* module_index */
	.long	2
	/* type_token_id */
	.long	33554447
	/* java_name */
	.ascii	"androidx/loader/content/Loader"
	.zero	71
	.zero	1

	/* #251 */
	/* module_index */
	.long	2
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/loader/content/Loader$OnLoadCanceledListener"
	.zero	48
	.zero	1

	/* #252 */
	/* module_index */
	.long	2
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/loader/content/Loader$OnLoadCompleteListener"
	.zero	48
	.zero	1

	/* #253 */
	/* module_index */
	.long	8
	/* type_token_id */
	.long	33554437
	/* java_name */
	.ascii	"androidx/savedstate/SavedStateRegistry"
	.zero	63
	.zero	1

	/* #254 */
	/* module_index */
	.long	8
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/savedstate/SavedStateRegistry$SavedStateProvider"
	.zero	44
	.zero	1

	/* #255 */
	/* module_index */
	.long	8
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"androidx/savedstate/SavedStateRegistryOwner"
	.zero	58
	.zero	1

	/* #256 */
	/* module_index */
	.long	4
	/* type_token_id */
	.long	33554436
	/* java_name */
	.ascii	"com/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable"
	.zero	29
	.zero	1

	/* #257 */
	/* module_index */
	.long	4
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/common/internal/safeparcel/SafeParcelable"
	.zero	37
	.zero	1

	/* #258 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554444
	/* java_name */
	.ascii	"com/google/android/gms/maps/CameraUpdate"
	.zero	61
	.zero	1

	/* #259 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554445
	/* java_name */
	.ascii	"com/google/android/gms/maps/CameraUpdateFactory"
	.zero	54
	.zero	1

	/* #260 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554446
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap"
	.zero	64
	.zero	1

	/* #261 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$CancelableCallback"
	.zero	45
	.zero	1

	/* #262 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$InfoWindowAdapter"
	.zero	46
	.zero	1

	/* #263 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnCameraChangeListener"
	.zero	41
	.zero	1

	/* #264 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnCameraIdleListener"
	.zero	43
	.zero	1

	/* #265 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnCameraMoveCanceledListener"
	.zero	35
	.zero	1

	/* #266 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnCameraMoveListener"
	.zero	43
	.zero	1

	/* #267 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnCameraMoveStartedListener"
	.zero	36
	.zero	1

	/* #268 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnCircleClickListener"
	.zero	42
	.zero	1

	/* #269 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnGroundOverlayClickListener"
	.zero	35
	.zero	1

	/* #270 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnIndoorStateChangeListener"
	.zero	36
	.zero	1

	/* #271 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnInfoWindowClickListener"
	.zero	38
	.zero	1

	/* #272 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnInfoWindowCloseListener"
	.zero	38
	.zero	1

	/* #273 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnInfoWindowLongClickListener"
	.zero	34
	.zero	1

	/* #274 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnMapClickListener"
	.zero	45
	.zero	1

	/* #275 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnMapLoadedCallback"
	.zero	44
	.zero	1

	/* #276 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnMapLongClickListener"
	.zero	41
	.zero	1

	/* #277 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnMarkerClickListener"
	.zero	42
	.zero	1

	/* #278 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnMarkerDragListener"
	.zero	43
	.zero	1

	/* #279 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnMyLocationButtonClickListener"
	.zero	32
	.zero	1

	/* #280 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnMyLocationChangeListener"
	.zero	37
	.zero	1

	/* #281 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnMyLocationClickListener"
	.zero	38
	.zero	1

	/* #282 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnPoiClickListener"
	.zero	45
	.zero	1

	/* #283 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnPolygonClickListener"
	.zero	41
	.zero	1

	/* #284 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$OnPolylineClickListener"
	.zero	40
	.zero	1

	/* #285 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMap$SnapshotReadyCallback"
	.zero	42
	.zero	1

	/* #286 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554586
	/* java_name */
	.ascii	"com/google/android/gms/maps/GoogleMapOptions"
	.zero	57
	.zero	1

	/* #287 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/LocationSource"
	.zero	59
	.zero	1

	/* #288 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/LocationSource$OnLocationChangedListener"
	.zero	33
	.zero	1

	/* #289 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554593
	/* java_name */
	.ascii	"com/google/android/gms/maps/MapFragment"
	.zero	62
	.zero	1

	/* #290 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/OnMapReadyCallback"
	.zero	55
	.zero	1

	/* #291 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554594
	/* java_name */
	.ascii	"com/google/android/gms/maps/Projection"
	.zero	63
	.zero	1

	/* #292 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554595
	/* java_name */
	.ascii	"com/google/android/gms/maps/UiSettings"
	.zero	63
	.zero	1

	/* #293 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554598
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/BitmapDescriptor"
	.zero	51
	.zero	1

	/* #294 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554599
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/BitmapDescriptorFactory"
	.zero	44
	.zero	1

	/* #295 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554600
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/CameraPosition"
	.zero	53
	.zero	1

	/* #296 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554601
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/CameraPosition$Builder"
	.zero	45
	.zero	1

	/* #297 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554602
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/Cap"
	.zero	64
	.zero	1

	/* #298 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554603
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/Circle"
	.zero	61
	.zero	1

	/* #299 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554604
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/CircleOptions"
	.zero	54
	.zero	1

	/* #300 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554605
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/GroundOverlay"
	.zero	54
	.zero	1

	/* #301 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554606
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/GroundOverlayOptions"
	.zero	47
	.zero	1

	/* #302 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554607
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/IndoorBuilding"
	.zero	53
	.zero	1

	/* #303 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554608
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/IndoorLevel"
	.zero	56
	.zero	1

	/* #304 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554611
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/LatLng"
	.zero	61
	.zero	1

	/* #305 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554612
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/LatLngBounds"
	.zero	55
	.zero	1

	/* #306 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554613
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/LatLngBounds$Builder"
	.zero	47
	.zero	1

	/* #307 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554614
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/MapStyleOptions"
	.zero	52
	.zero	1

	/* #308 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554615
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/Marker"
	.zero	61
	.zero	1

	/* #309 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554597
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/MarkerOptions"
	.zero	54
	.zero	1

	/* #310 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554616
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/PatternItem"
	.zero	56
	.zero	1

	/* #311 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554617
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/PointOfInterest"
	.zero	52
	.zero	1

	/* #312 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554596
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/Polygon"
	.zero	60
	.zero	1

	/* #313 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554618
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/PolygonOptions"
	.zero	53
	.zero	1

	/* #314 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554619
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/Polyline"
	.zero	59
	.zero	1

	/* #315 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554620
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/PolylineOptions"
	.zero	52
	.zero	1

	/* #316 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554621
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/Tile"
	.zero	63
	.zero	1

	/* #317 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554622
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/TileOverlay"
	.zero	56
	.zero	1

	/* #318 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554623
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/TileOverlayOptions"
	.zero	49
	.zero	1

	/* #319 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/TileProvider"
	.zero	55
	.zero	1

	/* #320 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554624
	/* java_name */
	.ascii	"com/google/android/gms/maps/model/VisibleRegion"
	.zero	54
	.zero	1

	/* #321 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	33554443
	/* java_name */
	.ascii	"com/google/android/gms/tasks/CancellationToken"
	.zero	55
	.zero	1

	/* #322 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/tasks/Continuation"
	.zero	60
	.zero	1

	/* #323 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/tasks/OnCanceledListener"
	.zero	54
	.zero	1

	/* #324 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/tasks/OnCompleteListener"
	.zero	54
	.zero	1

	/* #325 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/tasks/OnFailureListener"
	.zero	55
	.zero	1

	/* #326 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/tasks/OnSuccessListener"
	.zero	55
	.zero	1

	/* #327 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/tasks/OnTokenCanceledListener"
	.zero	49
	.zero	1

	/* #328 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/gms/tasks/SuccessContinuation"
	.zero	53
	.zero	1

	/* #329 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	33554441
	/* java_name */
	.ascii	"com/google/android/gms/tasks/Task"
	.zero	68
	.zero	1

	/* #330 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	33554442
	/* java_name */
	.ascii	"com/google/android/gms/tasks/TaskCompletionSource"
	.zero	52
	.zero	1

	/* #331 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554456
	/* java_name */
	.ascii	"com/google/android/material/badge/BadgeDrawable"
	.zero	54
	.zero	1

	/* #332 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554457
	/* java_name */
	.ascii	"com/google/android/material/badge/BadgeDrawable$SavedState"
	.zero	43
	.zero	1

	/* #333 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554480
	/* java_name */
	.ascii	"com/google/android/material/bottomnavigation/BottomNavigationView"
	.zero	36
	.zero	1

	/* #334 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemReselectedListener"
	.zero	1
	.zero	1

	/* #335 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemSelectedListener"
	.zero	3
	.zero	1

	/* #336 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554477
	/* java_name */
	.ascii	"com/google/android/material/internal/TextDrawableHelper"
	.zero	46
	.zero	1

	/* #337 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/material/internal/TextDrawableHelper$TextDrawableDelegate"
	.zero	25
	.zero	1

	/* #338 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554471
	/* java_name */
	.ascii	"com/google/android/material/navigation/NavigationBarItemView"
	.zero	41
	.zero	1

	/* #339 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554473
	/* java_name */
	.ascii	"com/google/android/material/navigation/NavigationBarMenuView"
	.zero	41
	.zero	1

	/* #340 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554475
	/* java_name */
	.ascii	"com/google/android/material/navigation/NavigationBarPresenter"
	.zero	40
	.zero	1

	/* #341 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554458
	/* java_name */
	.ascii	"com/google/android/material/navigation/NavigationBarView"
	.zero	45
	.zero	1

	/* #342 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/material/navigation/NavigationBarView$OnItemReselectedListener"
	.zero	20
	.zero	1

	/* #343 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener"
	.zero	22
	.zero	1

	/* #344 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554453
	/* java_name */
	.ascii	"com/google/android/material/resources/TextAppearance"
	.zero	49
	.zero	1

	/* #345 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554454
	/* java_name */
	.ascii	"com/google/android/material/resources/TextAppearanceFontCallback"
	.zero	37
	.zero	1

	/* #346 */
	/* module_index */
	.long	13
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"com/google/common/util/concurrent/ListenableFuture"
	.zero	51
	.zero	1

	/* #347 */
	/* module_index */
	.long	3
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"crc6495d4f5d63cc5c882/AwaitableTaskCompleteListener_1"
	.zero	48
	.zero	1

	/* #348 */
	/* module_index */
	.long	6
	/* type_token_id */
	.long	33554465
	/* java_name */
	.ascii	"crc64a0e0a82d0db9a07d/ActivityLifecycleContextListener"
	.zero	47
	.zero	1

	/* #349 */
	/* module_index */
	.long	6
	/* type_token_id */
	.long	33554466
	/* java_name */
	.ascii	"crc64a0e0a82d0db9a07d/IntermediateActivity"
	.zero	59
	.zero	1

	/* #350 */
	/* module_index */
	.long	17
	/* type_token_id */
	.long	33554437
	/* java_name */
	.ascii	"crc64b86ecd7ab6705437/MainActivity"
	.zero	67
	.zero	1

	/* #351 */
	/* module_index */
	.long	17
	/* type_token_id */
	.long	33554438
	/* java_name */
	.ascii	"crc64b86ecd7ab6705437/MyListViewAdapter"
	.zero	62
	.zero	1

	/* #352 */
	/* module_index */
	.long	17
	/* type_token_id */
	.long	33554440
	/* java_name */
	.ascii	"crc64b86ecd7ab6705437/Second_activity"
	.zero	64
	.zero	1

	/* #353 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/io/Closeable"
	.zero	84
	.zero	1

	/* #354 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555071
	/* java_name */
	.ascii	"java/io/File"
	.zero	89
	.zero	1

	/* #355 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555072
	/* java_name */
	.ascii	"java/io/FileDescriptor"
	.zero	79
	.zero	1

	/* #356 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555073
	/* java_name */
	.ascii	"java/io/FileInputStream"
	.zero	78
	.zero	1

	/* #357 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/io/Flushable"
	.zero	84
	.zero	1

	/* #358 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555081
	/* java_name */
	.ascii	"java/io/IOException"
	.zero	82
	.zero	1

	/* #359 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555078
	/* java_name */
	.ascii	"java/io/InputStream"
	.zero	82
	.zero	1

	/* #360 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555080
	/* java_name */
	.ascii	"java/io/InterruptedIOException"
	.zero	71
	.zero	1

	/* #361 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555084
	/* java_name */
	.ascii	"java/io/OutputStream"
	.zero	81
	.zero	1

	/* #362 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555086
	/* java_name */
	.ascii	"java/io/PrintWriter"
	.zero	82
	.zero	1

	/* #363 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/io/Serializable"
	.zero	81
	.zero	1

	/* #364 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555087
	/* java_name */
	.ascii	"java/io/StringWriter"
	.zero	81
	.zero	1

	/* #365 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555088
	/* java_name */
	.ascii	"java/io/Writer"
	.zero	87
	.zero	1

	/* #366 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/Appendable"
	.zero	81
	.zero	1

	/* #367 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555013
	/* java_name */
	.ascii	"java/lang/Boolean"
	.zero	84
	.zero	1

	/* #368 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555014
	/* java_name */
	.ascii	"java/lang/Byte"
	.zero	87
	.zero	1

	/* #369 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/CharSequence"
	.zero	79
	.zero	1

	/* #370 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555015
	/* java_name */
	.ascii	"java/lang/Character"
	.zero	82
	.zero	1

	/* #371 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555016
	/* java_name */
	.ascii	"java/lang/Class"
	.zero	86
	.zero	1

	/* #372 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555017
	/* java_name */
	.ascii	"java/lang/ClassCastException"
	.zero	73
	.zero	1

	/* #373 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555018
	/* java_name */
	.ascii	"java/lang/ClassLoader"
	.zero	80
	.zero	1

	/* #374 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555020
	/* java_name */
	.ascii	"java/lang/ClassNotFoundException"
	.zero	69
	.zero	1

	/* #375 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/Cloneable"
	.zero	82
	.zero	1

	/* #376 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/Comparable"
	.zero	81
	.zero	1

	/* #377 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555021
	/* java_name */
	.ascii	"java/lang/Double"
	.zero	85
	.zero	1

	/* #378 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555022
	/* java_name */
	.ascii	"java/lang/Enum"
	.zero	87
	.zero	1

	/* #379 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555024
	/* java_name */
	.ascii	"java/lang/Error"
	.zero	86
	.zero	1

	/* #380 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555025
	/* java_name */
	.ascii	"java/lang/Exception"
	.zero	82
	.zero	1

	/* #381 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555026
	/* java_name */
	.ascii	"java/lang/Float"
	.zero	86
	.zero	1

	/* #382 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555038
	/* java_name */
	.ascii	"java/lang/IllegalArgumentException"
	.zero	67
	.zero	1

	/* #383 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555039
	/* java_name */
	.ascii	"java/lang/IllegalStateException"
	.zero	70
	.zero	1

	/* #384 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555040
	/* java_name */
	.ascii	"java/lang/IndexOutOfBoundsException"
	.zero	66
	.zero	1

	/* #385 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555041
	/* java_name */
	.ascii	"java/lang/Integer"
	.zero	84
	.zero	1

	/* #386 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/Iterable"
	.zero	83
	.zero	1

	/* #387 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555044
	/* java_name */
	.ascii	"java/lang/LinkageError"
	.zero	79
	.zero	1

	/* #388 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555045
	/* java_name */
	.ascii	"java/lang/Long"
	.zero	87
	.zero	1

	/* #389 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555046
	/* java_name */
	.ascii	"java/lang/NoClassDefFoundError"
	.zero	71
	.zero	1

	/* #390 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555047
	/* java_name */
	.ascii	"java/lang/NullPointerException"
	.zero	71
	.zero	1

	/* #391 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555048
	/* java_name */
	.ascii	"java/lang/Number"
	.zero	85
	.zero	1

	/* #392 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555050
	/* java_name */
	.ascii	"java/lang/Object"
	.zero	85
	.zero	1

	/* #393 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555051
	/* java_name */
	.ascii	"java/lang/ReflectiveOperationException"
	.zero	63
	.zero	1

	/* #394 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/Runnable"
	.zero	83
	.zero	1

	/* #395 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555052
	/* java_name */
	.ascii	"java/lang/RuntimeException"
	.zero	75
	.zero	1

	/* #396 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555053
	/* java_name */
	.ascii	"java/lang/SecurityException"
	.zero	74
	.zero	1

	/* #397 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555054
	/* java_name */
	.ascii	"java/lang/Short"
	.zero	86
	.zero	1

	/* #398 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555055
	/* java_name */
	.ascii	"java/lang/String"
	.zero	85
	.zero	1

	/* #399 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555057
	/* java_name */
	.ascii	"java/lang/Thread"
	.zero	85
	.zero	1

	/* #400 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555059
	/* java_name */
	.ascii	"java/lang/Throwable"
	.zero	82
	.zero	1

	/* #401 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555060
	/* java_name */
	.ascii	"java/lang/UnsupportedOperationException"
	.zero	62
	.zero	1

	/* #402 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/annotation/Annotation"
	.zero	70
	.zero	1

	/* #403 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/reflect/AnnotatedElement"
	.zero	67
	.zero	1

	/* #404 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/reflect/GenericDeclaration"
	.zero	65
	.zero	1

	/* #405 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/reflect/Type"
	.zero	79
	.zero	1

	/* #406 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/lang/reflect/TypeVariable"
	.zero	71
	.zero	1

	/* #407 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554994
	/* java_name */
	.ascii	"java/net/ConnectException"
	.zero	76
	.zero	1

	/* #408 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554995
	/* java_name */
	.ascii	"java/net/HttpURLConnection"
	.zero	75
	.zero	1

	/* #409 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554997
	/* java_name */
	.ascii	"java/net/InetSocketAddress"
	.zero	75
	.zero	1

	/* #410 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554998
	/* java_name */
	.ascii	"java/net/ProtocolException"
	.zero	75
	.zero	1

	/* #411 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554999
	/* java_name */
	.ascii	"java/net/Proxy"
	.zero	87
	.zero	1

	/* #412 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555000
	/* java_name */
	.ascii	"java/net/Proxy$Type"
	.zero	82
	.zero	1

	/* #413 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555001
	/* java_name */
	.ascii	"java/net/ProxySelector"
	.zero	79
	.zero	1

	/* #414 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555003
	/* java_name */
	.ascii	"java/net/SocketAddress"
	.zero	79
	.zero	1

	/* #415 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555005
	/* java_name */
	.ascii	"java/net/SocketException"
	.zero	77
	.zero	1

	/* #416 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555006
	/* java_name */
	.ascii	"java/net/SocketTimeoutException"
	.zero	70
	.zero	1

	/* #417 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555008
	/* java_name */
	.ascii	"java/net/URI"
	.zero	89
	.zero	1

	/* #418 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555009
	/* java_name */
	.ascii	"java/net/URL"
	.zero	89
	.zero	1

	/* #419 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555010
	/* java_name */
	.ascii	"java/net/URLConnection"
	.zero	79
	.zero	1

	/* #420 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555007
	/* java_name */
	.ascii	"java/net/UnknownServiceException"
	.zero	69
	.zero	1

	/* #421 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554970
	/* java_name */
	.ascii	"java/nio/Buffer"
	.zero	86
	.zero	1

	/* #422 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554972
	/* java_name */
	.ascii	"java/nio/ByteBuffer"
	.zero	82
	.zero	1

	/* #423 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/nio/channels/ByteChannel"
	.zero	72
	.zero	1

	/* #424 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/nio/channels/Channel"
	.zero	76
	.zero	1

	/* #425 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554974
	/* java_name */
	.ascii	"java/nio/channels/FileChannel"
	.zero	72
	.zero	1

	/* #426 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/nio/channels/GatheringByteChannel"
	.zero	63
	.zero	1

	/* #427 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/nio/channels/InterruptibleChannel"
	.zero	63
	.zero	1

	/* #428 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/nio/channels/ReadableByteChannel"
	.zero	64
	.zero	1

	/* #429 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/nio/channels/ScatteringByteChannel"
	.zero	62
	.zero	1

	/* #430 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/nio/channels/SeekableByteChannel"
	.zero	64
	.zero	1

	/* #431 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/nio/channels/WritableByteChannel"
	.zero	64
	.zero	1

	/* #432 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554992
	/* java_name */
	.ascii	"java/nio/channels/spi/AbstractInterruptibleChannel"
	.zero	51
	.zero	1

	/* #433 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554957
	/* java_name */
	.ascii	"java/security/KeyStore"
	.zero	79
	.zero	1

	/* #434 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/security/KeyStore$LoadStoreParameter"
	.zero	60
	.zero	1

	/* #435 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/security/KeyStore$ProtectionParameter"
	.zero	59
	.zero	1

	/* #436 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/security/Principal"
	.zero	78
	.zero	1

	/* #437 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554962
	/* java_name */
	.ascii	"java/security/SecureRandom"
	.zero	75
	.zero	1

	/* #438 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554963
	/* java_name */
	.ascii	"java/security/cert/Certificate"
	.zero	71
	.zero	1

	/* #439 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554965
	/* java_name */
	.ascii	"java/security/cert/CertificateFactory"
	.zero	64
	.zero	1

	/* #440 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554968
	/* java_name */
	.ascii	"java/security/cert/X509Certificate"
	.zero	67
	.zero	1

	/* #441 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/security/cert/X509Extension"
	.zero	69
	.zero	1

	/* #442 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554898
	/* java_name */
	.ascii	"java/util/ArrayList"
	.zero	82
	.zero	1

	/* #443 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554887
	/* java_name */
	.ascii	"java/util/Collection"
	.zero	81
	.zero	1

	/* #444 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/Comparator"
	.zero	81
	.zero	1

	/* #445 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/Enumeration"
	.zero	80
	.zero	1

	/* #446 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554889
	/* java_name */
	.ascii	"java/util/HashMap"
	.zero	84
	.zero	1

	/* #447 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554907
	/* java_name */
	.ascii	"java/util/HashSet"
	.zero	84
	.zero	1

	/* #448 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/Iterator"
	.zero	83
	.zero	1

	/* #449 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554938
	/* java_name */
	.ascii	"java/util/Random"
	.zero	85
	.zero	1

	/* #450 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/Spliterator"
	.zero	80
	.zero	1

	/* #451 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/concurrent/Executor"
	.zero	72
	.zero	1

	/* #452 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/concurrent/Future"
	.zero	74
	.zero	1

	/* #453 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554954
	/* java_name */
	.ascii	"java/util/concurrent/TimeUnit"
	.zero	72
	.zero	1

	/* #454 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/function/Consumer"
	.zero	74
	.zero	1

	/* #455 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/function/Function"
	.zero	74
	.zero	1

	/* #456 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/function/ToDoubleFunction"
	.zero	66
	.zero	1

	/* #457 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/function/ToIntFunction"
	.zero	69
	.zero	1

	/* #458 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"java/util/function/ToLongFunction"
	.zero	68
	.zero	1

	/* #459 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554565
	/* java_name */
	.ascii	"javax/net/SocketFactory"
	.zero	78
	.zero	1

	/* #460 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"javax/net/ssl/HostnameVerifier"
	.zero	71
	.zero	1

	/* #461 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554567
	/* java_name */
	.ascii	"javax/net/ssl/HttpsURLConnection"
	.zero	69
	.zero	1

	/* #462 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"javax/net/ssl/KeyManager"
	.zero	77
	.zero	1

	/* #463 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554581
	/* java_name */
	.ascii	"javax/net/ssl/KeyManagerFactory"
	.zero	70
	.zero	1

	/* #464 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554582
	/* java_name */
	.ascii	"javax/net/ssl/SSLContext"
	.zero	77
	.zero	1

	/* #465 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"javax/net/ssl/SSLSession"
	.zero	77
	.zero	1

	/* #466 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"javax/net/ssl/SSLSessionContext"
	.zero	70
	.zero	1

	/* #467 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554583
	/* java_name */
	.ascii	"javax/net/ssl/SSLSocketFactory"
	.zero	71
	.zero	1

	/* #468 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"javax/net/ssl/TrustManager"
	.zero	75
	.zero	1

	/* #469 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554585
	/* java_name */
	.ascii	"javax/net/ssl/TrustManagerFactory"
	.zero	68
	.zero	1

	/* #470 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"javax/net/ssl/X509TrustManager"
	.zero	71
	.zero	1

	/* #471 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554564
	/* java_name */
	.ascii	"javax/security/auth/Subject"
	.zero	74
	.zero	1

	/* #472 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554560
	/* java_name */
	.ascii	"javax/security/cert/Certificate"
	.zero	70
	.zero	1

	/* #473 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554562
	/* java_name */
	.ascii	"javax/security/cert/X509Certificate"
	.zero	66
	.zero	1

	/* #474 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555112
	/* java_name */
	.ascii	"mono/android/TypeManager"
	.zero	77
	.zero	1

	/* #475 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554883
	/* java_name */
	.ascii	"mono/android/runtime/InputStreamAdapter"
	.zero	62
	.zero	1

	/* #476 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	0
	/* java_name */
	.ascii	"mono/android/runtime/JavaArray"
	.zero	71
	.zero	1

	/* #477 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554904
	/* java_name */
	.ascii	"mono/android/runtime/JavaObject"
	.zero	70
	.zero	1

	/* #478 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554922
	/* java_name */
	.ascii	"mono/android/runtime/OutputStreamAdapter"
	.zero	61
	.zero	1

	/* #479 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554677
	/* java_name */
	.ascii	"mono/android/view/View_OnClickListenerImplementor"
	.zero	52
	.zero	1

	/* #480 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554601
	/* java_name */
	.ascii	"mono/android/widget/AdapterView_OnItemClickListenerImplementor"
	.zero	39
	.zero	1

	/* #481 */
	/* module_index */
	.long	5
	/* type_token_id */
	.long	33554455
	/* java_name */
	.ascii	"mono/androidx/activity/contextaware/OnContextAvailableListenerImplementor"
	.zero	28
	.zero	1

	/* #482 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554480
	/* java_name */
	.ascii	"mono/androidx/appcompat/app/ActionBar_OnMenuVisibilityListenerImplementor"
	.zero	28
	.zero	1

	/* #483 */
	/* module_index */
	.long	15
	/* type_token_id */
	.long	33554506
	/* java_name */
	.ascii	"mono/androidx/appcompat/widget/Toolbar_OnMenuItemClickListenerImplementor"
	.zero	28
	.zero	1

	/* #484 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554495
	/* java_name */
	.ascii	"mono/androidx/core/view/ActionProvider_SubUiVisibilityListenerImplementor"
	.zero	28
	.zero	1

	/* #485 */
	/* module_index */
	.long	12
	/* type_token_id */
	.long	33554499
	/* java_name */
	.ascii	"mono/androidx/core/view/ActionProvider_VisibilityListenerImplementor"
	.zero	33
	.zero	1

	/* #486 */
	/* module_index */
	.long	10
	/* type_token_id */
	.long	33554461
	/* java_name */
	.ascii	"mono/androidx/drawerlayout/widget/DrawerLayout_DrawerListenerImplementor"
	.zero	29
	.zero	1

	/* #487 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	33554478
	/* java_name */
	.ascii	"mono/androidx/fragment/app/FragmentManager_OnBackStackChangedListenerImplementor"
	.zero	21
	.zero	1

	/* #488 */
	/* module_index */
	.long	16
	/* type_token_id */
	.long	33554489
	/* java_name */
	.ascii	"mono/androidx/fragment/app/FragmentOnAttachListenerImplementor"
	.zero	39
	.zero	1

	/* #489 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554454
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnCameraChangeListenerImplementor"
	.zero	25
	.zero	1

	/* #490 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554457
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnCameraIdleListenerImplementor"
	.zero	27
	.zero	1

	/* #491 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554460
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnCameraMoveCanceledListenerImplementor"
	.zero	19
	.zero	1

	/* #492 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554463
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnCameraMoveListenerImplementor"
	.zero	27
	.zero	1

	/* #493 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554467
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnCameraMoveStartedListenerImplementor"
	.zero	20
	.zero	1

	/* #494 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554471
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnCircleClickListenerImplementor"
	.zero	26
	.zero	1

	/* #495 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554475
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnGroundOverlayClickListenerImplementor"
	.zero	19
	.zero	1

	/* #496 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554479
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnIndoorStateChangeListenerImplementor"
	.zero	20
	.zero	1

	/* #497 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554483
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnInfoWindowClickListenerImplementor"
	.zero	22
	.zero	1

	/* #498 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554487
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnInfoWindowCloseListenerImplementor"
	.zero	22
	.zero	1

	/* #499 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554491
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnInfoWindowLongClickListenerImplementor"
	.zero	18
	.zero	1

	/* #500 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554495
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnMapClickListenerImplementor"
	.zero	29
	.zero	1

	/* #501 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554501
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnMapLongClickListenerImplementor"
	.zero	25
	.zero	1

	/* #502 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554505
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnMarkerClickListenerImplementor"
	.zero	26
	.zero	1

	/* #503 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554511
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnMarkerDragListenerImplementor"
	.zero	27
	.zero	1

	/* #504 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554515
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnMyLocationButtonClickListenerImplementor"
	.zero	16
	.zero	1

	/* #505 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554519
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnMyLocationChangeListenerImplementor"
	.zero	21
	.zero	1

	/* #506 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554523
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnMyLocationClickListenerImplementor"
	.zero	22
	.zero	1

	/* #507 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554527
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnPoiClickListenerImplementor"
	.zero	29
	.zero	1

	/* #508 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554531
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnPolygonClickListenerImplementor"
	.zero	25
	.zero	1

	/* #509 */
	/* module_index */
	.long	11
	/* type_token_id */
	.long	33554535
	/* java_name */
	.ascii	"mono/com/google/android/gms/maps/GoogleMap_OnPolylineClickListenerImplementor"
	.zero	24
	.zero	1

	/* #510 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554463
	/* java_name */
	.ascii	"mono/com/google/android/material/navigation/NavigationBarView_OnItemReselectedListenerImplementor"
	.zero	4
	.zero	1

	/* #511 */
	/* module_index */
	.long	9
	/* type_token_id */
	.long	33554466
	/* java_name */
	.ascii	"mono/com/google/android/material/navigation/NavigationBarView_OnItemSelectedListenerImplementor"
	.zero	6
	.zero	1

	/* #512 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33555058
	/* java_name */
	.ascii	"mono/java/lang/RunnableImplementor"
	.zero	67
	.zero	1

	/* #513 */
	/* module_index */
	.long	1
	/* type_token_id */
	.long	33554559
	/* java_name */
	.ascii	"xamarin/android/net/OldAndroidSSLSocketFactory"
	.zero	55
	.zero	1

	.size	map_java, 56540
/* Java to managed map: END */


/* java_name_width: START */
	.section	.rodata.java_name_width,"a",%progbits
	.type	java_name_width, %object
	.p2align	2
	.global	java_name_width
java_name_width:
	.size	java_name_width, 4
	.long	102
/* java_name_width: END */
