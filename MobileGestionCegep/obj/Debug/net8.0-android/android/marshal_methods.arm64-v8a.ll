; ModuleID = 'marshal_methods.arm64-v8a.ll'
source_filename = "marshal_methods.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [208 x ptr] zeroinitializer, align 8

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [416 x i64] [
	i64 120698629574877762, ; 0: Mono.Android => 0x1accec39cafe242 => 171
	i64 196720943101637631, ; 1: System.Linq.Expressions.dll => 0x2bae4a7cd73f3ff => 58
	i64 229794953483747371, ; 2: System.ValueTuple.dll => 0x330654aed93802b => 151
	i64 250930237006106389, ; 3: Microsoft.VisualStudio.DesignTools.XamlTapContract.dll => 0x37b7bb898274f15 => 206
	i64 350667413455104241, ; 4: System.ServiceProcess.dll => 0x4ddd227954be8f1 => 132
	i64 396868157601372792, ; 5: Microsoft.VisualStudio.DesignTools.TapContract => 0x581f57c947e5a78 => 205
	i64 422779754995088667, ; 6: System.IO.UnmanagedMemoryStream => 0x5de03f27ab57d1b => 56
	i64 560278790331054453, ; 7: System.Reflection.Primitives => 0x7c6829760de3975 => 95
	i64 649145001856603771, ; 8: System.Security.SecureString => 0x90239f09b62167b => 129
	i64 670564002081277297, ; 9: Microsoft.Identity.Client.dll => 0x94e526837380571 => 177
	i64 750875890346172408, ; 10: System.Threading.Thread => 0xa6ba5a4da7d1ff8 => 145
	i64 769231974326215379, ; 11: ja/Microsoft.Data.SqlClient.resources.dll => 0xaacdc67b39622d3 => 197
	i64 799765834175365804, ; 12: System.ComponentModel.dll => 0xb1956c9f18442ac => 18
	i64 937459790420187032, ; 13: Microsoft.SqlServer.Server.dll => 0xd0286b667351798 => 185
	i64 940822596282819491, ; 14: System.Transactions => 0xd0e792aa81923a3 => 150
	i64 960778385402502048, ; 15: System.Runtime.Handles.dll => 0xd555ed9e1ca1ba0 => 104
	i64 1010599046655515943, ; 16: System.Reflection.Primitives.dll => 0xe065e7a82401d27 => 95
	i64 1060858978308751610, ; 17: Azure.Core.dll => 0xeb8ed9ebee080fa => 173
	i64 1150430735170971895, ; 18: ru\Microsoft.Data.SqlClient.resources => 0xff726a88c8ea8f7 => 200
	i64 1268860745194512059, ; 19: System.Drawing.dll => 0x119be62002c19ebb => 36
	i64 1301626418029409250, ; 20: System.Diagnostics.FileVersionInfo => 0x12104e54b4e833e2 => 28
	i64 1404195534211153682, ; 21: System.IO.FileSystem.Watcher.dll => 0x137cb4660bd87f12 => 50
	i64 1425944114962822056, ; 22: System.Runtime.Serialization.dll => 0x13c9f89e19eaf3a8 => 115
	i64 1476839205573959279, ; 23: System.Net.Primitives.dll => 0x147ec96ece9b1e6f => 70
	i64 1492954217099365037, ; 24: System.Net.HttpListener => 0x14b809f350210aad => 65
	i64 1513467482682125403, ; 25: Mono.Android.Runtime => 0x1500eaa8245f6c5b => 170
	i64 1537168428375924959, ; 26: System.Threading.Thread.dll => 0x15551e8a954ae0df => 145
	i64 1651782184287836205, ; 27: System.Globalization.Calendars => 0x16ec4f2524cb982d => 40
	i64 1659332977923810219, ; 28: System.Reflection.DispatchProxy => 0x1707228d493d63ab => 89
	i64 1682513316613008342, ; 29: System.Net.dll => 0x17597cf276952bd6 => 81
	i64 1735388228521408345, ; 30: System.Net.Mail.dll => 0x181556663c69b759 => 66
	i64 1743969030606105336, ; 31: System.Memory.dll => 0x1833d297e88f2af8 => 62
	i64 1767386781656293639, ; 32: System.Private.Uri.dll => 0x188704e9f5582107 => 86
	i64 1825687700144851180, ; 33: System.Runtime.InteropServices.RuntimeInformation.dll => 0x1956254a55ef08ec => 106
	i64 1854145951182283680, ; 34: System.Runtime.CompilerServices.VisualC => 0x19bb3feb3df2e3a0 => 102
	i64 1865037103900624886, ; 35: Microsoft.Bcl.AsyncInterfaces => 0x19e1f15d56eb87f6 => 175
	i64 1875417405349196092, ; 36: System.Drawing.Primitives => 0x1a06d2319b6c713c => 35
	i64 1972385128188460614, ; 37: System.Security.Cryptography.Algorithms => 0x1b5f51d2edefbe46 => 119
	i64 2040001226662520565, ; 38: System.Threading.Tasks.Extensions.dll => 0x1c4f8a4ea894a6f5 => 142
	i64 2062890601515140263, ; 39: System.Threading.Tasks.Dataflow => 0x1ca0dc1289cd44a7 => 141
	i64 2080945842184875448, ; 40: System.IO.MemoryMappedFiles => 0x1ce10137d8416db8 => 53
	i64 2102659300918482391, ; 41: System.Drawing.Primitives.dll => 0x1d2e257e6aead5d7 => 35
	i64 2106033277907880740, ; 42: System.Threading.Tasks.Dataflow.dll => 0x1d3a221ba6d9cb24 => 141
	i64 2287834202362508563, ; 43: System.Collections.Concurrent => 0x1fc00515e8ce7513 => 8
	i64 2287887973817120656, ; 44: System.ComponentModel.DataAnnotations.dll => 0x1fc035fd8d41f790 => 14
	i64 2315304989185124968, ; 45: System.IO.FileSystem.dll => 0x20219d9ee311aa68 => 51
	i64 2316229908869312383, ; 46: Microsoft.IdentityModel.Protocols.OpenIdConnect => 0x2024e6d4884a6f7f => 183
	i64 2335503487726329082, ; 47: System.Text.Encodings.Web => 0x2069600c4d9d1cfa => 136
	i64 2337758774805907496, ; 48: System.Runtime.CompilerServices.Unsafe => 0x207163383edbc828 => 101
	i64 2497223385847772520, ; 49: System.Runtime => 0x22a7eb7046413568 => 116
	i64 2554797818648757682, ; 50: System.Runtime.Caching.dll => 0x23747714858085b2 => 191
	i64 2592350477072141967, ; 51: System.Xml.dll => 0x23f9e10627330e8f => 163
	i64 2612152650457191105, ; 52: Microsoft.IdentityModel.Tokens.dll => 0x24403afeed9892c1 => 184
	i64 2624866290265602282, ; 53: mscorlib.dll => 0x246d65fbde2db8ea => 166
	i64 2632269733008246987, ; 54: System.Net.NameResolution => 0x2487b36034f808cb => 67
	i64 2706075432581334785, ; 55: System.Net.WebSockets => 0x258de944be6c0701 => 80
	i64 2719828544407467126, ; 56: MobileGestionCegep.dll => 0x25bec5a69f5ff476 => 0
	i64 2783046991838674048, ; 57: System.Runtime.CompilerServices.Unsafe.dll => 0x269f5e7e6dc37c80 => 101
	i64 2789714023057451704, ; 58: Microsoft.IdentityModel.JsonWebTokens.dll => 0x26b70e1f9943eab8 => 180
	i64 2805351326970001192, ; 59: Microsoft.VisualStudio.DesignTools.XamlTapContract => 0x26ee9c2b2237b728 => 206
	i64 2815524396660695947, ; 60: System.Security.AccessControl => 0x2712c0857f68238b => 117
	i64 2851879596360956261, ; 61: System.Configuration.ConfigurationManager => 0x2793e9620b477965 => 187
	i64 3004558106879253741, ; 62: ja\Microsoft.Data.SqlClient.resources => 0x29b255adeb8edced => 197
	i64 3017136373564924869, ; 63: System.Net.WebProxy => 0x29df058bd93f63c5 => 78
	i64 3062772059105072826, ; 64: Microsoft.VisualStudio.DesignTools.MobileTapContracts => 0x2a8126f5e2f316ba => 204
	i64 3063847325783385934, ; 65: System.ClientModel.dll => 0x2a84f8e8eb59674e => 186
	i64 3106852385031680087, ; 66: System.Runtime.Serialization.Xml => 0x2b1dc1c88b637057 => 114
	i64 3110390492489056344, ; 67: System.Security.Cryptography.Csp.dll => 0x2b2a53ac61900058 => 121
	i64 3135773902340015556, ; 68: System.IO.FileSystem.DriveInfo.dll => 0x2b8481c008eac5c4 => 48
	i64 3281594302220646930, ; 69: System.Security.Principal => 0x2d8a90a198ceba12 => 128
	i64 3311221304742556517, ; 70: System.Numerics.Vectors.dll => 0x2df3d23ba9e2b365 => 82
	i64 3325875462027654285, ; 71: System.Runtime.Numerics => 0x2e27e21c8958b48d => 110
	i64 3328853167529574890, ; 72: System.Net.Sockets.dll => 0x2e327651a008c1ea => 75
	i64 3402534845034375023, ; 73: System.IdentityModel.Tokens.Jwt.dll => 0x2f383b6a0629a76f => 189
	i64 3437845325506641314, ; 74: System.IO.MemoryMappedFiles.dll => 0x2fb5ae1beb8f7da2 => 53
	i64 3508450208084372758, ; 75: System.Net.Ping => 0x30b084e02d03ad16 => 69
	i64 3531994851595924923, ; 76: System.Numerics => 0x31042a9aade235bb => 83
	i64 3551103847008531295, ; 77: System.Private.CoreLib.dll => 0x31480e226177735f => 172
	i64 3571415421602489686, ; 78: System.Runtime.dll => 0x319037675df7e556 => 116
	i64 3647754201059316852, ; 79: System.Xml.ReaderWriter => 0x329f6d1e86145474 => 156
	i64 3716579019761409177, ; 80: netstandard.dll => 0x3393f0ed5c8c5c99 => 167
	i64 3869649043256705283, ; 81: System.Diagnostics.Tools => 0x35b3c14d74bf0103 => 32
	i64 3919223565570527920, ; 82: System.Security.Cryptography.Encoding => 0x3663e111652bd2b0 => 122
	i64 3933965368022646939, ; 83: System.Net.Requests => 0x369840a8bfadc09b => 72
	i64 3966267475168208030, ; 84: System.Memory => 0x370b03412596249e => 62
	i64 4006972109285359177, ; 85: System.Xml.XmlDocument => 0x379b9fe74ed9fe49 => 161
	i64 4009997192427317104, ; 86: System.Runtime.Serialization.Primitives => 0x37a65f335cf1a770 => 113
	i64 4073500526318903918, ; 87: System.Private.Xml.dll => 0x3887fb25779ae26e => 88
	i64 4090066110372993390, ; 88: fr/Microsoft.Data.SqlClient.resources.dll => 0x38c2d57510a5596e => 195
	i64 4148881117810174540, ; 89: System.Runtime.InteropServices.JavaScript.dll => 0x3993c9651a66aa4c => 105
	i64 4154383907710350974, ; 90: System.ComponentModel => 0x39a7562737acb67e => 18
	i64 4167269041631776580, ; 91: System.Threading.ThreadPool => 0x39d51d1d3df1cf44 => 146
	i64 4168469861834746866, ; 92: System.Security.Claims.dll => 0x39d96140fb94ebf2 => 118
	i64 4187479170553454871, ; 93: System.Linq.Expressions => 0x3a1cea1e912fa117 => 58
	i64 4205801962323029395, ; 94: System.ComponentModel.TypeConverter => 0x3a5e0299f7e7ad93 => 17
	i64 4235503420553921860, ; 95: System.IO.IsolatedStorage.dll => 0x3ac787eb9b118544 => 52
	i64 4282138915307457788, ; 96: System.Reflection.Emit => 0x3b6d36a7ddc70cfc => 92
	i64 4321177614414309855, ; 97: Microsoft.VisualStudio.DesignTools.MobileTapContracts.dll => 0x3bf7e8254e88e9df => 204
	i64 4321865999928413850, ; 98: System.Diagnostics.EventLog.dll => 0x3bfa5a3a8c924e9a => 188
	i64 4343083164021660430, ; 99: zh-Hans/Microsoft.Data.SqlClient.resources.dll => 0x3c45bb20857d9b0e => 201
	i64 4373617458794931033, ; 100: System.IO.Pipes.dll => 0x3cb235e806eb2359 => 55
	i64 4388777479429739993, ; 101: Microsoft.Maui.Controls.HotReload.Forms.dll => 0x3ce811dd63a4d5d9 => 203
	i64 4397634830160618470, ; 102: System.Security.SecureString.dll => 0x3d0789940f9be3e6 => 129
	i64 4477672992252076438, ; 103: System.Web.HttpUtility.dll => 0x3e23e3dcdb8ba196 => 152
	i64 4484706122338676047, ; 104: System.Globalization.Extensions.dll => 0x3e3ce07510042d4f => 41
	i64 4533124835995628778, ; 105: System.Reflection.Emit.dll => 0x3ee8e505540534ea => 92
	i64 4672453897036726049, ; 106: System.IO.FileSystem.Watcher => 0x40d7e4104a437f21 => 50
	i64 4716677666592453464, ; 107: System.Xml.XmlSerializer => 0x417501590542f358 => 162
	i64 4743821336939966868, ; 108: System.ComponentModel.Annotations => 0x41d5705f4239b194 => 13
	i64 4809057822547766521, ; 109: System.Drawing => 0x42bd349c3145ecf9 => 36
	i64 4814660307502931973, ; 110: System.Net.NameResolution.dll => 0x42d11c0a5ee2a005 => 67
	i64 4853321196694829351, ; 111: System.Runtime.Loader.dll => 0x435a75ea15de7927 => 109
	i64 5081566143765835342, ; 112: System.Resources.ResourceManager.dll => 0x4685597c05d06e4e => 99
	i64 5099468265966638712, ; 113: System.Resources.ResourceManager => 0x46c4f35ea8519678 => 99
	i64 5103417709280584325, ; 114: System.Collections.Specialized => 0x46d2fb5e161b6285 => 11
	i64 5182934613077526976, ; 115: System.Collections.Specialized.dll => 0x47ed7b91fa9009c0 => 11
	i64 5244375036463807528, ; 116: System.Diagnostics.Contracts.dll => 0x48c7c34f4d59fc28 => 25
	i64 5262971552273843408, ; 117: System.Security.Principal.dll => 0x4909d4be0c44c4d0 => 128
	i64 5278787618751394462, ; 118: System.Net.WebClient.dll => 0x4942055efc68329e => 76
	i64 5290786973231294105, ; 119: System.Runtime.Loader => 0x496ca6b869b72699 => 109
	i64 5423376490970181369, ; 120: System.Runtime.InteropServices.RuntimeInformation => 0x4b43b42f2b7b6ef9 => 106
	i64 5440320908473006344, ; 121: Microsoft.VisualBasic.Core => 0x4b7fe70acda9f908 => 2
	i64 5446034149219586269, ; 122: System.Diagnostics.Debug => 0x4b94333452e150dd => 26
	i64 5457765010617926378, ; 123: System.Xml.Serialization => 0x4bbde05c557002ea => 157
	i64 5507995362134886206, ; 124: System.Core.dll => 0x4c705499688c873e => 21
	i64 5527431512186326818, ; 125: System.IO.FileSystem.Primitives.dll => 0x4cb561acbc2a8f22 => 49
	i64 5570799893513421663, ; 126: System.IO.Compression.Brotli => 0x4d4f74fcdfa6c35f => 43
	i64 5573260873512690141, ; 127: System.Security.Cryptography.dll => 0x4d58333c6e4ea1dd => 126
	i64 5591791169662171124, ; 128: System.Linq.Parallel => 0x4d9a087135e137f4 => 59
	i64 5650097808083101034, ; 129: System.Security.Cryptography.Algorithms.dll => 0x4e692e055d01a56a => 119
	i64 5783556987928984683, ; 130: Microsoft.VisualBasic => 0x504352701bbc3c6b => 3
	i64 5979151488806146654, ; 131: System.Formats.Asn1 => 0x52fa3699a489d25e => 38
	i64 5984759512290286505, ; 132: System.Security.Cryptography.Primitives => 0x530e23115c33dba9 => 124
	i64 6222399776351216807, ; 133: System.Text.Json.dll => 0x565a67a0ffe264a7 => 137
	i64 6251069312384999852, ; 134: System.Transactions.Local => 0x56c0426b870da1ac => 149
	i64 6278736998281604212, ; 135: System.Private.DataContractSerialization => 0x57228e08a4ad6c74 => 85
	i64 6284145129771520194, ; 136: System.Reflection.Emit.ILGeneration => 0x5735c4b3610850c2 => 90
	i64 6357457916754632952, ; 137: _Microsoft.Android.Resource.Designer => 0x583a3a4ac2a7a0f8 => 207
	i64 6617685658146568858, ; 138: System.Text.Encoding.CodePages => 0x5bd6be0b4905fa9a => 133
	i64 6667137106064718713, ; 139: ru/Microsoft.Data.SqlClient.resources.dll => 0x5c866ddfbbd03b79 => 200
	i64 6713440830605852118, ; 140: System.Reflection.TypeExtensions.dll => 0x5d2aeeddb8dd7dd6 => 96
	i64 6739853162153639747, ; 141: Microsoft.VisualBasic.dll => 0x5d88c4bde075ff43 => 3
	i64 6772837112740759457, ; 142: System.Runtime.InteropServices.JavaScript => 0x5dfdf378527ec7a1 => 105
	i64 6786606130239981554, ; 143: System.Diagnostics.TraceSource => 0x5e2ede51877147f2 => 33
	i64 6798329586179154312, ; 144: System.Windows => 0x5e5884bd523ca188 => 154
	i64 6814185388980153342, ; 145: System.Xml.XDocument.dll => 0x5e90d98217d1abfe => 158
	i64 6876862101832370452, ; 146: System.Xml.Linq => 0x5f6f85a57d108914 => 155
	i64 6894844156784520562, ; 147: System.Numerics.Vectors => 0x5faf683aead1ad72 => 82
	i64 7055072420069764613, ; 148: pt-BR/Microsoft.Data.SqlClient.resources.dll => 0x61e8a6fc96e9ee05 => 199
	i64 7060896174307865760, ; 149: System.Threading.Tasks.Parallel.dll => 0x61fd57a90988f4a0 => 143
	i64 7083547580668757502, ; 150: System.Private.Xml.Linq.dll => 0x624dd0fe8f56c5fe => 87
	i64 7101497697220435230, ; 151: System.Configuration => 0x628d9687c0141d1e => 19
	i64 7112547816752919026, ; 152: System.IO.FileSystem => 0x62b4d88e3189b1f2 => 51
	i64 7270811800166795866, ; 153: System.Linq => 0x64e71ccf51a90a5a => 61
	i64 7299370801165188114, ; 154: System.IO.Pipes.AccessControl.dll => 0x654c9311e74f3c12 => 54
	i64 7316205155833392065, ; 155: Microsoft.Win32.Primitives => 0x658861d38954abc1 => 4
	i64 7338192458477945005, ; 156: System.Reflection => 0x65d67f295d0740ad => 97
	i64 7348123982286201829, ; 157: System.Memory.Data.dll => 0x65f9c7d471b2a3e5 => 190
	i64 7377312882064240630, ; 158: System.ComponentModel.TypeConverter.dll => 0x66617afac45a2ff6 => 17
	i64 7488575175965059935, ; 159: System.Xml.Linq.dll => 0x67ecc3724534ab5f => 155
	i64 7489048572193775167, ; 160: System.ObjectModel => 0x67ee71ff6b419e3f => 84
	i64 7496222613193209122, ; 161: System.IdentityModel.Tokens.Jwt => 0x6807eec000a1b522 => 189
	i64 7592577537120840276, ; 162: System.Diagnostics.Process => 0x695e410af5b2aa54 => 29
	i64 7637303409920963731, ; 163: System.IO.Compression.ZipFile.dll => 0x69fd26fcb637f493 => 45
	i64 7654504624184590948, ; 164: System.Net.Http => 0x6a3a4366801b8264 => 64
	i64 7694700312542370399, ; 165: System.Net.Mail => 0x6ac9112a7e2cda5f => 66
	i64 7714652370974252055, ; 166: System.Private.CoreLib => 0x6b0ff375198b9c17 => 172
	i64 7735176074855944702, ; 167: Microsoft.CSharp => 0x6b58dda848e391fe => 1
	i64 7791074099216502080, ; 168: System.IO.FileSystem.AccessControl.dll => 0x6c1f749d468bcd40 => 47
	i64 7820441508502274321, ; 169: System.Data => 0x6c87ca1e14ff8111 => 24
	i64 7943711737986923562, ; 170: MobileGestionCegep => 0x6e3dbbbcf4cfbc2a => 0
	i64 8025517457475554965, ; 171: WindowsBase => 0x6f605d9b4786ce95 => 165
	i64 8031450141206250471, ; 172: System.Runtime.Intrinsics.dll => 0x6f757159d9dc03e7 => 108
	i64 8064050204834738623, ; 173: System.Collections.dll => 0x6fe942efa61731bf => 12
	i64 8085230611270010360, ; 174: System.Net.Http.Json.dll => 0x703482674fdd05f8 => 63
	i64 8087206902342787202, ; 175: System.Diagnostics.DiagnosticSource => 0x703b87d46f3aa082 => 27
	i64 8103644804370223335, ; 176: System.Data.DataSetExtensions.dll => 0x7075ee03be6d50e7 => 23
	i64 8113615946733131500, ; 177: System.Reflection.Extensions => 0x70995ab73cf916ec => 93
	i64 8167236081217502503, ; 178: Java.Interop.dll => 0x7157d9f1a9b8fd27 => 168
	i64 8185542183669246576, ; 179: System.Collections => 0x7198e33f4794aa70 => 12
	i64 8234598844743906698, ; 180: Microsoft.Identity.Client.Extensions.Msal.dll => 0x72472c0540cd758a => 178
	i64 8264926008854159966, ; 181: System.Diagnostics.Process.dll => 0x72b2ea6a64a3a25e => 29
	i64 8290740647658429042, ; 182: System.Runtime.Extensions => 0x730ea0b15c929a72 => 103
	i64 8318905602908530212, ; 183: System.ComponentModel.DataAnnotations => 0x7372b092055ea624 => 14
	i64 8368701292315763008, ; 184: System.Security.Cryptography => 0x7423997c6fd56140 => 126
	i64 8410671156615598628, ; 185: System.Reflection.Emit.Lightweight.dll => 0x74b8b4daf4b25224 => 91
	i64 8513291706828295435, ; 186: Microsoft.SqlServer.Server => 0x762549b3b6c78d0b => 185
	i64 8518412311883997971, ; 187: System.Collections.Immutable => 0x76377add7c28e313 => 9
	i64 8563666267364444763, ; 188: System.Private.Uri => 0x76d841191140ca5b => 86
	i64 8623059219396073920, ; 189: System.Net.Quic.dll => 0x77ab42ac514299c0 => 71
	i64 8626175481042262068, ; 190: Java.Interop => 0x77b654e585b55834 => 168
	i64 8638972117149407195, ; 191: Microsoft.CSharp.dll => 0x77e3cb5e8b31d7db => 1
	i64 8648495978913578441, ; 192: Microsoft.Win32.Registry.dll => 0x7805a1456889bdc9 => 5
	i64 8684531736582871431, ; 193: System.IO.Compression.FileSystem => 0x7885a79a0fa0d987 => 44
	i64 8725526185868997716, ; 194: System.Diagnostics.DiagnosticSource.dll => 0x79174bd613173454 => 27
	i64 8882398187484578781, ; 195: de/Microsoft.Data.SqlClient.resources.dll => 0x7b449e172e9783dd => 193
	i64 8941376889969657626, ; 196: System.Xml.XDocument => 0x7c1626e87187471a => 158
	i64 8954753533646919997, ; 197: System.Runtime.Serialization.Json => 0x7c45ace50032d93d => 112
	i64 8955323522379913726, ; 198: Microsoft.Identity.Client => 0x7c47b34bd82799fe => 177
	i64 9052662452269567435, ; 199: Microsoft.IdentityModel.Protocols => 0x7da184898b0b4dcb => 182
	i64 9138683372487561558, ; 200: System.Security.Cryptography.Csp => 0x7ed3201bc3e3d156 => 121
	i64 9389258210823261255, ; 201: it/Microsoft.Data.SqlClient.resources.dll => 0x824d5898a88a4c47 => 196
	i64 9427266486299436557, ; 202: Microsoft.IdentityModel.Logging.dll => 0x82d460ebe6d2a60d => 181
	i64 9468215723722196442, ; 203: System.Xml.XPath.XDocument.dll => 0x8365dc09353ac5da => 159
	i64 9513793942805897923, ; 204: zh-Hans\Microsoft.Data.SqlClient.resources => 0x8407c92f4b3562c3 => 201
	i64 9554839972845591462, ; 205: System.ServiceModel.Web => 0x84999c54e32a1ba6 => 131
	i64 9584643793929893533, ; 206: System.IO.dll => 0x85037ebfbbd7f69d => 57
	i64 9659729154652888475, ; 207: System.Text.RegularExpressions => 0x860e407c9991dd9b => 138
	i64 9662334977499516867, ; 208: System.Numerics.dll => 0x8617827802b0cfc3 => 83
	i64 9667360217193089419, ; 209: System.Diagnostics.StackTrace => 0x86295ce5cd89898b => 30
	i64 9702891218465930390, ; 210: System.Collections.NonGeneric.dll => 0x86a79827b2eb3c96 => 10
	i64 9808709177481450983, ; 211: Mono.Android.dll => 0x881f890734e555e7 => 171
	i64 9819168441846169364, ; 212: Microsoft.IdentityModel.Protocols.dll => 0x8844b1ac75f77f14 => 182
	i64 9834056768316610435, ; 213: System.Transactions.dll => 0x8879968718899783 => 150
	i64 9836529246295212050, ; 214: System.Reflection.Metadata => 0x88825f3bbc2ac012 => 94
	i64 9933555792566666578, ; 215: System.Linq.Queryable.dll => 0x89db145cf475c552 => 60
	i64 9974604633896246661, ; 216: System.Xml.Serialization.dll => 0x8a6cea111a59dd85 => 157
	i64 10038780035334861115, ; 217: System.Net.Http.dll => 0x8b50e941206af13b => 64
	i64 10051358222726253779, ; 218: System.Private.Xml => 0x8b7d990c97ccccd3 => 88
	i64 10078727084704864206, ; 219: System.Net.WebSockets.Client => 0x8bded4e257f117ce => 79
	i64 10089571585547156312, ; 220: System.IO.FileSystem.AccessControl => 0x8c055be67469bb58 => 47
	i64 10105485790837105934, ; 221: System.Threading.Tasks.Parallel => 0x8c3de5c91d9a650e => 143
	i64 10236703004850800690, ; 222: System.Net.ServicePoint.dll => 0x8e101325834e4832 => 74
	i64 10245369515835430794, ; 223: System.Reflection.Emit.Lightweight => 0x8e2edd4ad7fc978a => 91
	i64 10252714262739571204, ; 224: Microsoft.Maui.Controls.HotReload.Forms => 0x8e48f54cfe2c5204 => 203
	i64 10360651442923773544, ; 225: System.Text.Encoding => 0x8fc86d98211c1e68 => 135
	i64 10364469296367737616, ; 226: System.Reflection.Emit.ILGeneration.dll => 0x8fd5fde967711b10 => 90
	i64 10447083246144586668, ; 227: Microsoft.Bcl.AsyncInterfaces.dll => 0x90fb7edc816203ac => 175
	i64 10546663366131771576, ; 228: System.Runtime.Serialization.Json.dll => 0x925d4673efe8e8b8 => 112
	i64 10566960649245365243, ; 229: System.Globalization.dll => 0x92a562b96dcd13fb => 42
	i64 10595762989148858956, ; 230: System.Xml.XPath.XDocument => 0x930bb64cc472ea4c => 159
	i64 10670374202010151210, ; 231: Microsoft.Win32.Primitives.dll => 0x9414c8cd7b4ea92a => 4
	i64 10714184849103829812, ; 232: System.Runtime.Extensions.dll => 0x94b06e5aa4b4bb34 => 103
	i64 10785150219063592792, ; 233: System.Net.Primitives => 0x95ac8cfb68830758 => 70
	i64 10822644899632537592, ; 234: System.Linq.Queryable => 0x9631c23204ca5ff8 => 60
	i64 10830817578243619689, ; 235: System.Formats.Tar => 0x964ecb340a447b69 => 39
	i64 10889380495983713167, ; 236: Microsoft.Data.SqlClient.dll => 0x971ed9dddf2d1b8f => 176
	i64 10899834349646441345, ; 237: System.Web => 0x9743fd975946eb81 => 153
	i64 10943875058216066601, ; 238: System.IO.UnmanagedMemoryStream.dll => 0x97e07461df39de29 => 56
	i64 10964653383833615866, ; 239: System.Diagnostics.Tracing => 0x982a4628ccaffdfa => 34
	i64 11023048688141570732, ; 240: System.Core => 0x98f9bc61168392ac => 21
	i64 11037814507248023548, ; 241: System.Xml => 0x992e31d0412bf7fc => 163
	i64 11038974641380222378, ; 242: zh-Hant/Microsoft.Data.SqlClient.resources.dll => 0x993250f3080365aa => 202
	i64 11183417087873056340, ; 243: ko\Microsoft.Data.SqlClient.resources => 0x9b337a96d1b4fe54 => 198
	i64 11188319605227840848, ; 244: System.Threading.Overlapped => 0x9b44e5671724e550 => 140
	i64 11235648312900863002, ; 245: System.Reflection.DispatchProxy.dll => 0x9bed0a9c8fac441a => 89
	i64 11329751333533450475, ; 246: System.Threading.Timer.dll => 0x9d3b5ccf6cc500eb => 147
	i64 11341245327015630248, ; 247: System.Configuration.ConfigurationManager.dll => 0x9d643289535355a8 => 187
	i64 11347436699239206956, ; 248: System.Xml.XmlSerializer.dll => 0x9d7a318e8162502c => 162
	i64 11369118378396596751, ; 249: de\Microsoft.Data.SqlClient.resources => 0x9dc738edd1b1ba0f => 193
	i64 11432101114902388181, ; 250: System.AppContext => 0x9ea6fb64e61a9dd5 => 6
	i64 11446671985764974897, ; 251: Mono.Android.Export => 0x9edabf8623efc131 => 169
	i64 11448276831755070604, ; 252: System.Diagnostics.TextWriterTraceListener => 0x9ee0731f77186c8c => 31
	i64 11485890710487134646, ; 253: System.Runtime.InteropServices => 0x9f6614bf0f8b71b6 => 107
	i64 11517440453979132662, ; 254: Microsoft.IdentityModel.Abstractions.dll => 0x9fd62b122523d2f6 => 179
	i64 11597940890313164233, ; 255: netstandard => 0xa0f429ca8d1805c9 => 167
	i64 11692977985522001935, ; 256: System.Threading.Overlapped.dll => 0xa245cd869980680f => 140
	i64 11707554492040141440, ; 257: System.Linq.Parallel.dll => 0xa27996c7fe94da80 => 59
	i64 11743665907891708234, ; 258: System.Threading.Tasks => 0xa2f9e1ec30c0214a => 144
	i64 11991047634523762324, ; 259: System.Net => 0xa668c24ad493ae94 => 81
	i64 12011556116648931059, ; 260: System.Security.Cryptography.ProtectedData => 0xa6b19ea5ec87aef3 => 192
	i64 12040886584167504988, ; 261: System.Net.ServicePoint => 0xa719d28d8e121c5c => 74
	i64 12063623837170009990, ; 262: System.Security => 0xa76a99f6ce740786 => 130
	i64 12094367927612810875, ; 263: it\Microsoft.Data.SqlClient.resources => 0xa7d7d38d2c3d267b => 196
	i64 12096697103934194533, ; 264: System.Diagnostics.Contracts => 0xa7e019eccb7e8365 => 25
	i64 12102847907131387746, ; 265: System.Buffers => 0xa7f5f40c43256f62 => 7
	i64 12123043025855404482, ; 266: System.Reflection.Extensions.dll => 0xa83db366c0e359c2 => 93
	i64 12145679461940342714, ; 267: System.Text.Json => 0xa88e1f1ebcb62fba => 137
	i64 12198439281774268251, ; 268: Microsoft.IdentityModel.Protocols.OpenIdConnect.dll => 0xa9498fe58c538f5b => 183
	i64 12201331334810686224, ; 269: System.Runtime.Serialization.Primitives.dll => 0xa953d6341e3bd310 => 113
	i64 12269460666702402136, ; 270: System.Collections.Immutable.dll => 0xaa45e178506c9258 => 9
	i64 12332222936682028543, ; 271: System.Runtime.Handles => 0xab24db6c07db5dff => 104
	i64 12375446203996702057, ; 272: System.Configuration.dll => 0xabbe6ac12e2e0569 => 19
	i64 12439275739440478309, ; 273: Microsoft.IdentityModel.JsonWebTokens => 0xaca12f61007bf865 => 180
	i64 12475113361194491050, ; 274: _Microsoft.Android.Resource.Designer.dll => 0xad2081818aba1caa => 207
	i64 12493213219680520345, ; 275: Microsoft.Data.SqlClient => 0xad60cf3b3e458899 => 176
	i64 12517810545449516888, ; 276: System.Diagnostics.TraceSource.dll => 0xadb8325e6f283f58 => 33
	i64 12550732019250633519, ; 277: System.IO.Compression => 0xae2d28465e8e1b2f => 46
	i64 12699999919562409296, ; 278: System.Diagnostics.StackTrace.dll => 0xb03f76a3ad01c550 => 30
	i64 12708238894395270091, ; 279: System.IO => 0xb05cbbf17d3ba3cb => 57
	i64 12708922737231849740, ; 280: System.Text.Encoding.Extensions => 0xb05f29e50e96e90c => 134
	i64 12717050818822477433, ; 281: System.Runtime.Serialization.Xml.dll => 0xb07c0a5786811679 => 114
	i64 12835242264250840079, ; 282: System.IO.Pipes => 0xb21ff0d5d6c0740f => 55
	i64 12843770487262409629, ; 283: System.AppContext.dll => 0xb23e3d357debf39d => 6
	i64 12859557719246324186, ; 284: System.Net.WebHeaderCollection.dll => 0xb276539ce04f41da => 77
	i64 13068258254871114833, ; 285: System.Runtime.Serialization.Formatters.dll => 0xb55bc7a4eaa8b451 => 111
	i64 13173818576982874404, ; 286: System.Runtime.CompilerServices.VisualC.dll => 0xb6d2ce32a8819924 => 102
	i64 13343850469010654401, ; 287: Mono.Android.Runtime.dll => 0xb92ee14d854f44c1 => 170
	i64 13370592475155966277, ; 288: System.Runtime.Serialization => 0xb98de304062ea945 => 115
	i64 13431476299110033919, ; 289: System.Net.WebClient => 0xba663087f18829ff => 76
	i64 13463706743370286408, ; 290: System.Private.DataContractSerialization.dll => 0xbad8b1f3069e0548 => 85
	i64 13578472628727169633, ; 291: System.Xml.XPath => 0xbc706ce9fba5c261 => 160
	i64 13580399111273692417, ; 292: Microsoft.VisualBasic.Core.dll => 0xbc77450a277fbd01 => 2
	i64 13647894001087880694, ; 293: System.Data.dll => 0xbd670f48cb071df6 => 24
	i64 13702626353344114072, ; 294: System.Diagnostics.Tools.dll => 0xbe29821198fb6d98 => 32
	i64 13710614125866346983, ; 295: System.Security.AccessControl.dll => 0xbe45e2e7d0b769e7 => 117
	i64 13713329104121190199, ; 296: System.Dynamic.Runtime => 0xbe4f8829f32b5737 => 37
	i64 13717397318615465333, ; 297: System.ComponentModel.Primitives.dll => 0xbe5dfc2ef2f87d75 => 16
	i64 13742054908850494594, ; 298: Azure.Identity => 0xbeb596218df25c82 => 174
	i64 13768883594457632599, ; 299: System.IO.IsolatedStorage => 0xbf14e6adb159cf57 => 52
	i64 13881769479078963060, ; 300: System.Console.dll => 0xc0a5f3cade5c6774 => 20
	i64 13911222732217019342, ; 301: System.Security.Cryptography.OpenSsl.dll => 0xc10e975ec1226bce => 123
	i64 13928444506500929300, ; 302: System.Windows.dll => 0xc14bc67b8bba9714 => 154
	i64 14075334701871371868, ; 303: System.ServiceModel.Web.dll => 0xc355a25647c5965c => 131
	i64 14125464355221830302, ; 304: System.Threading.dll => 0xc407bafdbc707a9e => 148
	i64 14212104595480609394, ; 305: System.Security.Cryptography.Cng.dll => 0xc53b89d4a4518272 => 120
	i64 14220608275227875801, ; 306: System.Diagnostics.FileVersionInfo.dll => 0xc559bfe1def019d9 => 28
	i64 14226382999226559092, ; 307: System.ServiceProcess => 0xc56e43f6938e2a74 => 132
	i64 14232023429000439693, ; 308: System.Resources.Writer.dll => 0xc5824de7789ba78d => 100
	i64 14254574811015963973, ; 309: System.Text.Encoding.Extensions.dll => 0xc5d26c4442d66545 => 134
	i64 14298246716367104064, ; 310: System.Web.dll => 0xc66d93a217f4e840 => 153
	i64 14327695147300244862, ; 311: System.Reflection.dll => 0xc6d632d338eb4d7e => 97
	i64 14327709162229390963, ; 312: System.Security.Cryptography.X509Certificates => 0xc6d63f9253cade73 => 125
	i64 14346402571976470310, ; 313: System.Net.Ping.dll => 0xc718a920f3686f26 => 69
	i64 14461014870687870182, ; 314: System.Net.Requests.dll => 0xc8afd8683afdece6 => 72
	i64 14533141687369379279, ; 315: zh-Hant\Microsoft.Data.SqlClient.resources => 0xc9b0175d6212adcf => 202
	i64 14551742072151931844, ; 316: System.Text.Encodings.Web.dll => 0xc9f22c50f1b8fbc4 => 136
	i64 14561513370130550166, ; 317: System.Security.Cryptography.Primitives.dll => 0xca14e3428abb8d96 => 124
	i64 14574160591280636898, ; 318: System.Net.Quic => 0xca41d1d72ec783e2 => 71
	i64 14622043554576106986, ; 319: System.Runtime.Serialization.Formatters => 0xcaebef2458cc85ea => 111
	i64 14648804764802849406, ; 320: Azure.Identity.dll => 0xcb4b0252261f9a7e => 174
	i64 14690985099581930927, ; 321: System.Web.HttpUtility => 0xcbe0dd1ca5233daf => 152
	i64 14832630590065248058, ; 322: System.Security.Claims => 0xcdd816ef5d6e873a => 118
	i64 14912225920358050525, ; 323: System.Security.Principal.Windows => 0xcef2de7759506add => 127
	i64 14921072373058723558, ; 324: ko/Microsoft.Data.SqlClient.resources.dll => 0xcf124c44a00f5ee6 => 198
	i64 14935719434541007538, ; 325: System.Text.Encoding.CodePages.dll => 0xcf4655b160b702b2 => 133
	i64 14984936317414011727, ; 326: System.Net.WebHeaderCollection => 0xcff5302fe54ff34f => 77
	i64 14987728460634540364, ; 327: System.IO.Compression.dll => 0xcfff1ba06622494c => 46
	i64 15015154896917945444, ; 328: System.Net.Security.dll => 0xd0608bd33642dc64 => 73
	i64 15024878362326791334, ; 329: System.Net.Http.Json => 0xd0831743ebf0f4a6 => 63
	i64 15071021337266399595, ; 330: System.Resources.Reader.dll => 0xd127060e7a18a96b => 98
	i64 15076659072870671916, ; 331: System.ObjectModel.dll => 0xd13b0d8c1620662c => 84
	i64 15115185479366240210, ; 332: System.IO.Compression.Brotli.dll => 0xd1c3ed1c1bc467d2 => 43
	i64 15133485256822086103, ; 333: System.Linq.dll => 0xd204f0a9127dd9d7 => 61
	i64 15138356091203993725, ; 334: Microsoft.IdentityModel.Abstractions => 0xd2163ea89395c07d => 179
	i64 15234786388537674379, ; 335: System.Dynamic.Runtime.dll => 0xd36cd580c5be8a8b => 37
	i64 15250465174479574862, ; 336: System.Globalization.Calendars.dll => 0xd3a489469852174e => 40
	i64 15299439993936780255, ; 337: System.Xml.XPath.dll => 0xd452879d55019bdf => 160
	i64 15338463749992804988, ; 338: System.Resources.Reader => 0xd4dd2b839286f27c => 98
	i64 15383240894167415497, ; 339: System.Memory.Data => 0xd57c4016df1c7ac9 => 190
	i64 15440042012048828209, ; 340: pt-BR\Microsoft.Data.SqlClient.resources => 0xd6460c67b5472731 => 199
	i64 15475196252089753159, ; 341: System.Diagnostics.EventLog => 0xd6c2f1000b441e47 => 188
	i64 15526743539506359484, ; 342: System.Text.Encoding.dll => 0xd77a12fc26de2cbc => 135
	i64 15527772828719725935, ; 343: System.Console => 0xd77dbb1e38cd3d6f => 20
	i64 15530465045505749832, ; 344: System.Net.HttpListener.dll => 0xd7874bacc9fdb348 => 65
	i64 15541854775306130054, ; 345: System.Security.Cryptography.X509Certificates.dll => 0xd7afc292e8d49286 => 125
	i64 15557562860424774966, ; 346: System.Net.Sockets => 0xd7e790fe7a6dc536 => 75
	i64 15609085926864131306, ; 347: System.dll => 0xd89e9cf3334914ea => 164
	i64 15661133872274321916, ; 348: System.Xml.ReaderWriter.dll => 0xd9578647d4bfb1fc => 156
	i64 15710114879900314733, ; 349: Microsoft.Win32.Registry => 0xda058a3f5d096c6d => 5
	i64 15718684508147848364, ; 350: es/Microsoft.Data.SqlClient.resources.dll => 0xda23fc476c9694ac => 194
	i64 15755368083429170162, ; 351: System.IO.FileSystem.Primitives => 0xdaa64fcbde529bf2 => 49
	i64 15817206913877585035, ; 352: System.Threading.Tasks.dll => 0xdb8201e29086ac8b => 144
	i64 15847085070278954535, ; 353: System.Threading.Channels.dll => 0xdbec27e8f35f8e27 => 139
	i64 15885744048853936810, ; 354: System.Resources.Writer => 0xdc75800bd0b6eaaa => 100
	i64 15934062614519587357, ; 355: System.Security.Cryptography.OpenSsl => 0xdd2129868f45a21d => 123
	i64 15937190497610202713, ; 356: System.Security.Cryptography.Cng => 0xdd2c465197c97e59 => 120
	i64 15963349826457351533, ; 357: System.Threading.Tasks.Extensions => 0xdd893616f748b56d => 142
	i64 15971679995444160383, ; 358: System.Formats.Tar.dll => 0xdda6ce5592a9677f => 39
	i64 16018552496348375205, ; 359: System.Net.NetworkInformation.dll => 0xde4d54a020caa8a5 => 68
	i64 16054465462676478687, ; 360: System.Globalization.Extensions => 0xdecceb47319bdadf => 41
	i64 16154507427712707110, ; 361: System => 0xe03056ea4e39aa26 => 164
	i64 16219561732052121626, ; 362: System.Net.Security => 0xe1177575db7c781a => 73
	i64 16315482530584035869, ; 363: WindowsBase.dll => 0xe26c3ceb1e8d821d => 165
	i64 16337011941688632206, ; 364: System.Security.Principal.Windows.dll => 0xe2b8b9cdc3aa638e => 127
	i64 16454459195343277943, ; 365: System.Net.NetworkInformation => 0xe459fb756d988f77 => 68
	i64 16496768397145114574, ; 366: Mono.Android.Export.dll => 0xe4f04b741db987ce => 169
	i64 16540916324946374984, ; 367: fr\Microsoft.Data.SqlClient.resources => 0xe58d23c28fe37148 => 195
	i64 16702652415771857902, ; 368: System.ValueTuple => 0xe7cbbde0b0e6d3ee => 151
	i64 16709499819875633724, ; 369: System.IO.Compression.ZipFile => 0xe7e4118e32240a3c => 45
	i64 16737807731308835127, ; 370: System.Runtime.Intrinsics => 0xe848a3736f733137 => 108
	i64 16758309481308491337, ; 371: System.IO.FileSystem.DriveInfo => 0xe89179af15740e49 => 48
	i64 16762783179241323229, ; 372: System.Reflection.TypeExtensions => 0xe8a15e7d0d927add => 96
	i64 16765015072123548030, ; 373: System.Diagnostics.TextWriterTraceListener.dll => 0xe8a94c621bfe717e => 31
	i64 16822611501064131242, ; 374: System.Data.DataSetExtensions => 0xe975ec07bb5412aa => 23
	i64 16833383113903931215, ; 375: mscorlib => 0xe99c30c1484d7f4f => 166
	i64 16856067890322379635, ; 376: System.Data.Common.dll => 0xe9ecc87060889373 => 22
	i64 16890310621557459193, ; 377: System.Text.RegularExpressions.dll => 0xea66700587f088f9 => 138
	i64 16933958494752847024, ; 378: System.Net.WebProxy.dll => 0xeb018187f0f3b4b0 => 78
	i64 16945858842201062480, ; 379: Azure.Core => 0xeb2bc8d57f4e7c50 => 173
	i64 16977952268158210142, ; 380: System.IO.Pipes.AccessControl => 0xeb9dcda2851b905e => 54
	i64 17006954551347072385, ; 381: System.ClientModel => 0xec04d70ec8414d81 => 186
	i64 17008137082415910100, ; 382: System.Collections.NonGeneric => 0xec090a90408c8cd4 => 10
	i64 17026344819618783825, ; 383: Microsoft.VisualStudio.DesignTools.TapContract.dll => 0xec49ba676cb0a251 => 205
	i64 17062143951396181894, ; 384: System.ComponentModel.Primitives => 0xecc8e986518c9786 => 16
	i64 17118171214553292978, ; 385: System.Threading.Channels => 0xed8ff6060fc420b2 => 139
	i64 17137864900836977098, ; 386: Microsoft.IdentityModel.Tokens => 0xedd5ed53b705e9ca => 184
	i64 17187273293601214786, ; 387: System.ComponentModel.Annotations.dll => 0xee8575ff9aa89142 => 13
	i64 17197986060146327831, ; 388: Microsoft.Identity.Client.Extensions.Msal => 0xeeab8533ef244117 => 178
	i64 17201328579425343169, ; 389: System.ComponentModel.EventBasedAsync => 0xeeb76534d96c16c1 => 15
	i64 17202182880784296190, ; 390: System.Security.Cryptography.Encoding.dll => 0xeeba6e30627428fe => 122
	i64 17230721278011714856, ; 391: System.Private.Xml.Linq => 0xef1fd1b5c7a72d28 => 87
	i64 17234219099804750107, ; 392: System.Transactions.Local.dll => 0xef2c3ef5e11d511b => 149
	i64 17260702271250283638, ; 393: System.Data.Common => 0xef8a5543bba6bc76 => 22
	i64 17333249706306540043, ; 394: System.Diagnostics.Tracing.dll => 0xf08c12c5bb8b920b => 34
	i64 17338386382517543202, ; 395: System.Net.WebSockets.Client.dll => 0xf09e528d5c6da122 => 79
	i64 17371436720558481852, ; 396: System.Runtime.Caching => 0xf113bda8d710a1bc => 191
	i64 17470386307322966175, ; 397: System.Threading.Timer => 0xf27347c8d0d5709f => 147
	i64 17509662556995089465, ; 398: System.Net.WebSockets.dll => 0xf2fed1534ea67439 => 80
	i64 17523946658117960076, ; 399: System.Security.Cryptography.ProtectedData.dll => 0xf33190a3c403c18c => 192
	i64 17558788868712318792, ; 400: es\Microsoft.Data.SqlClient.resources => 0xf3ad597215ae4748 => 194
	i64 17627500474728259406, ; 401: System.Globalization => 0xf4a176498a351f4e => 42
	i64 17685921127322830888, ; 402: System.Diagnostics.Debug.dll => 0xf571038fafa74828 => 26
	i64 17712670374920797664, ; 403: System.Runtime.InteropServices.dll => 0xf5d00bdc38bd3de0 => 107
	i64 17777860260071588075, ; 404: System.Runtime.Numerics.dll => 0xf6b7a5b72419c0eb => 110
	i64 17790600151040787804, ; 405: Microsoft.IdentityModel.Logging => 0xf6e4e89427cc055c => 181
	i64 17838668724098252521, ; 406: System.Buffers.dll => 0xf78faeb0f5bf3ee9 => 7
	i64 17928294245072900555, ; 407: System.IO.Compression.FileSystem.dll => 0xf8ce18a0b24011cb => 44
	i64 17992315986609351877, ; 408: System.Xml.XmlDocument.dll => 0xf9b18c0ffc6eacc5 => 161
	i64 18025913125965088385, ; 409: System.Threading => 0xfa28e87b91334681 => 148
	i64 18146411883821974900, ; 410: System.Formats.Asn1.dll => 0xfbd50176eb22c574 => 38
	i64 18146811631844267958, ; 411: System.ComponentModel.EventBasedAsync.dll => 0xfbd66d08820117b6 => 15
	i64 18225059387460068507, ; 412: System.Threading.ThreadPool.dll => 0xfcec6af3cff4a49b => 146
	i64 18245806341561545090, ; 413: System.Collections.Concurrent.dll => 0xfd3620327d587182 => 8
	i64 18318849532986632368, ; 414: System.Security.dll => 0xfe39a097c37fa8b0 => 130
	i64 18439108438687598470 ; 415: System.Reflection.Metadata.dll => 0xffe4df6e2ee1c786 => 94
], align 8

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [416 x i32] [
	i32 171, ; 0
	i32 58, ; 1
	i32 151, ; 2
	i32 206, ; 3
	i32 132, ; 4
	i32 205, ; 5
	i32 56, ; 6
	i32 95, ; 7
	i32 129, ; 8
	i32 177, ; 9
	i32 145, ; 10
	i32 197, ; 11
	i32 18, ; 12
	i32 185, ; 13
	i32 150, ; 14
	i32 104, ; 15
	i32 95, ; 16
	i32 173, ; 17
	i32 200, ; 18
	i32 36, ; 19
	i32 28, ; 20
	i32 50, ; 21
	i32 115, ; 22
	i32 70, ; 23
	i32 65, ; 24
	i32 170, ; 25
	i32 145, ; 26
	i32 40, ; 27
	i32 89, ; 28
	i32 81, ; 29
	i32 66, ; 30
	i32 62, ; 31
	i32 86, ; 32
	i32 106, ; 33
	i32 102, ; 34
	i32 175, ; 35
	i32 35, ; 36
	i32 119, ; 37
	i32 142, ; 38
	i32 141, ; 39
	i32 53, ; 40
	i32 35, ; 41
	i32 141, ; 42
	i32 8, ; 43
	i32 14, ; 44
	i32 51, ; 45
	i32 183, ; 46
	i32 136, ; 47
	i32 101, ; 48
	i32 116, ; 49
	i32 191, ; 50
	i32 163, ; 51
	i32 184, ; 52
	i32 166, ; 53
	i32 67, ; 54
	i32 80, ; 55
	i32 0, ; 56
	i32 101, ; 57
	i32 180, ; 58
	i32 206, ; 59
	i32 117, ; 60
	i32 187, ; 61
	i32 197, ; 62
	i32 78, ; 63
	i32 204, ; 64
	i32 186, ; 65
	i32 114, ; 66
	i32 121, ; 67
	i32 48, ; 68
	i32 128, ; 69
	i32 82, ; 70
	i32 110, ; 71
	i32 75, ; 72
	i32 189, ; 73
	i32 53, ; 74
	i32 69, ; 75
	i32 83, ; 76
	i32 172, ; 77
	i32 116, ; 78
	i32 156, ; 79
	i32 167, ; 80
	i32 32, ; 81
	i32 122, ; 82
	i32 72, ; 83
	i32 62, ; 84
	i32 161, ; 85
	i32 113, ; 86
	i32 88, ; 87
	i32 195, ; 88
	i32 105, ; 89
	i32 18, ; 90
	i32 146, ; 91
	i32 118, ; 92
	i32 58, ; 93
	i32 17, ; 94
	i32 52, ; 95
	i32 92, ; 96
	i32 204, ; 97
	i32 188, ; 98
	i32 201, ; 99
	i32 55, ; 100
	i32 203, ; 101
	i32 129, ; 102
	i32 152, ; 103
	i32 41, ; 104
	i32 92, ; 105
	i32 50, ; 106
	i32 162, ; 107
	i32 13, ; 108
	i32 36, ; 109
	i32 67, ; 110
	i32 109, ; 111
	i32 99, ; 112
	i32 99, ; 113
	i32 11, ; 114
	i32 11, ; 115
	i32 25, ; 116
	i32 128, ; 117
	i32 76, ; 118
	i32 109, ; 119
	i32 106, ; 120
	i32 2, ; 121
	i32 26, ; 122
	i32 157, ; 123
	i32 21, ; 124
	i32 49, ; 125
	i32 43, ; 126
	i32 126, ; 127
	i32 59, ; 128
	i32 119, ; 129
	i32 3, ; 130
	i32 38, ; 131
	i32 124, ; 132
	i32 137, ; 133
	i32 149, ; 134
	i32 85, ; 135
	i32 90, ; 136
	i32 207, ; 137
	i32 133, ; 138
	i32 200, ; 139
	i32 96, ; 140
	i32 3, ; 141
	i32 105, ; 142
	i32 33, ; 143
	i32 154, ; 144
	i32 158, ; 145
	i32 155, ; 146
	i32 82, ; 147
	i32 199, ; 148
	i32 143, ; 149
	i32 87, ; 150
	i32 19, ; 151
	i32 51, ; 152
	i32 61, ; 153
	i32 54, ; 154
	i32 4, ; 155
	i32 97, ; 156
	i32 190, ; 157
	i32 17, ; 158
	i32 155, ; 159
	i32 84, ; 160
	i32 189, ; 161
	i32 29, ; 162
	i32 45, ; 163
	i32 64, ; 164
	i32 66, ; 165
	i32 172, ; 166
	i32 1, ; 167
	i32 47, ; 168
	i32 24, ; 169
	i32 0, ; 170
	i32 165, ; 171
	i32 108, ; 172
	i32 12, ; 173
	i32 63, ; 174
	i32 27, ; 175
	i32 23, ; 176
	i32 93, ; 177
	i32 168, ; 178
	i32 12, ; 179
	i32 178, ; 180
	i32 29, ; 181
	i32 103, ; 182
	i32 14, ; 183
	i32 126, ; 184
	i32 91, ; 185
	i32 185, ; 186
	i32 9, ; 187
	i32 86, ; 188
	i32 71, ; 189
	i32 168, ; 190
	i32 1, ; 191
	i32 5, ; 192
	i32 44, ; 193
	i32 27, ; 194
	i32 193, ; 195
	i32 158, ; 196
	i32 112, ; 197
	i32 177, ; 198
	i32 182, ; 199
	i32 121, ; 200
	i32 196, ; 201
	i32 181, ; 202
	i32 159, ; 203
	i32 201, ; 204
	i32 131, ; 205
	i32 57, ; 206
	i32 138, ; 207
	i32 83, ; 208
	i32 30, ; 209
	i32 10, ; 210
	i32 171, ; 211
	i32 182, ; 212
	i32 150, ; 213
	i32 94, ; 214
	i32 60, ; 215
	i32 157, ; 216
	i32 64, ; 217
	i32 88, ; 218
	i32 79, ; 219
	i32 47, ; 220
	i32 143, ; 221
	i32 74, ; 222
	i32 91, ; 223
	i32 203, ; 224
	i32 135, ; 225
	i32 90, ; 226
	i32 175, ; 227
	i32 112, ; 228
	i32 42, ; 229
	i32 159, ; 230
	i32 4, ; 231
	i32 103, ; 232
	i32 70, ; 233
	i32 60, ; 234
	i32 39, ; 235
	i32 176, ; 236
	i32 153, ; 237
	i32 56, ; 238
	i32 34, ; 239
	i32 21, ; 240
	i32 163, ; 241
	i32 202, ; 242
	i32 198, ; 243
	i32 140, ; 244
	i32 89, ; 245
	i32 147, ; 246
	i32 187, ; 247
	i32 162, ; 248
	i32 193, ; 249
	i32 6, ; 250
	i32 169, ; 251
	i32 31, ; 252
	i32 107, ; 253
	i32 179, ; 254
	i32 167, ; 255
	i32 140, ; 256
	i32 59, ; 257
	i32 144, ; 258
	i32 81, ; 259
	i32 192, ; 260
	i32 74, ; 261
	i32 130, ; 262
	i32 196, ; 263
	i32 25, ; 264
	i32 7, ; 265
	i32 93, ; 266
	i32 137, ; 267
	i32 183, ; 268
	i32 113, ; 269
	i32 9, ; 270
	i32 104, ; 271
	i32 19, ; 272
	i32 180, ; 273
	i32 207, ; 274
	i32 176, ; 275
	i32 33, ; 276
	i32 46, ; 277
	i32 30, ; 278
	i32 57, ; 279
	i32 134, ; 280
	i32 114, ; 281
	i32 55, ; 282
	i32 6, ; 283
	i32 77, ; 284
	i32 111, ; 285
	i32 102, ; 286
	i32 170, ; 287
	i32 115, ; 288
	i32 76, ; 289
	i32 85, ; 290
	i32 160, ; 291
	i32 2, ; 292
	i32 24, ; 293
	i32 32, ; 294
	i32 117, ; 295
	i32 37, ; 296
	i32 16, ; 297
	i32 174, ; 298
	i32 52, ; 299
	i32 20, ; 300
	i32 123, ; 301
	i32 154, ; 302
	i32 131, ; 303
	i32 148, ; 304
	i32 120, ; 305
	i32 28, ; 306
	i32 132, ; 307
	i32 100, ; 308
	i32 134, ; 309
	i32 153, ; 310
	i32 97, ; 311
	i32 125, ; 312
	i32 69, ; 313
	i32 72, ; 314
	i32 202, ; 315
	i32 136, ; 316
	i32 124, ; 317
	i32 71, ; 318
	i32 111, ; 319
	i32 174, ; 320
	i32 152, ; 321
	i32 118, ; 322
	i32 127, ; 323
	i32 198, ; 324
	i32 133, ; 325
	i32 77, ; 326
	i32 46, ; 327
	i32 73, ; 328
	i32 63, ; 329
	i32 98, ; 330
	i32 84, ; 331
	i32 43, ; 332
	i32 61, ; 333
	i32 179, ; 334
	i32 37, ; 335
	i32 40, ; 336
	i32 160, ; 337
	i32 98, ; 338
	i32 190, ; 339
	i32 199, ; 340
	i32 188, ; 341
	i32 135, ; 342
	i32 20, ; 343
	i32 65, ; 344
	i32 125, ; 345
	i32 75, ; 346
	i32 164, ; 347
	i32 156, ; 348
	i32 5, ; 349
	i32 194, ; 350
	i32 49, ; 351
	i32 144, ; 352
	i32 139, ; 353
	i32 100, ; 354
	i32 123, ; 355
	i32 120, ; 356
	i32 142, ; 357
	i32 39, ; 358
	i32 68, ; 359
	i32 41, ; 360
	i32 164, ; 361
	i32 73, ; 362
	i32 165, ; 363
	i32 127, ; 364
	i32 68, ; 365
	i32 169, ; 366
	i32 195, ; 367
	i32 151, ; 368
	i32 45, ; 369
	i32 108, ; 370
	i32 48, ; 371
	i32 96, ; 372
	i32 31, ; 373
	i32 23, ; 374
	i32 166, ; 375
	i32 22, ; 376
	i32 138, ; 377
	i32 78, ; 378
	i32 173, ; 379
	i32 54, ; 380
	i32 186, ; 381
	i32 10, ; 382
	i32 205, ; 383
	i32 16, ; 384
	i32 139, ; 385
	i32 184, ; 386
	i32 13, ; 387
	i32 178, ; 388
	i32 15, ; 389
	i32 122, ; 390
	i32 87, ; 391
	i32 149, ; 392
	i32 22, ; 393
	i32 34, ; 394
	i32 79, ; 395
	i32 191, ; 396
	i32 147, ; 397
	i32 80, ; 398
	i32 192, ; 399
	i32 194, ; 400
	i32 42, ; 401
	i32 26, ; 402
	i32 107, ; 403
	i32 110, ; 404
	i32 181, ; 405
	i32 7, ; 406
	i32 44, ; 407
	i32 161, ; 408
	i32 148, ; 409
	i32 38, ; 410
	i32 15, ; 411
	i32 146, ; 412
	i32 8, ; 413
	i32 130, ; 414
	i32 94 ; 415
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 8

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 8

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 8

; Functions

; Function attributes: "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 8, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" }

; Metadata
!llvm.module.flags = !{!0, !1, !7, !8, !9, !10}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.4xx @ 82d8938cf80f6d5fa6c28529ddfbdb753d805ab4"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"branch-target-enforcement", i32 0}
!8 = !{i32 1, !"sign-return-address", i32 0}
!9 = !{i32 1, !"sign-return-address-all", i32 0}
!10 = !{i32 1, !"sign-return-address-with-bkey", i32 0}
