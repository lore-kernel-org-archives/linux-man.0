Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730944;
	b=1w1Lm2mw3kntC4HOZtv7POg2YaisEEm6yAUiwx34MTW/792nfa3GgmvmO57QJmq8U3uE
	 znwKEftKOkP+3GNv6lKM2KD/c1jRvaz5IcqpA4wiwjIBJq/7qI+drWzx1KUoNBH09U7rW
	 GfpLNubA4hRfMuCKr/hCkXnEnH7iuiyr1CvefcC9NcxXZD2iWtb/ggXuRAAXxaX/a0Eel
	 rLs25XXa2AhLd7ZtOEAkw03Sf8U8ll1t5dvHmt7lN4N31V9S0yBfeVMjT4UhDIQlPJRLs
	 oaCUSo+NEavts9Q6sO2CPZUbFQVMXz1ZRUi0TGDc55ykWqJiLgIbz5hl1EJS4IBe+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Autocrypt:Subject:
	 Content-Type;
	bh=PUDLYl2qT8QJJBTsZc4ml4ms0SemzOIKzEr/vkiAYuM=;
	b=NtnXGAlozd96ndRCkEarQkj84WOU8q0HTzPERe3IgOmQqgaxrHP6SHb199Uxsswq+TyZ
	 dhiSLFQ9l0G5lYWtV/t9oEsvH8wobtlrI3FuZ7cqZAHSCh45d3dLia/8F8GjGPobIpYty
	 BQsiDB+5+cl26Bgr8eKhjhpIy8OA8lgXRBtdWSYZaYXsgMx0NdI0YRDh3WCidhIPnyVgj
	 sZZ7ekR2naM+yA0QSxubW5sgwCeOlIAP2qNscJ1toanHsfg9zXZ9c6VYusCkgFYh6r7Ji
	 lxVPV/PdKNrIAD2rw+fwHMs3WBfa8lmHEEGmLwC11RDHMHwj5N3xPJM/675Gtrz6osg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZPxDTk7;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED15D606A31F
	for <linux-man@vger.kernel.org>; Thu, 31 Dec 2026 15:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED15D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZPxDTk7
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so66096777b3.0
        for <linux-man@vger.kernel.org>; Thu, 31 Dec 2026 07:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730943; x=1799335743; darn=vger.kernel.org;
        h=content-type:subject:autocrypt:from:cc:to:content-language
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PUDLYl2qT8QJJBTsZc4ml4ms0SemzOIKzEr/vkiAYuM=;
        b=RZPxDTk78miKPrYE4L/nVytPdy3rpjddmJnuDoCdtlC7Jc7zIl4TQ7QLAvcDiRvSrL
         bEKfjfcnZW+j03QR7GIxh/S1z60zRI2Pva2NuNSMSjel7wrli/Wg+v+x28XJyFhyIjbL
         R3v6OykslMRsnBgc4KILlXiA7dPxIevb6Kl3y5jp/iaCUXNyXY+/5QZ7WNdZQVFnWyfM
         5mwQzkPKGteZcUOGWzWzIlQVeJldUdeYBm2iXkd5FvYSH2lxQq4wHzjMkSp0ygdh0a/k
         tI60OJKNrUYb1wJJR8/0lUq8rE1oV0BEzCAFfjiiaBGZ0PkBJcp04bzisG2jzbx6pDKv
         GW5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730943; x=1799335743;
        h=content-type:subject:autocrypt:from:cc:to:content-language
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PUDLYl2qT8QJJBTsZc4ml4ms0SemzOIKzEr/vkiAYuM=;
        b=W0/4k92WlroGbKNjHT8UsEJDrCdnYlGfAj4Qv0aMcAqERT48II/dCu5bCgFROSmD4G
         ywuQ1Ju1NYlnLjDPuvIa3si0b0OqgAhF3O30AUuJ4/dOGUGxt5YHCs8GcTlJdhmQ9TGE
         XmLSDfsG7StrFVYjAd1DyB1dzjfWsfyfXw02YD9mAdLTNHhbgIybeIiSG8aMZ4C71Su7
         +UZFPC/VUjgz44GjvcaGKSpBLuUwusNgHjI7uQpRBTp/OJnf4I9sLRjHqc5EA6Ac4Gcl
         FgWhn1a/yohyfpYt8kP2++eysEN4sQy+d47/k+Xy20Ay+0WUtPSFjV7iHKUwtpC0K6Cs
         ZozA==
X-Gm-Message-State: AB4q+uGs9+699WJRiClNUTI2n1n80hGyMCAC9s8FC5TChv9E3XJ0LjZg
	fuYN5aCLM28kDqChb67L4dZ3TyBJHtLdOHgKHdqsIl5sHXDz5L889orEjPYWEejJ
X-Gm-Gg: AZFdTZcMeLv3jN+i1xZZeMBb738BuFc34fYfHAaMFfsstZi+/+HTWqlNODgPGohThmm
	8GTq813OB0hgB5N+ENn8egQF0pgVyqEkChG/GQPhMmz/PjzYW01J984EBcRpOlcOaKhsVkFsgdp
	JIAi771d5u421fkiH7m3TuLePCN6N3oqMs7V6UmVoUQoQ9SqMp0rYodd8stoxRaLRJJ8lljzHi9
	WG1e79jfPTvZdQNekxIjX+Tk7j/MMk9r0Kanm/7+G6BaF4Es0rCYpqx75W+sB9Ibmn5gU8aGi+e
	T13YY6ci9jtm+EwJt+n1qAB4g7w8zJZnPVZwsgSPOUw97F48xbUgPQxrpKr7pD/tV+yzsV7d9h7
	jv+6ybX0EaI9EDXn4er30TwdYnGtQE1dfMkd1LXe50qksiMsG98HKO+d1LMRkkXt+sDx5SlIkK1
	kYR6aBANQMSBxYrNnhws5hZGgJHLbGCGJbMjcZkfwiPyZV67ufQuveFYwl+mbfC73JNAk2MBWTT
	ziV3+LHd3uDyj8b6fOivoJCi5ctrSLYB/A4kaxOVvEPYhXptBIdcm3i9Up+wWiVRfTGFDOW+knR
	2R5LLc+C6aUzzTABI7y3CseznNNW2cLgkNfVEWlH2xjbMiYXQJYwxjXMY0aoKttFxwShPYO+OQs
	Fcq/z3j0aI6JZFjYRkYAKVjCGGQ==
X-Received: by 2002:a05:690e:169a:b0:681:f9b0:30c0 with SMTP id 956f58d0204a3-6820ebe05d3mr6321354d50.134.1798730942804;
        Thu, 31 Dec 2026 07:29:02 -0800 (PST)
Received: from ?IPV6:2803:a200:4cae:11d7:713f:5ba6:f63e:f8f8? ([2803:a200:4cae:11d7:713f:5ba6:f63e:f8f8])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d91aeaa6sm16518540d50.0.2026.12.31.07.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 07:29:02 -0800 (PST)
Message-ID: <f87e2f3b-fc04-4af0-96db-d7b8b4413756@gmail.com>
Date: Thu, 31 Dec 2026 12:29:00 -0300
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: alx+linux-man@kernel.org
Cc: linux-man@vger.kernel.org
From: Bruce van Rijn <brucadavrijn@gmail.com>
Autocrypt: addr=brucadavrijn@gmail.com; keydata=
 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
 6iGO3szI7Ec0N8Nx3gF3FRN2Kxv1AL18
Subject: Man Pages
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------6RYSI9cterBJC0g1O0CgAN0L"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------6RYSI9cterBJC0g1O0CgAN0L
Content-Type: multipart/mixed; boundary="------------Xpe76j4nS53OSHJ0Wh02kWps";
 protected-headers="v1"; hp="clear"
Message-ID: <f87e2f3b-fc04-4af0-96db-d7b8b4413756@gmail.com>
Date: Thu, 31 Dec 2026 12:29:00 -0300
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: alx+linux-man@kernel.org
Cc: linux-man@vger.kernel.org
From: Bruce van Rijn <brucadavrijn@gmail.com>
Autocrypt: addr=brucadavrijn@gmail.com; keydata=
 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
 6iGO3szI7Ec0N8Nx3gF3FRN2Kxv1AL18
Subject: Man Pages

--------------Xpe76j4nS53OSHJ0Wh02kWps
Content-Type: multipart/mixed; boundary="------------rL8f0BpMNyI6f6eoDyX0iR20"

--------------rL8f0BpMNyI6f6eoDyX0iR20
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGkgQWxlamFuZHJvLA0KDQpJJ3ZlIHJlY2VudGx5IHJlYWQgYWJvdXQgdGhlIG5ld3MgYWJv
dXQgeW91IHN0b3BwaW5nIHRvIHdvcmsgdGVtcG9yYXJpbHkgDQphbmQgaW5kZWZpbml0ZWx5
IG9uIHRoZSBMaW51eCBtYW4gcGFnZXMgYW5kIHRoZSBzaGFkb3cgcHJvamVjdCBkdWUgdG8g
DQp0aGUgbGFjayBvZiBzcG9uc29yc2hpcC4NCg0KSSB1bmRlcnN0YW5kIGl0IHdhcyBhIHZl
cnkgaGFyZCBkZWNpc2lvbiB0byBtYWtlLiBCdXQgbm90IG1haW50YWluaW5nIA0KdGhlIHBy
b2plY3RzIG1pZ2h0IGhhdmUgc2VyaW91cyBjb25zZXF1ZW5jZXMuIEkgYmVsaWV2ZSBrZWVw
aW5nIHRoZSBtYW4gDQpwYWdlcyB1cGRhdGVkIGlzIGVzc2VudGlhbCwgc28gdXNlcnMgaGF2
ZSBwcm9wZXIgYW5kIHVwZGF0ZWQgZ3VpZGFuY2Ugb24gDQpob3cgdG8gdXNlIExpbnV4IGFu
ZCBMaW51eCB0b29scy4gU2FtZSBnb2VzIGZvciB0aGUgc2hhZG93IHByb2plY3QsIA0KbWFp
bnRhaW5pbmcgaXMgdmVyeSBpbXBvcnRhbnQgd2hlbiB3ZSB0YWtlIHNlY3VyaXR5IGFuZCB1
c2VyIG1hbmFnZW1lbnQgDQppbnRvIGNvbnNpZGVyYXRpb24uDQoNCkknbSBub3QgYSBzcG9u
c29yLCBmb3IgSSdtIGZpbmFuY2lhbGx5IGluY2FwYWJsZSBvZiBzdXBwb3J0aW5nIHRoZSAN
CnByb2plY3RzLiBCdXQgSSdtIGEgc29mdHdhcmUgZGV2ZWxvcGVyIGFuZCBhIExpbnV4IGVu
dGh1c2lhc3QgYW5kIEkgDQpjYW5ub3QganVzdCBzdGFuZCB3YXRjaCB0aGVzZSBwcm9qZWN0
cyBnbyBkb3duLiBTbywgd2l0aCB5b3VyIA0KcGVybWlzc2lvbiwgSSB3b3VsZCBsaWtlIHRv
IHN0YXJ0IGNvbnRyaWJ1dGluZyB0byB0aGUgcHJvamVjdHMgaW4gbXkgDQpmcmVlIHRpbWUu
DQoNCkkgbG9vayBmb3J3YXJkIHRvIHlvdXIgcmVwbHkgYW5kIEkgaG9wZSBJIGNhbiBoZWxw
IGtlZXAgdGhlc2UgcHJvamVjdHMgDQphbGl2ZS4NCg0KSGFwcHkgbmV3IHllYXIgYW5kIGJs
ZXNzaW5ncyBmb3IgMjAyNyENCg0KQnJ1Y2UgdmFuIFJpam4NCg0K
--------------rL8f0BpMNyI6f6eoDyX0iR20
Content-Type: application/pgp-keys; name="OpenPGP_0x93B3CE3698635EED.asc"
Content-Disposition: attachment; filename="OpenPGP_0x93B3CE3698635EED.asc"
Content-Description: OpenPGP public key
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP PUBLIC KEY BLOCK-----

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
6iGO3szI7Ec0N8Nx3gF3FRN2Kxv1AL18
=3DBRAr
-----END PGP PUBLIC KEY BLOCK-----

--------------rL8f0BpMNyI6f6eoDyX0iR20--

--------------Xpe76j4nS53OSHJ0Wh02kWps--

--------------6RYSI9cterBJC0g1O0CgAN0L
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsD5BAABCAAjFiEEViCe7JWzVgyQU9iyk7PONphjXu0FAms2dL0FAwAAAAAACgkQk7PONphjXu3p
OQwA3HO0RDyWAkzF+3zWqo1JYhqZ1yPAa3IakEAQGxUmGHy9KKsLsk6IkX6BjkI8L902sCw8dGfZ
rIncNAaI33ElAzFpeDrsweQU5o/2zpsQfNtKg437ajhND+69ZMJv2QNqJoYgr6pZnUd+8iP0bKYJ
xW9vDTKexBxKcFLsOFWyH6hEGZKsGJK44+Mxnv6bCNEbrSZ1zjAJVV1Y44yhvwxOB+g+MvXfqH+8
/mX3dpUMsaGIDhaq4viDYJIMSlBXWCnKaLusYEwejQYojbhvav3OAk58NQjLV5o/37x9EPIGdZec
FtQVVZLvz07r/9qAYO8W1WQ+ZJM98A0AvNWWNc5GuL3piUIjOcomJHZF06AwGnFelA6y8FdZZN9O
yvW4dtgc5mIMnk8LmMv5hvJKtqBSyNCW9Wa+E4j9eYlA4gUcHLH5U8Eq1ZyRv9nabpw2DsxARV9q
7GQdSbC0rWJ+M8nV6LzzFvMFsvLG3MyHTJrI+409EdHf/OMTX59UMjN/Buix
=+b0s
-----END PGP SIGNATURE-----

--------------6RYSI9cterBJC0g1O0CgAN0L--
