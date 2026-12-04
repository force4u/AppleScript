#!/usr/bin/osascript
#coding: utf-8
----+----1----+----2----+----3----+----4----+----5----+----6----+----7
(*

OneDriveのマニフェストを読み込んで
ダウンロードURLを返すだけのシンプルな構造



License Notice
CC0 1.0 Universal (Public Domain Dedication)
com.cocolog-nifty.quicktimer.icefloe *)
----+----1----+----2----+----3----+----4----+----5----+----6----+----7
use AppleScript version "2.8"
use framework "Foundation"
use framework "AppKit"
use framework "UniformTypeIdentifiers"
use scripting additions
property refMe : a reference to current application
property refNotFound : a reference to 9.22337203685477E+18 + 5807
set appFileManager to refMe's NSFileManager's defaultManager()


set ocidURLDict to refMe's NSMutableDictionary's alloc()'s init()
ocidURLDict's setObject:("https://g.live.com/0USSDMC_W5T/StandaloneMsitFastManifest") forKey:("StandaloneCanFast")
ocidURLDict's setObject:("https://g.live.com/0USSDMC_W5T/StandaloneMsitSlowManifest") forKey:("StandaloneDevSlow")
ocidURLDict's setObject:("https://g.live.com/0USSDMC_W5T/StandaloneInsidersManifest") forKey:("StandaloneBetaInsiders")
ocidURLDict's setObject:("https://g.live.com/0USSDMC_W5T/StandaloneProductManifest") forKey:("StandaloneStableProduct")
ocidURLDict's setObject:("https://g.live.com/0USSDMC_W5T/StandaloneEnterpriseManifest") forKey:("StandaloneEnterprisDeferred")


set ocidIconDict to refMe's NSMutableDictionary's alloc()'s init()
ocidIconDict's setObject:("https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Can_32x32.png") forKey:("StandaloneCanFast")
ocidIconDict's setObject:("https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Dev_32x32.png") forKey:("StandaloneDevSlow")
ocidIconDict's setObject:("https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Beta_32x32.png") forKey:("StandaloneBetaInsiders")
ocidIconDict's setObject:("https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Stable_32x32.png") forKey:("StandaloneStableProduct")
ocidIconDict's setObject:("https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Ent_32x32.png") forKey:("StandaloneEnterprisDeferred")




set strDateNo to doGetDateNo("yyyyMMdd") as text



###########################
###########################
###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/StandaloneProductManifest") as text

#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()

set numLineNo to 0 as integer
repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	if numItemNo = 0 then
		set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
		set ocidHtmlString to doHtmlTitled(ocidVersion)
	end if
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
	set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
	set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
	set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
	
	if numItemNo = 0 then
		set strType to ("Stable Product") as text
	else
		set strType to ("Stable Previous") as text
	end if
	
	#ZIP INTEL
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Stable_32x32.png\" alt=\"Type\">" & strType & "</span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidIntelZipVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidIntelZipURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	#PKG INTEL
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Stable_32x32.png\" alt=\"Type\"> " & strType & " </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidIntelPkgVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidIntelPkgURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	
	#ZIP UNI
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Stable_32x32.png\" alt=\"Type\"> " & strType & " </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	#PKG UNI
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Stable_32x32.png\" alt=\"Type\"> " & strType & " </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
end repeat




###########################
(ocidHtmlString's appendString:("<tr>"))
(ocidHtmlString's appendString:("<td colspan=\"5\" class=\"number\">Enterprise：企業向きリリース<a href=\"https://learn.microsoft.com/ja-jp/sharepoint/sync-release-notes?tabs=macos#macos-deferred-ring\" aria-label=\"遅延リング\">遅延リング</a>Deferred相当</td>"))
(ocidHtmlString's appendString:("</tr>"))


#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/StandaloneEnterpriseManifest") as text

#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()

repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
	set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
	set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
	set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
	
	#ZIP INTEL
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Ent_32x32.png\" alt=\"Type\">Enterpris Deferred</span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidIntelZipVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidIntelZipURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	#PKG INTEL
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Ent_32x32.png\" alt=\"Type\"> Enterpris Deferred </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidIntelPkgVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidIntelPkgURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	
	#ZIP UNI
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Ent_32x32.png\" alt=\"Type\"> Enterpris Deferred </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	#PKG UNI
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Ent_32x32.png\" alt=\"Type\"> Enterpris Deferred </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
end repeat


###########################
(ocidHtmlString's appendString:("<tr>"))
(ocidHtmlString's appendString:("<td colspan=\"5\" class=\"number\">Fast：早期リリースCanaryビルド相当</td>"))
(ocidHtmlString's appendString:("</tr>"))
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/StandaloneMsitFastManifest") as text

#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()

repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
	set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
	set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
	set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
	
	#ZIP INTEL
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Can_32x32.png\" alt=\"Type\">Can Fast</span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidIntelZipVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidIntelZipURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	#PKG INTEL
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Can_32x32.png\" alt=\"Type\">Can Fast</span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidIntelPkgVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidIntelPkgURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	
	#ZIP UNI
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Can_32x32.png\" alt=\"Type\">Can Fast</span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	#PKG UNI
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Can_32x32.png\" alt=\"Type\">Can Fast</span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
end repeat


###########################
(ocidHtmlString's appendString:("<tr>"))
(ocidHtmlString's appendString:("<td colspan=\"5\" class=\"number\">Slow：デベロッパー向きビルド相当</td>"))
(ocidHtmlString's appendString:("</tr>"))
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/StandaloneMsitSlowManifest") as text

#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()

repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
	set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
	set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
	set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
	
	#ZIP INTEL
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Dev_32x32.png\" alt=\"Type\"> Dev Slow </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidIntelZipVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidIntelZipURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	#PKG INTEL
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Dev_32x32.png\" alt=\"Type\"> Dev Slow </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidIntelPkgVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidIntelPkgURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	
	#ZIP UNI
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Dev_32x32.png\" alt=\"Type\"> Dev Slow </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
	#PKG UNI
	set numLineNo to (numLineNo + 1) as integer
	set strLineNO to doZeroPad(numLineNo, 2) as text
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/Dev_32x32.png\" alt=\"Type\"> Dev Slow </span></td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
	(ocidHtmlString's appendString:("<td class=\"version\">"))
	(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
	(ocidHtmlString's appendString:("</td>"))
	(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
	(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
	(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
	(ocidHtmlString's appendString:("<tr>"))
	
end repeat



###########################
(ocidHtmlString's appendString:("<tr>"))
(ocidHtmlString's appendString:("<td colspan=\"5\" class=\"number\">Insiders：ベータ相当</td>"))
(ocidHtmlString's appendString:("</tr>"))

###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/StandaloneInsidersManifest") as text
set strName to ("Beta Insiders") as text
set strIconFileName to ("Beta_32x32.png") as text


#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat


###########################
#古いOS用
(ocidHtmlString's appendString:("<tr>"))
(ocidHtmlString's appendString:("<td colspan=\"5\" class=\"number\">古いOS用のインストーラー</td>"))
(ocidHtmlString's appendString:("</tr>"))


###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/StandaloneYosemite") as text
set strName to ("Yosemite") as text
#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat

###########################

#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/StandaloneSierra") as text
set strName to ("Sierra") as text
#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat


###########################

#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacOS10_12Manifest") as text
set strName to ("macOS10.12") as text
#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat


###########################

#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacOS10_13Manifest") as text
set strName to ("macOS10.13") as text
#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat



###########################

#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacOS10_14Manifest") as text
set strName to ("macOS10.14") as text
#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat

###########################

#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacOS10_15Manifest") as text
set strName to ("macOS10.15") as text
#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat

###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacOS12_3Manifest") as text
set strName to ("macOS12") as text
#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat





###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacOS13_0Manifest") as text
set strName to ("macOS13") as text
#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/OneDrive_32x32.png\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat







###########################
#コメント
(ocidHtmlString's appendString:("<tr>"))
(ocidHtmlString's appendString:("<td colspan=\"4\" class=\"number\">OneDriveリリースノート</td>"))
(ocidHtmlString's appendString:("<td class=\"number\"><a class=\"download\" href=\"https://learn.microsoft.com/ja-jp/sharepoint/sync-release-notes?tabs=macos\" aria-label=\"Download\">LINK </a></td>"))
(ocidHtmlString's appendString:("</tr>"))
####
(ocidHtmlString's appendString:("<tr>"))
(ocidHtmlString's appendString:("<td colspan=\"4\" class=\"number\">Microsoft Office 365 for macOS</td>"))
(ocidHtmlString's appendString:("<td class=\"number\"><a class=\"download\" href=\"https://note.com/quicktimer/n/n3a18982b51c8\" aria-label=\"Download\">LINK </a></td>"))
(ocidHtmlString's appendString:("</tr>"))

ocidHtmlString's appendString:("</tbody></table>")
###########################
###########################
ocidHtmlString's appendString:("<br /><br />")
ocidHtmlString's appendString:("<hr />")
ocidHtmlString's appendString:("<br /><br />")
###########################
###########################

ocidHtmlString's appendString:(("<table><caption>ここからはSU版です。一般利用出来ません<br />企業向きユーザー用です</caption><thead><tr><th>#</th><th>TYPE</th><th>ARCHITECTURE</th><th>VERSION</th><th>LINK</th></tr></thead><tbody>") as text)

(ocidHtmlString's appendString:("<tr>"))
(ocidHtmlString's appendString:("<td colspan=\"5\" class=\"number\">Product：現在のSU版</td>"))
(ocidHtmlString's appendString:("</tr>"))

###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacODSUProduction") as text
set strName to ("SU版Production") as text
set strIconFileName to ("Stable_32x32.png") as text


#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat



###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacODSUEnterprise") as text
set strName to ("SU版Enterprise Deferred") as text
set strIconFileName to ("Ent_32x32.png") as text


#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat



###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacODSUMsitFast") as text
set strName to ("SU版Can Fast") as text
set strIconFileName to ("Can_32x32.png") as text



#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat


###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacODSUMsitSlow") as text
set strName to ("SU版Dev Slow") as text
set strIconFileName to ("Dev_32x32.png") as text



#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat


###########################
#URL
set strURL to ("https://g.live.com/0USSDMC_W5T/MacODSUInsiders") as text
set strName to ("SU版Beta Insiders") as text
set strIconFileName to ("Beta_32x32.png") as text



#URLリダイレクトの取得
set ocidRedirectURL to doGetReDirect(strURL)

#Plistの取得
set ocidRootDict to doGetURL2Plist(ocidRedirectURL)
set ocidManifestArray to ocidRootDict's objectForKey:("ManifestArray")
set numCntArray to ocidManifestArray's |count|()


repeat with numItemNo from 0 to (numCntArray - 1) by 1
	set ocidManifestDict to (ocidManifestArray's objectAtIndex:(numItemNo))
	#URL取得
	set ocidVersion to (ocidManifestDict's objectForKey:("CFBundleShortVersionString"))
	set ocidIntelZipURL to (ocidManifestDict's objectForKey:("BinaryURL"))
	set ocidIntelPkgURL to (ocidManifestDict's objectForKey:("PkgBinaryURL"))
	set ocidUnivetsalZipURL to (ocidManifestDict's objectForKey:("UniversalBinaryURL"))
	set ocidUnivetsalPkgURL to (ocidManifestDict's objectForKey:("UniversalPkgBinaryURL"))
	#バージョン取得
	
	
	if ocidIntelZipURL ≠ (missing value) then
		set ocidIntelZipVer to doGetVersionNo(ocidIntelZipURL)
		#ZIP INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidIntelPkgURL ≠ (missing value) then
		set ocidIntelPkgVer to doGetVersionNo(ocidIntelPkgURL)
		#PKG INTEL
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/intel_32x32.png\" alt=\"Type\"> Intel </span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidIntelPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidIntelPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.pkg\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalZipURL ≠ (missing value) then
		set ocidUnivetsalZipVer to doGetVersionNo(ocidUnivetsalZipURL)
		#ZIP UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalZipVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalZipURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/zip_32x32.png\" alt=\"OneDrive.zip\"></a>ZIP</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
	if ocidUnivetsalPkgURL ≠ (missing value) then
		set ocidUnivetsalPkgVer to doGetVersionNo(ocidUnivetsalPkgURL)
		#PKG UNI
		set numLineNo to (numLineNo + 1) as integer
		set strLineNO to doZeroPad(numLineNo, 2) as text
		(ocidHtmlString's appendString:("<tr>"))
		(ocidHtmlString's appendString:("<td class=\"number\">" & strLineNO & "</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/" & strIconFileName & "\" alt=\"Type\"> " & strName & " </span></td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/uni_32x32.png\" alt=\"Type\">Universal</span></td>"))
		(ocidHtmlString's appendString:("<td class=\"version\">"))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgVer))
		(ocidHtmlString's appendString:("</td>"))
		(ocidHtmlString's appendString:("<td><span class=\"arch\"><a class=\"download\" href=\""))
		(ocidHtmlString's appendString:(ocidUnivetsalPkgURL))
		(ocidHtmlString's appendString:("\" aria-label=\"Download\"><img src=\"https://raw.githubusercontent.com/force4u/AppleScript/refs/heads/main/installPkg/Microsoft/OneDrive/Icons/com.apple.installer-package_32x32.png\" alt=\"OneDrive.zip\"></a>PKG</span></td>"))
		(ocidHtmlString's appendString:("<tr>"))
	end if
end repeat




ocidHtmlString's appendString:("</tbody></table></div></div></body></html>")

###########################
#保存先
set ocidTempDirURL to appFileManager's temporaryDirectory()
set ocidUUID to refMe's NSUUID's alloc()'s init()
set ocidUUIDString to ocidUUID's UUIDString
set ocidSaveDirPathURL to ocidTempDirURL's URLByAppendingPathComponent:(ocidUUIDString) isDirectory:(true)
set ocidAttrDict to refMe's NSMutableDictionary's alloc()'s init()
ocidAttrDict's setValue:(511) forKey:(refMe's NSFilePosixPermissions)
set listDone to appFileManager's createDirectoryAtURL:(ocidSaveDirPathURL) withIntermediateDirectories:(true) attributes:(ocidAttrDict) |error|:(reference)
set strFileName to "index.html" as text
set ocidSaveFilePathURL to ocidSaveDirPathURL's URLByAppendingPathComponent:(strFileName) isDirectory:(false)
###########################
#
set listDone to ocidHtmlString's writeToURL:(ocidSaveFilePathURL) atomically:(true) encoding:(refMe's NSUTF8StringEncoding) |error|:(reference)
#
set appWorkspace to refMe's NSWorkspace's sharedWorkspace()
set boolDone to appWorkspace's openURL:(ocidSaveFilePathURL)
set appFinderArray to refMe's NSRunningApplication's runningApplicationsWithBundleIdentifier:("com.apple.finder")
set appFinder to appFinderArray's firstObject()
set boolDone to appFinder's activateWithOptions:(refMe's NSApplicationActivateIgnoringOtherApps)
set boolDone to appWorkspace's openURL:(ocidSaveDirPathURL)
set appFinderArray to refMe's NSRunningApplication's runningApplicationsWithBundleIdentifier:("com.apple.finder")
set appFinder to appFinderArray's firstObject()
set boolDone to appFinder's activateWithOptions:(refMe's NSApplicationActivateIgnoringOtherApps)





return


###########################
#

to doHtmlTitled(ocdiVersion)
	set strVersion to ocdiVersion as text
	set strDateNo to doGetDateNo("yyyyMMdd") as text
	
	set strHeader to ("<!DOCTYPE html><html lang=\"ja\"><head><meta charset=\"UTF-8\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1\"><title>Microsoft OneDrive インストーラー・リスト（バージョン:" & strVersion & ": " & strDateNo & "）</title><style>:root {--bg: #f5f6f8;--surface: #ffffff;--border: #e8eaee;--text: #252a35;--muted: #858c99;--accent: #3478f6;}* {box-sizing: border-box;}body {margin: 0;padding: 32px 16px;background: var(--bg);color: var(--text);font-family: -apple-system, BlinkMacSystemFont,\"Helvetica Neue\", sans-serif;}.container {max-width: 900px;margin: auto;background: var(--surface);border: 1px solid var(--border);border-radius: 14px;overflow: hidden;box-shadow: 0 4px 20px rgba(0,0,0,.035);}.header {padding: 22px 24px;font-size: 18px;font-weight: 650;}.table-wrap {overflow-x: auto;}table {width: 100%;border-collapse: collapse;white-space: nowrap;text-align: left;}thead {background: #f8f9fb;}th {padding: 13px 16px;color: var(--muted);font-size: 11px;font-weight: 650;letter-spacing: .07em;}td {padding: 16px;border-top: 1px solid var(--border);font-size: 13px;}tbody tr {transition: background .18s ease;}tbody tr:hover {background: #f7f9fd;}.number {color: var(--muted);font-variant-numeric: tabular-nums;}.type-icon {display: inline-flex;width: 34px;height: 34px;align-items: center;justify-content: center;}.arch {display: inline-block;padding: 5px 9px;border-radius: 6px;background: #f0f2f5;color: #596273;font-size: 11px;font-weight: 600;}.version {font-family: ui-monospace, SFMono-Regular,Menlo, monospace;font-size: 12px;letter-spacing: .025em;font-variant-numeric: tabular-nums;}.download {display: inline-flex;width: 34px;height: 34px;align-items: center;justify-content: center;border-radius: 9px;color: var(--accent);background: #edf3ff;text-decoration: none;transition: .18s ease;}.download:hover {color: white;background: var(--accent);transform: translateY(-1px);}.download img {width: 32px;height: 32px;object-fit: contain;}@media (max-width: 600px) {body {padding: 16px 8px;}th, td {padding: 13px 12px;}}</style></head><body>") as text
	
	set strHeader to strHeader & ("" & linefeed & linefeed & linefeed & linefeed & "") as text
	set strHeader to strHeader & ("Microsoft OneDrive インストーラー・リスト（バージョン:" & strVersion & ": " & strDateNo & "）") as text
	set strHeader to strHeader & ("" & linefeed & linefeed & linefeed & linefeed & "") as text
	
	set strHeader to strHeader & ("<div class=\"container\" style=\"background-color: white;\" >") as text
	
	set strHeader to strHeader & ("<div style=\"clear: both; text-align: center;background-color: transparent;\">
<img alt=\"OneDrive Standalone Available Downloads\" width=\"720\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEiJrxuuf3pLLfCMRcCQvDiLErUX_WVshYPe4I_BH1t-yxgZfVFxmj0GGyWb8uk44UUc0OpeVsyMHzOKdcvsCQ3Vz2yIYq7nGeAxTvo1ogCFlwwBKOSwxAKpF_EcjzDBQ2jTbcW-6HvIIJENInaSDL7VuVIdgVLyz2PgmQwek2QgWbd_7TwmqZ8eZuhE9W27/s1600/Color%202.png\" style=\"background-color: transparent;\"/>") as text
	
	
	set strHeader to strHeader & ("<div class=\"separator\" style=\"clear: both; text-align: center;\">
<a href=\"https://amzn.to/4rWM3n2\" style=\"display: block; padding: 1em 0; text-align: center; \">
<img alt=\"\" border=\"0\" data-original-height=\"120\" data-original-width=\"720\" src=\"https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhvwIg51LY3Q2xIc2ox7ycY8V4GdyIhh9puKwMAXIsBEGp2llnnjTAoBczxymgz5dYteJp-XQxLG5PTbWmEHyGJiAjuKuF_Zg0AEHb1ZCiwQaftLXoBZcF2fMUH4JPAhmtTdzjRpEG3MczRouZZkGYMrsdLavUXixdDNRYauODuuYbwlbeui176o_2ZfDbS/s1600/ad_720x120.png\"/></a></div>") as text
	
	set strVersion to ocdiVersion as text
	set strDateNo to doGetDateNo("yyyyMMdd") as text
	
	set strHeader to strHeader & ("<div class=\"header\">Microsoft OneDrive インストーラー・リスト<br />（バージョン:" & strVersion & ": " & strDateNo & "）</div><div class=\"table-wrap\">") as text
	
	
	
	set strHeader to strHeader & ("
<div class=\"external-article-widget\" style=\"background-color: white; background-repeat: no-repeat; border-color: rgba(8, 19, 26, 0.32); border-image: none 100% / 1 / 0 stretch; border-radius: 8px; border-style: solid; border-width: 1px; box-sizing: inherit; color: #08131a; display: table; font-family: &quot;Helvetica Neue&quot;, &quot;Hiragino Sans&quot;, &quot;Hiragino Kaku Gothic ProN&quot;, Arial, &quot;Noto Sans JP&quot;, Meiryo, sans-serif; font-size: 16px; margin: 0px; padding: 0px; transition: border 0.2s cubic-bezier(0.34, 1.56, 0.64, 1); width: 720px;\"><a href=\"https://note.com/search?context=note&amp;q=from%3A%40quicktimer%20&amp;sort=new\" rel=\"noopener nofollow\" style=\"background-color: initial; background-repeat: no-repeat; border: 0px solid; box-sizing: inherit; color: #08131a; cursor: pointer; display: table-cell; flex-direction: column; flex: 110%; margin: 0px; outline-width: 0px; padding: 16px; text-decoration-line: none; vertical-align: middle; width: 398px;\" target=\"_blank\"><span class=\"external-article-widget-title\" style=\"-webkit-box-orient: vertical; -webkit-line-clamp: 2; background-repeat: no-repeat; border: 0px solid; box-sizing: inherit; display: -webkit-box; font-weight: 600; margin: 0px 0px 8px; overflow: hidden; padding: 0px; word-break: break-all;\"></span><span class=\"external-article-widget-description\" color=\"rgba(8, 19, 26, 0.66)\" style=\"-webkit-box-orient: vertical; -webkit-line-clamp: 2; background-repeat: no-repeat; border: 0px solid; box-sizing: inherit; display: -webkit-box; font-size: 12px; line-height: 1.5; margin: 0px 0px 4px; max-height: 3em; overflow: hidden; padding: 0px; word-break: break-all;\">NOTE記事一覧です</span><span class=\"external-article-widget-url\" style=\"background-repeat: no-repeat; border: 0px solid; box-sizing: inherit; display: block; font-size: 12px; line-height: 1.5; margin: 0px; padding: 0px;\">note.com</span></a><a class=\"external-article-widget-image\" href=\"https://note.com/search?context=note&amp;q=from%3A%40quicktimer%20&amp;sort=new\" rel=\"noopener nofollow\" style=\"background-color: initial; background-image: url(&quot;https://assets.st-note.com/img/1774314424-WRFDrvUsmuNHnQLpeAx2OCZi.png&quot;); background-position: 50% center; background-repeat: no-repeat; background-size: cover; border-bottom-color: initial; border-image: initial; border-left-color: rgb(245, 248, 250); border-radius: 0px 8px 8px 0px; border-right-color: initial; border-style: solid; border-top-color: initial; border-width: 0px 0px 0px 1px; box-sizing: inherit; cursor: pointer; display: table-cell; flex-direction: column; flex: 0 1 0%; height: 150px; margin: 0px; min-width: 220px; padding: 16px; text-decoration-line: none; vertical-align: middle; width: 225px;\" target=\"_blank\"></a></div>
<style>.jump-link {text-align: center;margin: 10px 0;}.jump-link a {display: inline-block;width: 80%;max-width: 560px;padding: 12px 0;background-color: #6ECAC4;color: #2288bb !important;text-decoration: none;font-weight: bold;border-radius: 25px;transition: all 0.3s ease;box-shadow: 0 4px 0 #56b0aa;}.jump-link a:hover {background-color: #89dad4;transform: translateY(2px);box-shadow: 0 2px 0 #56b0aa;text-decoration: none;}</style><br / ><!--more--><br / >") as text
	
	
	
	
	
	set strHeader to strHeader & ("<style>:root {--bg: #f5f6f8;--surface: #ffffff;--border: #e8eaee;--text: #252a35;--muted: #858c99;--accent: #3478f6;}* {box-sizing: border-box;}body {margin: 0;padding: 32px 16px;background: var(--bg);color: var(--text);font-family: -apple-system, BlinkMacSystemFont,\"Helvetica Neue\", sans-serif;background-color: white;}.container {max-width: 900px;margin: auto;background: var(--surface);border: 1px solid var(--border);border-radius: 14px;overflow: hidden;box-shadow: 0 4px 20px rgba(0,0,0,.035);}.header {padding: 22px 24px;font-size: 18px;font-weight: 650;}.table-wrap {overflow-x: auto;}table {width: 100%;border-collapse: collapse;white-space: nowrap;text-align: left;}thead {background: #f8f9fb;}th {padding: 13px 16px;color: var(--muted);font-size: 11px;font-weight: 650;letter-spacing: .07em;}td {padding: 16px;border-top: 1px solid var(--border);font-size: 13px;}tbody tr {transition: background .18s ease;}tbody tr:hover {background: #f7f9fd;}.number {color: var(--muted);font-variant-numeric: tabular-nums;}.type-icon {display: inline-flex;width: 34px;height: 34px;align-items: center;justify-content: center;}.arch {display: inline-block;padding: 5px 9px;border-radius: 6px;background: #f0f2f5;color: #596273;font-size: 11px;font-weight: 600;}.version {font-family: ui-monospace, SFMono-Regular,Menlo, monospace;font-size: 12px;letter-spacing: .025em;font-variant-numeric: tabular-nums;}.download {display: inline-flex;width: 34px;height: 34px;align-items: center;justify-content: center;border-radius: 9px;color: var(--accent);background: #edf3ff;text-decoration: none;transition: .18s ease;}.download:hover {color: white;background: var(--accent);transform: translateY(-1px);}.download img {width: 32px;height: 32px;object-fit: contain;}@media (max-width: 600px) {body {padding: 16px 8px;}th, td {padding: 13px 12px;}}</style>") as text
	
	
	set strHeader to strHeader & ("<table><caption>一般ユーザーは、Stable Product版のPKGを使用してください。<br />ベータ版は、テスト目的でのみ使用してください。<br />管理者権限の無いユーザーはZIP版を使用してください。</caption><thead><tr><th>#</th><th>TYPE</th><th>ARCHITECTURE</th><th>VERSION</th><th>LINK</th></tr></thead><tbody>") as text
	
	
	
	#HTML
	set ocidHtmlString to refMe's NSMutableString's alloc()'s init()
	ocidHtmlString's appendString:(strHeader)
	
	
	###########################
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">FWlink</td>"))
	(ocidHtmlString's appendString:("<td colspan=\"4\" class=\"number\"> Microsoft OneDrive 一般向きリリース:&nbsp;<a href=\"https://go.microsoft.com/fwlink/?linkid=823060\" aria-label=\"リリース\">[LINK]</a>&nbsp;https://go.microsoft.com/fwlink/?linkid=823060</td>"))
	(ocidHtmlString's appendString:("</tr>"))
	
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">FWlink</td>"))
	(ocidHtmlString's appendString:("<td colspan=\"4\" class=\"number\">Microsoft OneDrive  一般向きロール アウト用:&nbsp;<a href=\"https://go.microsoft.com/fwlink/?linkid=861011\" aria-label=\"リリース\">[LINK]</a>&nbsp;https://go.microsoft.com/fwlink/?linkid=861011</td>"))
	(ocidHtmlString's appendString:("</tr>"))
	
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\">FWlink</td>"))
	(ocidHtmlString's appendString:("<td colspan=\"4\" class=\"number\">Microsoft OneDrive AppStore版:&nbsp;<a href=\"https://go.microsoft.com/fwlink/p/?LinkId=248255\" aria-label=\"AppStore版\">[LINK]</a>&nbsp;https://go.microsoft.com/fwlink/p/?LinkId=248255</td>"))
	(ocidHtmlString's appendString:("</tr>"))
	
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\"> FWlink </td>"))
	(ocidHtmlString's appendString:("<td colspan=\"4\" class=\"number\">Microsoft 365 for macOS:&nbsp;<a href=\"https://go.microsoft.com/fwlink/?linkid=525133\" aria-label=\"Microsoft 365\">[LINK]</a>&nbsp;https://go.microsoft.com/fwlink/?linkid=525133</td>"))
	(ocidHtmlString's appendString:("</tr>"))
	
	
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\"> FWlink </td>"))
	(ocidHtmlString's appendString:("<td colspan=\"4\" class=\"number\">Microsoft 365 Pro for macOS:&nbsp;<a href=\"https://go.microsoft.com/fwlink/?linkid=2009112\" aria-label=\"Microsoft 365\">[LINK]</a>&nbsp;https://go.microsoft.com/fwlink/?linkid=2009112</td>"))
	(ocidHtmlString's appendString:("</tr>"))
	
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\"> FWlink </td>"))
	(ocidHtmlString's appendString:("<td colspan=\"4\" class=\"number\">Microsoft Office 365 Home for macOS:&nbsp;<a href=\"https://go.microsoft.com/fwlink/?linkid=799520\" aria-label=\"Microsoft 365\">[LINK]</a>&nbsp;https://go.microsoft.com/fwlink/?linkid=799520</td>"))
	(ocidHtmlString's appendString:("</tr>"))
	
	
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td class=\"number\"> FWlink </td>"))
	(ocidHtmlString's appendString:("<td colspan=\"4\" class=\"number\">Microsoft Office 365 LTSC for macOS:&nbsp;<a href=\"https://go.microsoft.com/fwlink/?linkid=2244846\" aria-label=\"Microsoft 365\">[LINK]</a>&nbsp;https://go.microsoft.com/fwlink/?linkid=2244846</td>"))
	(ocidHtmlString's appendString:("</tr>"))
	
	(ocidHtmlString's appendString:("<tr>"))
	(ocidHtmlString's appendString:("<td colspan=\"5\" class=\"number\">Product：現在の一般向き<a href=\"https://learn.microsoft.com/ja-jp/sharepoint/sync-release-notes?tabs=macos#macos-production-ring\" aria-label=\"運用リング\"> 運用リング</a> <br />Production相当『リリースビルド』と<br />一つ前の Rollout『ロール アウト』がある</td>"))
	(ocidHtmlString's appendString:("</tr>"))
	
	
	return ocidHtmlString
	
end doHtmlTitled

###########################
#バージョン番号の取得
to doGetVersionNo(argURLstring)
	set ocidVersionString to (missing value)
	set ocidStringArray to argURLstring's componentsSeparatedByString:("/")
	set numCntArray to ocidStringArray's |count|()
	
	set ocidCharSet to refMe's NSCharacterSet's characterSetWithCharactersInString:("0123456789")
	set ocidCharSetRev to ocidCharSet's invertedSet()
	
	repeat with numItemNo from 0 to (numCntArray - 1) by 1
		
		set itemPath to (ocidStringArray's objectAtIndex:(numItemNo))
		set rangeMatch to (itemPath's rangeOfCharacterFromSet:(ocidCharSet))
		set ocidLocaltion to rangeMatch's location()
		if ocidLocaltion ≠ refNotFound then
			set boolValid to (itemPath's hasPrefix:("."))
			if boolValid is false then
				set boolValid to (itemPath's hasSuffix:("."))
				if boolValid is false then
					set ocidVersionString to itemPath
					exit repeat
				end if
			end if
		end if
	end repeat
	if ocidVersionString = (missing value) then
		return false
	end if
	return ocidVersionString
end doGetVersionNo



###########################
#データの取得
to doGetURL2Plist(argPlistURL)
	
	set ocidOption to (refMe's NSDataReadingMappedIfSafe)
	set listResponse to refMe's NSData's alloc()'s initWithContentsOfURL:(argPlistURL) options:(ocidOption) |error|:(reference)
	if (item 2 of listResponse) = (missing value) then
		set ocidReadData to (item 1 of listResponse)
	else if (item 2 of listResponse) ≠ (missing value) then
		set strErrorNO to (item 2 of listResponse)'s code() as text
		set strErrorMes to (item 2 of listResponse)'s localizedDescription() as text
		refMe's NSLog("■：" & strErrorNO & strErrorMes)
		log "initWithContentsOfURL エラーしました" & strErrorNO & strErrorMes
		return false
	end if
	
	#NSPropertyListSerialization
	set ocidOption to (refMe's NSPropertyListMutableContainersAndLeaves)
	set listResponse to (refMe's NSPropertyListSerialization's propertyListWithData:(ocidReadData) options:(ocidOption) format:(reference) |error|:(reference))
	if ((third item of listResponse) = (missing value)) then
		set ocidPlistDict to (first item of listResponse)
		if (second item of listResponse) = 100 then
			set ocidFormat to (refMe's NSPropertyListXMLFormat_v1_0)
		else if (second item of listResponse) = 200 then
			set ocidFormat to (refMe's NSPropertyListBinaryFormat_v1_0)
		else if (second item of listResponse) = 1 then
			set ocidFormat to (refMe's NSPropertyListOpenStepFormat)
		end if
	else if ((first item of listResponse) = (missing value)) or ((first item of listResponse) is false) then
		set strErrorNO to (third item of listResponse)'s code() as text
		set strErrorMes to (third item of listResponse)'s localizedDescription() as text
		refMe's NSLog("■：" & strErrorNO & strErrorMes)
		log "propertyListWithData エラーしました" & strErrorNO & strErrorMes
		return false
	else if ((third item of listResponse) ≠ (missing value)) then
		set strErrorNO to (third item of listResponse)'s code() as text
		set strErrorMes to (third item of listResponse)'s localizedDescription() as text
		refMe's NSLog("■：" & strErrorNO & strErrorMes)
		log "propertyListWithData エラーしました" & strErrorNO & strErrorMes
		return false
	end if
	return ocidPlistDict
end doGetURL2Plist

###########################
#リダイレクト取得
to doGetReDirect(argURLstring)
	set ocidRedirectURL to (missing value)
	set coidURLStr to refMe's NSString's stringWithString:(argURLstring)
	set coidURL to refMe's NSURL's URLWithString:(coidURLStr)
	#NSMutableURLRequest
	set appRequest to refMe's NSMutableURLRequest's requestWithURL:(coidURL)
	#NSURLSessionConfiguration
	set ocidConf to refMe's NSURLSessionConfiguration's defaultSessionConfiguration()
	ocidConf's setTimeoutIntervalForRequest:(15.0)
	ocidConf's setTimeoutIntervalForResource:(30.0)
	ocidConf's setHTTPShouldSetCookies:(true)
	#NSOperationQueue
	set appQueue to refMe's NSOperationQueue's mainQueue()
	#NSURLSession
	set appSession to refMe's NSURLSession's sessionWithConfiguration:(ocidConf) delegate:("self") delegateQueue:(appQueue)
	#NSTask
	set appTask to appSession's dataTaskWithURL:(coidURL) completionHandler:(missing value)
	#タスク　開始
	appTask's resume()
	#最大５秒のループ
	repeat 10 times
		#タスクのステータス取得
		set ocidStatue to appTask's state()
		log ocidStatue as text
		#実行中なら
		#レスポンスの内容を取得して
		set ocidResponse to appTask's response()
		
		#まだ取得できない状態なら
		if ocidResponse = (missing value) then
			#１秒待つ
			delay 1
		else
			#レスポンスが取得できたら
			log ocidResponse's statusCode()
			#クラスを確認（なければここでエラーになる）
			log (ocidResponse's isKindOfClass:(refMe's NSHTTPURLResponse's |class|))
			#リダイレクトされたURLを取得して
			set ocidRedirectURL to ocidResponse's |URL|()
			exit repeat
		end if
	end repeat
	#タスクをキャンセル終了する
	appTask's cancel()
	#戻り値
	if ocidRedirectURL = (missing value) then
		return false
	end if
	return ocidRedirectURL
	
end doGetReDirect



#####################
#
###doZeroPad(値, 桁数)
to doZeroPad(numZero, numDigits2Pad)
	set theZeroDig to "" as text
	repeat (numDigits2Pad - 1) times
		set theZeroDig to (theZeroDig & "0") as text
	end repeat
	set theZeroMax to 1
	set theZeroMax to (theZeroMax & theZeroDig) as text
	if numZero < theZeroMax then
		return text -numDigits2Pad through -1 of (theZeroDig & numZero)
	else
		return numZero as text
	end if
end doZeroPad



#####################
#日付情報の取得
to doGetDateNo(argFormatStrings)
	set ocidDate to refMe's NSDate's |date|()
	set ocidNSDateFormatter to refMe's NSDateFormatter's alloc()'s init()
	set ocidLocation to (refMe's NSLocale's localeWithLocaleIdentifier:"ja_JP_POSIX")
	ocidNSDateFormatter's setLocale:(ocidLocation)
	ocidNSDateFormatter's setDateFormat:(argFormatStrings)
	set ocidDateAndTime to ocidNSDateFormatter's stringFromDate:(ocidDate)
	set strDateAndTime to ocidDateAndTime as text
	return strDateAndTime
end doGetDateNo

