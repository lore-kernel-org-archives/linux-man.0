Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.16.66.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254525;
	b=WyrGpe602akDgrtRzd+Jtjpq3Ht1WrFbLKOOWOB1f7TYkKZzGeFuq1uskmL36Tyvsi+c
	 yPt8Sn1zgeuZXZL3Mllv1e+ebYqGSIX02CVI74XBbko+GUPIZsEnLtGVuP39HW5ACocuy
	 deiuiTi+DVd6RDXodOBEJMDiSoOBEtE3uCpQ4H+Jmhy0OzkHMBz6Qnvkboc9xhMHeqO9u
	 ojpdbO/dwXenJH46xepmxLWcjir/zf+18IxjbhL/bVW15Mb4OZvyq30LBV/EkpSEQL+Ts
	 Yudo1kCebh+vdpnKYFh7ramlSsw/ZPkfqn3gz6eIWHAGqlOC/9x3boMh7+23ONSRWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254525;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=+c3hsSJed0td+v+YNhzHV8dTk8edo8QQwueMDFYXLVg=;
	b=T1xWaalyL3UFfDKoJOwUbOT094Y6201pl1UVY342woeINkAWNHM3XAlB/OeZ6y2oZiHs
	 2bIh++j0daka5s13Pmguo6KGjUC/3FybbstAk8ED8X2MGrY3Qdjfy6t0O45YN02p8n8cO
	 4SVOiVKXpw581An6fH3MXD6TCurFVr/Vp2yiS6jmYBXBDzZAZFo1q5mN6uYed1mbENPMJ
	 I+lsbCovrFBnIirwRpdtJCJlCc648tpLixyd/72qoYiFepbApgwe3BPhEEf2W90KkBNc8
	 xI6xj/xWcC6gS7PnwUG7JQhNqcbMamN8XqZ2JlAGBBegj4QZgDn2gMnTugCdIb9Qecw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=knowledgelink-corp.jp;
	spf=pass smtp.mailfrom=blh4s.4307087.manager.combzmail.jp;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b="Dfinslx/";
	arc=none smtp.remote-ip=160.16.66.31
Received: from blh4s.4307087.manager.combzmail.jp (blh4s.4307087.manager.combzmail.jp [160.16.66.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A68E606A322
	for <linux-man@vger.kernel.org>; Wed,  2 Dec 2026 23:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A68E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=knowledgelink-corp.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4s.4307087.manager.combzmail.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=Dfinslx/
Received: by blh4s.4307087.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jfvJ550hCz1V; Wed,  2 Dec 2026 23:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=trust.mailmsg.net;
 h=Content-Type: Date: Message-ID: Subject: To: From: List-Unsubscribe:
 List-Unsubscribe-Post: MIME-Version: Content-Transfer-Encoding: from:
 sender: sender: reply-to: reply-to: subject: date: message-id: to: cc: cc:
 bcc: bcc: mime-version: content-type: content-transfer-encoding:
 content-id: content-id: content-description: content-description:
 resent-date: resent-date: resent-from: resent-from: resent-sender:
 resent-sender: resent-to: resent-to: resent-cc: resent-cc:
 resent-message-id: resent-message-id: in-reply-to: in-reply-to:
 references: references: list-id: list-id: list-help: list-help:
 list-unsubscribe: list-unsubscribe-post: list-subscribe: list-subscribe:
 list-post: list-post: list-owner: list-owner: list-archive: list-archive;
 q=dns/txt; s=tps-dkim; t=1796254422; x=1796283222;
 bh=+c3hsSJed0td+v+YNhzHV8dTk8edo8QQwueMDFYXLVg=;
 b=Dfinslx/DUQBYxWN06avoVQ6LCIYkPc2667b/uUen2KCiVIxdM3UB6LYp9OGWHR3yLQfcEuQG
 bao8Zfz7lHbiL9Bk2VjlWlm4GGoSPS1M4VEWPyl4hAoSLDdfLXq57aFWWOUozprKVibP5/uVON3
 vJOs0BtTmhkOLEshlrcPj/0RkedsnfCHWbeRt1fp0ytwmahA4OPZv9tuEW5lsUGzkpFfdJkSdKW
 PHfA2nQY1WeVIhJLFjfmHrsnsFUkiBgY/HY+uSv38fKXIWZp//doWEiSPfeKFJiK019EMfy079V
 oEMuxlj//x5jJQBfWcX0ZcYT8aTYT3Hfbt+esHkJZYVw==
Content-Transfer-Encoding: base64
X-Listid: Publication-627314e62ed443fdb840897e4608e4a2
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth:
 1d0u26fb9na0a7e7a7aa782dfbfce979d88x2a83b7fb0a55idc1f97cl-281b4df2278f
From: =?UTF-8?B?56We55Sw772c5LiA6Iis56S+5Zuj5rOV5Lq644OK?=
 =?UTF-8?B?44Os44OD44K444Oq44Oz44Kv?= <info@knowledgelink-corp.jp>
To: linux-man@vger.kernel.org
Subject: =?UTF-8?B?56S+6ZW344Gu5Lya56S+44Gu44CM44Ko44O844K5?=
 =?UTF-8?B?44CN44CB44GE44Gk6L6e44KB44G+44GZ44GL77yf?=
 =?UTF-8?B?44CQ57WM5Za26ICF6ZmQ5a6a44K744Of44OK44O8?= =?UTF-8?B?44CR?=
Message-ID: <3nAuH2V1BkhPaBATpx9lYW-1796254359870@knowledgelink-corp.jp>
Date: Wed, 02 Dec 2026 23:32:39 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgOODq+ODvOODq+OCkuaxuuOCgeOBn+OCieOAgeekvuWToeOBr+i+nuOCgeOCi+OBqeOB
k+OCjeOBiwrjgIDjgIzov7fjgo/jgarjgY/jgI3jgarjgaPjgZ/jgIIK44CACuOAgOOBk+OCjOOB
vuOBp+OBqzQsODAw56S+5Lul5LiK44G444Gu5pSv5o+044GL44KJ5YiG44GL44Gj44GfCuOAgArj
gIDigJzlh6HkurrigJ3jgpLluLjli53pm4blm6PjgavlpInjgYjjgosK44CA44Or44O844Or44Gu
44Gk44GP44KK5pa544KSCuOAgArjgIDmrKHjga7mnJ3npLzjgYvjgonlrp/ot7XjgafjgY3jgovl
vaLjgacK44CA5YiG44GL44KK44KE44GZ44GP5LiB5a+n44Gr44GK5Lyd44GI44GX44G+44GZ44CC
CgrilI/igKYgT3ZlcnZpZXcg4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm
4oCm4oCm4oCm4pSTCuOAgArjgIDjgIzjgYLjgYTjgaTjgYzovp7jgoHjgZ/jgonjgIHjgYbjgaHj
ga/lm57jgovjga7jgYvvvJ/jgI0K44CACuOAgOOAgOOCqOODvOOCueOBq+mgvOOCieOBmuKAnOWH
oeS6uuKAneOCkgrjgIDjgIDluLjli53pm4blm6PjgavlpInjgYjjgovjg6vjg7zjg6vjga7jgaTj
gY/jgormlrkKCuOAgOOAgOOAgOOAgOOAgOOAgOOAgOOAgOKAleKAleKAlQrjgIDjgIDml6XjgIDm
mYLjgIAxMuaciDnml6XvvIjmsLTvvIkxMzowMC0xNTowMArjgIDjgIDjgIDjgIDjgIDjgIAxMuac
iDIz5pel77yI5rC077yJMTM6MDAtMTU6MDAK44CA44CA44CA44CA44CA44CA4oC75YaF5a6544Gv
5ZCM44GY44Gn44GZ44CCCuOAgArjgIDjgIDkvJrjgIDloLTjgIBab29t54Sh5paZ6ZaL5YKs77yP
5a6a5ZOhMTAw5ZCNCuOAgOOAgOS6i+WLmeWxgOOAgOODiuODrOODg+OCuOODquODs+OCr+OCu+OD
n+ODiuODvOeqk+WPowrjgIAK44CA44CA6Kmz57Sw44Gv44GT44Gh44KJCuOAgOOAgGh0dHBzOi8v
a25vd2xlZGdlLWNvLmpwL3J1bGUvCgrilJfigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbi
gKbigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbilJsK44CACuOAgArjgIDlpJrj
gY/jga7npL7plbfjgajjgYroqbHjgZfjgZnjgovkuK3jgacK44CA44GT44Gu44KI44GG44Gq44GK
5oKp44G/44KS44KI44GP5Ly644GE44G+44GZ44CCCuOAgArjgIDjgIDjg7vjgqjjg7zjgrnjgYzo
vp7jgoHjgZ/jgonjgIHlo7LkuIrjgYzlpKfjgY3jgY/okL3jgaHjgosK44CA44CA44O75pyd56S8
44Gr6YGF44KM44Gm44GP44KL56S+5ZOh44GM44GE44Gm44KC44CB6Kqw44KC5L2V44KC6KiA44KP
44Gq44GECuOAgOOAgOODu+WQjOOBmOODn+OCueOBq+OAgeavjuWbnuiqrOaVmeOAguOBneOBruW+
jOOAgeiHquW3seWrjOaCquOBq+OBquOCiwoK44CA56CU5L+u44KC44CB44Kv44Os44OJ44KC44CB
6KmV5L6h5Yi25bqm44KC6Kmm44GX44Gf44CCCuOAgOOBneOCjOOBp+OCguaUueWWhOOBr+e2muOB
i+OBmuOAjOe1kOWxgOOBr+S6uuasoeesrOOBquOBruOBi+OAjeOBqOaEn+OBmOOBpuOBhOOCi+OA
ggrjgIAK44CACuOAgOOBneOCk+OBquOBiuaCqeOBv+OCkuino+axuuOBl+OAgeaIkOaenOOCkueU
n+OBv+WHuuOBmeS8muekvuOBq+S4gOWkieOBleOBm+OCiwrjgIDmnKzos6rjgpLjgaTjgYTjgZ/j
gIHjg6vjg7zjg6vjgaXjgY/jgorjgpLjgYrkvJ3jgYjjgZfjgb7jgZnjgIIKCuOAgArigJUg44K7
44Of44OK44O844Gn5b6X44KJ44KM44KL44GT44GoIOKAlQoK44CA44O744Or44O844Or44KS5aKX
44KE44GZ44Go56S+5ZOh44Gv6L6e44KB44KL44Gu44GL77yf44G444Gu562U44GICuOAgOODu+OA
jOWnv+WLouOBruODq+ODvOODq+OAjeOBruaxuuOCgeaWuQrjgIDjg7vjgIzlrozlhajntZDmnpzj
gI3jga7mjIfnpLrjgavmm7jjgY3mj5vjgYjjgovmlrnms5UK44CA44O744Ko44Op44O85pmC44Gr
5LiK5Y+444GM44GL44GR44KL44CM5LiA6KiA44CNCuOAgArjgIAK44CA44GE44Ga44KM44KC44CB
57+M5pel44Gu5pyd56S844GL44KJ6Kmm44GX44Gm44GE44Gf44Gg44GR44KL5YaF5a6544Gn44GZ
44CCCuOAgArjgIDoh6rnpL7jga7ntYTnuZTjgavluIzmnJvjgpLmjIHjgaTjgZ/jgoHjga7msJfj
gaXjgY3jgpLlvpfjgonjgozjgosK44CA5YaF5a6544Go44Gq44Gj44Gm44GK44KK44G+44GZ44Gu
44Gn44CB44Gc44Gy44GU6KaW6IG044GP44Gg44GV44GE44CC44CACuOAgArjgIAKXy9fL18vXy9f
L18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fLwoK44CA5LiA6Iis56S+5Zuj5rOV
5Lq644OK44Os44OD44K444Oq44Oz44KvCuOAgOadseS6rOmDveWNg+S7o+eUsOWMuuelnueUsOWw
j+W3neeUujEtOC0zCuOAgOOCu+ODn+ODiuODvOeqk+WPo++8mjAzLTUyNTYtNzYzOAoK4oCm4oCm
4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm
4oCm4oCm4oCm4oCm4oCmCuOAgOODoeODvOODq+ahiOWGheOBjOS4jeimgeOBquaWueOBq+OBr+OB
lOi/t+aDkeOCkuOBiuaOm+OBkeOBl+OBvuOBl+OBpgrjgIDlpKflpInnlLPjgZfoqLPjgZTjgZbj
gYTjgb7jgZvjgpPjgIIK44CA44GK5omL5pWw44Gn44GZ44GM5LiL6KiYVVJM44KI44KK5omL57aa
44GN44KS44GK6aGY44GE6Ie044GX44G+44GZ44CCCuOAgArjgIDphY3kv6Hjga7op6PpmaTkvp3p
oLzjga/jgZPjgaHjgokK44CAaHR0cHM6Ly9mYy1rbm93bGVkZ2VsaW5rLWNvcnAuanAvbWFpbC8K
Cl8vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy8K
