Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975345;
	b=G9f3LzSAy4kHw4Zw5nvXlscF2nMtmAnkLQkWcWxJIiOsvv/1mtfVdUZQ9XLGiWkZPEZC
	 wPYxtrfAyznxUxbKFqkcLKCtwjT8st86XEAYEzoG0KQg9hTpg4enUu07AQWWRNIJrlL7U
	 YgOCbjRbPbnYUnYnX9flKqMy4vMHn//RwNAwNTFCjnFeYxYRmLvt+v9gzLSr5s9mpew1m
	 UFNP7fdfKckOXXG407ajBjXzr4h9UJbK04+pop1pP1/V6opxuZ5E+Sm0uD9mOdZwO+UJE
	 mD3G5bAE8CK7clQiqDGA4ylALieqe6xZsQZxjiGsyLf4mIc3P00IE5/fXemvb1/Gz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4/gxSLTsP5UoMtwVhjBgHt/MwTihG4/qzR1jvUiAlb0=;
	b=rFB869cHzaTSsbddFR0NQ6AkD1cWC5uwVetaZ4CPdODqgOJ5pNvx5VLX8+bAFd9Krdbe
	 tYOwejzJxTTDJRzGFRphzP4ts2e61tXUSljtd8JaD1wbMBYlcV4UH4uajvcyzgXd9/Gc5
	 ZOOogHGJcGx2wmf9p/F3ctqz+kkIMs2glioFkMTdUwqXiA9rmHQBmDzc+jtilBTK1R1Lb
	 mcuD7/LhqzVvMgSLhXScnGWZ+U8KGoDdgpLEcjvfDhR5ohbYRwePtFHbs25wR6xqy3JZa
	 IjkquenFVVzeqhvq/DXgLY76MsBozEprkA3P5p3kZYNUyxLpBN/MyiRzd5/Q+DiXd1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MUPnQoUx;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B22606A31A
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 21:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MUPnQoUx
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8f37c79b2so13207927b3.1
        for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 13:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797975344; x=1798580144; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4/gxSLTsP5UoMtwVhjBgHt/MwTihG4/qzR1jvUiAlb0=;
        b=MUPnQoUx3QcvlVdWQQDC+r7uGo4JlW10IleBd6SrKIqxCd2ISvsomIrzmLBdyECgaq
         TKgVJW0jgS2xqsXP5X7O6tqf0lZqiyBrUx7XvSud1iVkHKiJbXahq26M84ifTkUWvPUL
         IPBaZ+S12S7T6WwdRrF1562y8AexF7gLz50kKLSBF3fPzi+DmifJQP8QtCBF6NVqnCCt
         75bw2H/M41o5oFtHtmCDyA76VKfjPt/LKBponRZRcQ5izPMe02lMkdWKSCHo73IcDqWM
         TIvZmoxKk2IpkmRfGFd0SxjitSVAQCcz8n3cCJo22e6n6UaQ7+1+MWz5c+QwsfUskvWC
         IVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975344; x=1798580144;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4/gxSLTsP5UoMtwVhjBgHt/MwTihG4/qzR1jvUiAlb0=;
        b=xOuRXWTVQRDnqOP7YmWv/pc2yv8Kg7FqEhXtdYavYST0nF7XCJIV/nED8G275DFJCg
         qB5fQJBaq+K4KHMOLe6l53wHI/0xdnjtfMFXBzkHp5PGnTWFO0EgoFCky2ymClqIeoDG
         rzJyb0dWIO45C3NfN7XGXN1jaz92Hf330C3kuBAtIBPLaycgLFXOOUkzxigbFmG8nCwo
         LnrorJtV72h/N9vPQQCcBOg1hqRUQ3Bh34c+k49XKnJuEZUK8oGiM02IqeA2vTAXUGsf
         /Z2eBZUmqPUzrJXrE3JaH53wk13oPF7Kcx3jYt9vAbbe+2FtVS89QHjn3RhyiX5LI8Yk
         au/Q==
X-Forwarded-Encrypted: i=1; AL+hErFObEQ/RkvTzBevS1zdxNHG/koHHVHEMj5c5OsHIoaIN7xNQ2xjOqkp09S5XHhDKhcQg7WlV5BYDpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlujde4sAMCGwEBJ2cVbK+vBlCBA3im/kNA2NxORzABO+ipGEr
	dSYPp8ArjMEC2EBd/UFcb+2nQlSj4TI52pTxPWGKTSLLs95c/LLA8DPT
X-Gm-Gg: AZFdTZdxXjvusvseElQI8UCUQMGbgPecgxjDDMUjnfQZHTBLqZOqONBN8shdlBiM9j/
	hGxx/v6twRUULI12qvBgz/ScN6rJOptaCiFrotUD8HPVvCWzi8Cqc5078Oi/JvlAwpMifzWBKaj
	zBYyPFsnsCRlIh04kF97B2NKiC6dsRW3YeEBVMpFYEzIvYIAEcT+aHreodVOVZZBkmDJGWkh9cr
	xjfGATiLsoX+rO1M5VaNrr+LRs7i6wYfn1WFIOn/0uX1u7RRhPtvgw+z9DiWywJ1yWsslYYbOFx
	fXhBhhi0p5LFMZL5r/QS0HMGJfXJq0YVaDKmz6Qqorx1kmqhjJOOsOhbBvjaVqj/YZcPk+gHKQl
	BqMupKRNvIupSRGEgntHLr0cbh4LQrTuzK2k/HqvrnnPxdvrUKLOnCp5GtQ7AToMDCbWoEckuHZ
	Rkfov/dVPEWQrs1o+GFuimubeHTVp+X6pNMikrORvekKPLJqpkFY/f7k4FROHO92GyHDWQdtU1k
	Tv7ryMCQ52p3HbgNPCQK3FRKMfF/vrO9f34nDvwSFcyfyIPJ2VuUxTFjo+pHhQx7R6HTcmhv4/Z
	P0ESCTgVlY0ywLGjl0+ubmjs+MYz/EXqSHBLZ/WD
X-Received: by 2002:a05:690c:63ca:b0:8b4:c891:69b with SMTP id 00721157ae682-8b911a53cbfmr16428307b3.22.1797975343559;
        Tue, 22 Dec 2026 13:35:43 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d9418392sm4596361d50.3.2026.12.22.13.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:35:42 -0800 (PST)
Date: Tue, 22 Dec 2026 15:35:40 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org,
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org,
	groff@gnu.org
Subject: Re: code literals, parameters and command-line styling in man(7)
 (was: Issue in man page feature_test_macros.7)
Message-ID: <20261222213540.y2hkqyfpj5m6tiko@illithid>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
 <aybEKUoDhzo_2Pj5@devuan>
 <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>
 <aym_NHBwmskZw_A6@devuan>
 <20261222185823.7zbqzfk7flzaxrik@illithid>
 <ayrmQkxT2uSpQfgp@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="acpvbmbqvzz5on7y"
Content-Disposition: inline
In-Reply-To: <ayrmQkxT2uSpQfgp@devuan>


--acpvbmbqvzz5on7y
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: code literals, parameters and command-line styling in man(7)
 (was: Issue in man page feature_test_macros.7)
MIME-Version: 1.0

Hi Alex,

At 2026-12-22T22:13:11+0100, Alejandro Colomar wrote:
> > > Branden, do you have an opinion about this case?
> >=20
> > Yes, shown above.
>=20
> But I find this inconsistent with the difference between mention and
> use, where uses all go fully in italics, and mentions have their
> special formatting respected.
>=20
> So, if I talk inline about the --onto=3Dnewbase of git-rebase(1), I'd
> use '.BI --onto=3D newbase' as it's a mention, but if I say inline that
> you should pass --onto=3Dorigin/master to do something, then I'm using
> it, and thus I'd format it as '.I --onto=3Dorigin/master'.
>=20
> If we consider --onto=3Dorigin/master to go in bold because it's all
> literal, where do we draw the line between that and a full command
> being considered as code and thus go in italics?  Is the difference
> the command itself?  I find it more consistent to differentiate
> between mention and use.

You're not wrong, but, at least on terminals,  we face an insurmountable
pigeonhole problem--if we restrict ourselves to font style selection as
a semantic indicator.

groff_man(7):
   Font style macros
     The man macro package is limited in its font styling options,
     offering only bold (B), italic (I), and roman.  Italic text may
     instead render underscored on terminals.

Consider the following combinatorial chart.

	literal	parametric
use	1	2
mention 3	4

Now consider a fifth variety of language, "other", for ordinary prose
like the following.

Reads and writes may be intermixed on read/write streams in any order.

Thus you have 5 kinds of text you want to distinguish, and only 3 faces
with which to represent them.  (4 if you use a GNU troff extension, the
font `BI`, which lacks macro support.)

I don't think this problem is solvable on Unix terminal emulators in
general.  We must instead decide what compromise our style guides are to
recommend, and cope with multiple pigeons nesting in some holes.

Regards,
Branden

--acpvbmbqvzz5on7y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsq7SwACgkQ0Z6cfXEm
bc7mwg/8CoAmVeIWMX9lRUgu5fJIypCLqFLTw6HplD79dDvtHFTic1dVAoThtGNU
iEnyN9twDGWWZrII0pXHCsk35eVERKPEYvLvVUKuIC9NlmxWGRq7xDU8jdyjSKeB
kpALbrtkB4gzdpjbuUltUCmffiK+VILuCwvuZv95XEg1WEmkf38Fcj/Hp+UsoeHc
YxuYcOFTGGq7swIdq+gxkUvhcXNJWP0oeMyQPhxZ+y8vQrzlao8seEf0XB2Ttlhd
xIJLMgnWO2tXZhvp6DeLySdH3EPlLLXeU5B6VelY5ozQEpC3nz4dBCnib2y/2L12
uhnJVpm5CBL1y7A+u7C8TihUWQNuBAzlrF88klTkhEXT57q016nv+PKyjF4bM8t2
RMAlhxkhCE8i8/WXr4DPrVQY9vZKcsweRbC7O/1Smp7Do6CyMvnigTLLA0EjpNHe
vtsvkS8S1peURjwIvwappIikt02qK/moNxFgCrhdBC2Rs3nhZUSZYzieSb1XiuQV
GW07VAQa92knBUj1vmi7lfGc2WevRsoQf7/XLPClbXN1r43kf1RBqAlq1o5M/XTI
xo3Exumxr7SVboQEZPZsnhv/RpY2IDXiorSWzY/BIeKaDha2cpSXzFASHTc3VOZg
8CFrAuJz0vFQWB0l6bJaRAMGEWE0Xl5kR9qJBz2S+gnlLdBwosg=
=qFI9
-----END PGP SIGNATURE-----

--acpvbmbqvzz5on7y--
