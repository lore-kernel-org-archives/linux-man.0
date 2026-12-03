Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308608;
	b=wa6Wq22M6PyKe3HFKg8CLT41P1QUSnCfsQJdFVc8ZMZSp6l82DaI/rd2tDFHFteCndSb
	 lTNX3D1M5DAf5n3+9sfacPhYBc0AjqxdzX4BtfrDKWR5xjdWSSHTKiIPL0u6MoJHsBymV
	 +ya4yPLdt+P/8ODfu/dJkYv6ZRydvbMfsFWiBDWHS7vgEbwur+uRFmOBFh/NQsFgQns0T
	 keSzOwEzoNIGkD0F6YHuzOPFZ7lup697QwSa3loMAdBwOVbuWp2+l3OwVeMasCZxBZ2zm
	 03ilKw68xL+IdDHSCVYjvPAD4YDE09tH+8Bvh7oAHwkRiOxdvbgI3RUEtJrx5ilOUiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308608;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bbFR1mG6Ss588HE0zW8LpSlfY+9DF/EL99olmNQV3HI=;
	b=mGEOTmI2fUOByagDFaWPfM8uxcjpVyau4eqTQbHh/Gv1a+yHT0LeCtxzf2d358EQXDk0
	 g1I0RuMUl7JMuQBzsdK88gRufkQNkj4gDYSFCZnCLjwNjMYBmPRODX8h4AEeQHhHcUBfo
	 lpT+VQy90KB5Mglajtm4wfV9679bXTLOjbN+9TVdZPFlhNQwQurN0hO6n7SD/7QXn38sC
	 NgiSwhGyVf7UqBiHfI24drVxh5lb74NCcc4HkkfXSbWY8M53U2q12KXNdJFhw1tG7cJBc
	 8SdzQsS3xgD0QBMkpndx10V7RxJqlnWrnjJjdgzCqSmzoj/sUsHgb6BLyLQw3wqQudg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.fr;
	spf=pass smtp.mailfrom=live.fr;
	dkim=pass header.d=LIVE.FR header.i=@LIVE.FR header.a=rsa-sha256 header.s=selector1 header.b=YAaNthoX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.32
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011032.outbound.protection.outlook.com [52.103.32.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A505606A684
	for <linux-man@vger.kernel.org>; Thu,  3 Dec 2026 14:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A505606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=LIVE.FR header.i=@LIVE.FR header.a=rsa-sha256 header.s=selector1 header.b=YAaNthoX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JAeQZV8qwnfGXAf4RwjXP4aTzNyuOh1gcUOdfJRd5t/kjYtYLZ9y3CiL9XsKQJjxKnUZ4RGse2nBT/bTrgYBSgDVJAIlCSM+/zM5Cbs4ufiDdPL/kfRdz8MjptwPq54znWrHRPC8ujtCHXh5IrqNGBQ1hTEe4bPLXGdpiUABzusbpaXdYTuqwX0xn6AFRVdffdElNSv3nlbaRS+QmdgyQa8N2VAIytoRqliqcOu1zF0c666c6IbdJlmSsvg2cnZ2+i11SJhiZ08egEvUpeONwpl/PFLCkoo6AZhAj79hoplTDZ7s8E1xc+5fIJOl+tnrNNuMSZDFpeU/xFGgmMjLDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bbFR1mG6Ss588HE0zW8LpSlfY+9DF/EL99olmNQV3HI=;
 b=RCbxkGrPaOrg9/dAARQN9TQ7NI3vZhnNjx+nFmflisx57p/G5dhvQtsOeO5DWk22VhOa/gUqGyghn0Ha1FRzliu1nHqKKhI3Hio5OlDXVbZLv5yoAJU70rYKSmgGlA3fX0ltZF4UKc7TzgKGjG9ZUPgyPC0rnmgH7p5jOZsqsIscsSsAHsr5/w8mrR1te2CklrtCzHIDxMJqRXmd6+fd8WStJX6D3lGhhLHMJiO5lolpRO2Gp9JkZqgyfStraMy8907wei4KBc3/cDWeIqTPVq220QSeq+mqWdaxLI2ZcfySV9LlTifH/ARCLztLIuCjX13jX4riyL4NiOAMavAAEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=LIVE.FR; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bbFR1mG6Ss588HE0zW8LpSlfY+9DF/EL99olmNQV3HI=;
 b=YAaNthoXIM6cOJOkxAxoC8U7TOXPUIFJ8sJFicfbSoZRz9SE8M2Pj103F74ceXGEVd1hUaBR8WJFOoMPhuKGYZ0bM9f2oZ5JZ9Jwyt36+sczv7vr7fZLHYeYWZW8hbaItXTCIy+Wpo5iMihAXd7Bljq493hvyoqYKx0BHbmD6rvElxv/3OvZjJX34MTt6xoI9aVI+KkqDAnP+Xi/IW17kLqOm68Hg7ML1VYAfLRFf8TpcUQCTS4ibLObdqi6NMRKWM72pzK34WZsa6mYbTjKZFaDqVB+etIZSU4MhTzXZVBnyCuiN2yYRWIWB1YnYDr2LeV7THhPEcl3tRGvtcjt7g==
Received: from WA4PR02MB771723.eurprd02.prod.outlook.com
 (2603:10a6:1d0:35::17) by AM7PR02MB6355.eurprd02.prod.outlook.com
 (2603:10a6:20b:1c0::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 14:36:44 +0000
Received: from WA4PR02MB771723.eurprd02.prod.outlook.com
 ([fe80::fa9d:3a56:56bd:ea0e]) by WA4PR02MB771723.eurprd02.prod.outlook.com
 ([fe80::fa9d:3a56:56bd:ea0e%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 14:36:44 +0000
From: Yannick Le Pennec <yannick.lepennec@live.fr>
To: Alejandro Colomar <alx@kernel.org>
CC: "linux-man@vger.kernel.org" <linux-man@vger.kernel.org>
Subject: Re: [PATCH v1 0/3] man/man2const: Document fcntls F_DUPFD_QUERY,
 F_CREATED_QUERY
Thread-Topic: [PATCH v1 0/3] man/man2const: Document fcntls F_DUPFD_QUERY,
 F_CREATED_QUERY
Thread-Index: AQHdWo3ahKXl2PGRNECPOnjzYyULTrcir5cAgCkCqQA=
Date: Thu, 3 Dec 2026 14:36:43 +0000
Message-ID: <188cbea3d0c8510582d4052d39ed21914e66dd55.camel@live.fr>
References:
 <AS2PR02MB973752AF8D9D44AE6CB2DB629B9F2@AS2PR02MB9737.eurprd02.prod.outlook.com>
	 <au8XYpm0YiqKNUmG@debian>
In-Reply-To: <au8XYpm0YiqKNUmG@debian>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
user-agent: Evolution 3.62.2-1 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: WA4PR02MB771723:EE_|AM7PR02MB6355:EE_
x-ms-office365-filtering-correlation-id: 09f7d4f8-c2b6-41d4-2fb0-08df514ada35
x-ms-exchange-slblob-mailprops:
 KW6s2gPZH1dyipT8/XWlB5ovC7kO4cWuoRi1lWQ3XayBXUBpa8XGW1nzcHZYCEQUBcBwzK5cBFZ5hWqm82Fw00itASya5OjATRtpZFoRne1aHhez2yK6KYgaxGnVWM76Gsp1luizXhjpIpYjAvo6MaIaxM4YRqN0MapDXSUHXsAqGdm8i/94Ory5wUF6iobUBKkLLephX9Pjw6fdsc4+DCTbHZDJdUq5GGNJDOyqnXf3LWs58xZ5g6YMkBoVvqGvRonK3dauSChyn8ApKJjneIBImoGNUQv0bGVVQv+2AGcoWuPEZMhEGhfJeuAatgEQydss26vIpicv7ogGXCykC5m5dlpeYlsUBJBTc17HwmIATrGW1itKXXWHK5nK8LOB6cDgbaRdlr3bXKYG1Usx6EUXP2i8zWSVYgpSVR9htfg3EtHCSmJTlFOjgwq4EbXobc4FAzJFPooqnNBe4mGFslg/9tjTQJX6/e7FCi1q/HhsPJdoH1owGJu1zv97WILTNxxEHJPZE65U6qIU8jX5TCNsJkbWFDXi62KEP+egU4CM4vGu0EZafXuAA8DtL1l4Y05IdeMJ9cf0EyKmlfDXBV4UUSHm39EUFfqyZ+iafSJqgxOllQ9FwzWPAua+8KKJyqeE1hK2aAMbWR7kGbdingU6UW/lVx7dfmggeI5cmznr+zK+aBJ2GwiHUkmhKUaeMepF6vIxQKJ1rl2awnDiOOHpzbfcIeqHP4mqnNInGtQ=
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|51005399006|24021099003|38102599003|55001999006|31061999003|19110799012|8062599012|8060799015|12121999013|6092099016|15080799012|40105399003|26115399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?WjlOYkMyMmFMMTVpUU15QWlrWlJNaWtNZUpvUXo5clJLdnkwYUxnKzI0K00r?=
 =?utf-8?B?TGdOQ1ZYTG4wNmtxdnc4MnZNTUZRVFpUOWZucGNOeE45dXNncmI5OVZDdzJm?=
 =?utf-8?B?OElNNUZzRzBJai92TlZ4SG9DR2JDa2NoVFZBRjZIT3o1UEsrU0pxUUFURDNB?=
 =?utf-8?B?MEVwREhQbW55Mm9rSFp5dU5jdjNSWXF2RmRRcUF3SEdSTUZEVEwweG9yb3hP?=
 =?utf-8?B?R0hvTkFBNjRLS1ZpM05WZnRDeHRRMWZIQjdCNEdDSW94R0psczNTelp1d1Q3?=
 =?utf-8?B?WElEQzAvaHFBZ3FydnBCL0J5a1dYSGlNcGQ1bU9MTytnN212RStGaitkR1or?=
 =?utf-8?B?d1didG9PMGxLako0Y3lhMGUrV0NDNndka1MvemxxTE9zb1RlamwvVmFEZVJC?=
 =?utf-8?B?c2VwVHI3UFo4STBpQkt3Mnkybk5Qc3ZxNmJjcFF0VE1ORHg5VkhCZmdZZHdx?=
 =?utf-8?B?SDdvSCtiWEIvVHprYzRVZGVZVGZpUnNxL3ovaXY1SGkzc2hpbVR5QjJWaFh1?=
 =?utf-8?B?NXNWL1ZoNjhvRmEveEVlSnFiMURsQXd2RXQzODE2TC81SGFvK0R1V1NoU2F2?=
 =?utf-8?B?cVRWQWJIbzN6czdqaXlLaUpWaXI3cThKQUZNeUc4SzdnclVXWGhEYWNScnNp?=
 =?utf-8?B?eW5Ba2RXTlc2OUJsNG5nTXc1WW9PU2RGYUZyaWNOdWxXYXRvSlVraDdjOUpT?=
 =?utf-8?B?c0xNeitXOFVpVnRLWEs2YitnVTRjTmREb0FQMnZ3clVyNFFaa2drc2k4dUdZ?=
 =?utf-8?B?RWsvaVlwVDZlUUpNZm5NTHc0dVRXSzE4ekxuSi9EekYyalZwRS9POFY0dTdV?=
 =?utf-8?B?YklwazZNbnNkMjk1aFJNTXI1c1lJYWtnTmdTTzdSSlFmRG5pNVM3Z0xQNU1J?=
 =?utf-8?B?QW5rVDNCSm1paDFKZ21kYmRRVjlSNlFkaUVNQ0xwYmxiSU8xU1lkcjFubkxL?=
 =?utf-8?B?cUhsUFpUQXZnSlRZZkgrbEwwZ3FSRTY2UlhPcjc1TXlHMGpCb1hVR1lySzhi?=
 =?utf-8?B?RkNHaS9hazIrQ3NtWWZZNDd4U09ENmN1TE1kdy9ZMWxBVXg5Z3hVeEx0LzND?=
 =?utf-8?B?dHJBM1QwU1E1NVVXeWNmeHZ4aUc3QzRTdHZaZjFWU3JTVFk2M0JJclFTSzRE?=
 =?utf-8?B?MVMwdFFsR3ZDU214M1dZQ3ZpbVZES2pRb3NCb09xdHBBZlo2U2taVVhzbXRz?=
 =?utf-8?B?MXlvQlJjdHd4Ukw0VnB0RzVFc2hHQTB3R1JsbFNnb2RSUC9ienV3cHFWT3BO?=
 =?utf-8?B?bUV3dklQSDBacklkOUJIMDhCd3B2VTVmT1lEYWxoajVudEtoRkJPc0EzUk5X?=
 =?utf-8?B?MHI3YjhwRTlXZ3hlN3V2ZmV4NlozcW0zVHZ1cTYvTisxM1JHbWlXUkdvOXRx?=
 =?utf-8?B?aGNaUjFJQXgwdjVKVzJmUjZLem9ibTZFUUhob205RjlScFNjSHlLVkJsWHc1?=
 =?utf-8?B?MEV3V0ZJRWs5WE10MFl6Qy9CanRBeGJrRDJpbzdBPT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?K0JwQ3hWdDBJVVFDTVZJNEVoV0ttSTdDM1JzYkdTK0RkVlRkUFJ4MEd3S1NM?=
 =?utf-8?B?VTBwd3pYUlVGQ3FmYWhGOVkyajEzWXV0Q01sL2VaVFpUdnpIYUFVTlVIREVh?=
 =?utf-8?B?WHJFQzI1M05aalptOXRFYWRqSGtQNE56L01iRHpUR0RuNWNJbWNFT1g2WTc5?=
 =?utf-8?B?MWJzUHVSMzJoZ2VFS3NSc2YyZzZiZXRSM2tMdXhIN1JHUFI1OVJUZnZJREhn?=
 =?utf-8?B?L0pDNnNTZHF4c0xaNVlHYkVPY2tUWTVjazRWdjNzUjUwZHVCMXBDbExSbURN?=
 =?utf-8?B?Q0Fzdm1VK28vVGUvbWxsRmZtMDZNMFBpQU9pK3hTck9iUzVIMy93UFRod1dz?=
 =?utf-8?B?U2kyUHZiQmw2Mzg1YUxZTzJWWWRKZmc0eVpXWlhQZmIrOUI0MUNJcmhxdHFl?=
 =?utf-8?B?UDJhekw2MkxLaC9OaUhaTURHSmdQOGd3Mnl3dzNBemNIMVIyTDhwZEJZQ1lV?=
 =?utf-8?B?cFUyb090TnFPdDJVVGg0RW1JUlZ6dGxhM1hoNzJWNlU5NkFJVDVOdjJKanpP?=
 =?utf-8?B?b1MySWZ2ZENPV3ZzbGRtTk5VY2hpWXRYQ2tZOGZrQ3BiQ2ZMU2xZbml1cEpT?=
 =?utf-8?B?cGVLMGdwYUF2dnJpeU1yTGdwemVHbGdPVkt2QiszdEdXZ2FhclRHQXRiZzFK?=
 =?utf-8?B?VnVsZWdycHcxUExxWkE5UTF5UTgrNlZKMjE1cXJvRlluYUtLbmZjSHZlU3Z1?=
 =?utf-8?B?OSt5K1pNVjFjQW9hZTF1ekM4ZkdmSHNWMHpZUFBZUXpSOHVrM01lclAwcjlh?=
 =?utf-8?B?T25SQURqT01Uc05uM01lOUpkbG85TGJSSW5TVGQ5M0FqQ2lyYSs4SFJEb1JF?=
 =?utf-8?B?bWdydVRXOXE2UnRwaHppeHBxN2F0T21UMWsvYytXZ3hseC9RcHE0ZlZKdnl6?=
 =?utf-8?B?QjdaOHBzeXJydmRibDBvVjFxU2VWS1IxR2hIa3EwTEpCdHRrZkVGNXJHT3hH?=
 =?utf-8?B?VE9vMGx1RzlsOXY5QkhDK3kwVm5XOHNQMjNIdkg2MDdlVXc2MUw4d2l6MWFU?=
 =?utf-8?B?dUFiTk1aZTc3NUZxc2sxSCtnVDhSYnBTSzJYRmtqTGdnNzkwanRXQ2RHTVlN?=
 =?utf-8?B?VjVEU2JrVGVMRWI3aXpHaFlqd0NrcDlVd2ZVUG1qTUFVUzJCK2M2cjhIejU0?=
 =?utf-8?B?UGxVNFJkME1henIyWjRBaEdYZGF4TTlicHppcnRlUlA4eXd1Tzhld1E1NDhC?=
 =?utf-8?B?R1h2TFYrTW10V3YwcHNTWmEzMjI0NmszMTVYVzkva0VSNExRbmptdFlrWVhl?=
 =?utf-8?B?WG9BYjhEb3dqcnpLUHpxTzdoSE1BdGQ0RnNaOVVNQyt6RDEwdmE2YUU3K2tJ?=
 =?utf-8?B?dmZZV2t5bG9GYVA0VDZydHhKTFcxdWZ1NGZZMlViUVRSZDRNbWh0djVMaHZV?=
 =?utf-8?B?eFBjdWZsb2FLdUFWRTNrb2llcVF0dklPVVpkTzJEaHlpWlJXZzZJOXlzMncr?=
 =?utf-8?B?TDZXS3hiMjBBdUgyUnB0dmxySzJoMXZTdWo1bVhMOEo5Q0lYZkh6R1F0VExz?=
 =?utf-8?B?M2pnclVKQ0w5aTBxZWsvOE1EVHdJaks5QytWS25MUDd0UkExTS83Q1FTcUpj?=
 =?utf-8?B?Ni9JOXFWUmZOY2J5bGJiMGFwaEhONkZwYlpYOTkzSUM4VGQ2d29JZllNWVV3?=
 =?utf-8?B?MFpzZWVJZklqaXpLTytkYkJObWFmUXl4NDhIdEZnKy85TlFLOEVOajdUQzEw?=
 =?utf-8?B?YlhCVmhYL1QvbEVhd3pBSFA4d01yTWNaSXdwZFJ0K2ROUEJRaER6ZmR6SGd3?=
 =?utf-8?B?bkhqeUZxNE8xcnBwQmJLaXl1Z045Y0FOQ2NESGgrejQ2Szd5a0JYWGVIU1dp?=
 =?utf-8?B?Z3I5L29jdzNQcStCaVNWa1NXTGRvRThSaTBCSVppRGMxamJ6cGIwT3JrSUhy?=
 =?utf-8?Q?mfAzaZgTpYPQl?=
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="=-X7MFNXUBMMOAvofB8Hu+"
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-9f624.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: WA4PR02MB771723.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09f7d4f8-c2b6-41d4-2fb0-08df514ada35
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 14:36:44.0047
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR02MB6355

--=-X7MFNXUBMMOAvofB8Hu+
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Hi Yannick,
>=20
> Thanks!  I've applied the 3 patches, with some amendments.
>=20
>=20
> Have a lovely day!
> Alex

Hello Alejandro,

I was wondering why I hadn't received a reply from you in a while and just =
so
happened to check the mailing list in the browser: it turns out I haven't
received *any* of the emails you sent (not even in spam), including the one
quoted above (which I had to download as mbox to reply to). I have not the
slightest idea of how Microsoft is managing such an impressive feat as a
trillion dollar company, particularly now that "software is solved", but cl=
early
I need to change email providers.

Thanks for the fixes, and sorry about the accidental silence.

Cheers,

Yannick

--=-X7MFNXUBMMOAvofB8Hu+
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP SIGNATURE-----=0A=
=0A=
iI8EABYKADcWIQTMDen6V4y3MnO9KRQmKMGw+eNaUQUCaxF+bBkceWFubmljay5s=0A=
ZXBlbm5lY0BsaXZlLmZyAAoJECYowbD541pR0TkA/1QVLlUPJR3MoPKmXXzex6e2=0A=
bfukIrUyJULB1fhJ1VoIAQD5uIfLC2d39kySDg8XreQ7mUrs86dUuEFCgRQ5At7M=0A=
AA=3D=3D=0A=
=3DnvSr=0A=
-----END PGP SIGNATURE-----=0A=

--=-X7MFNXUBMMOAvofB8Hu+--
