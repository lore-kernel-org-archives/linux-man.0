Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955984;
	b=zOHCpNnFnXo/R3lSICu3UmTbYMhQDosqrRGS2VRGDHLCj+dnUcHWmyxqVVg4hL7EG8Ch
	 RYBjOi6Kxz9jMhhCR5ZBtb23RdLgKEcVasd81Sv+1ycauYHVpLI3hAz75eseXuJMb7Brv
	 NS5MvgdrAKHwAIRXlCwuKKsw7J50vk29PyO4EvGlx6T09LPDMOAa6dkGd/p93DnVeU4dv
	 a4j5UTcxcAfNjxDxz4Dpzx9OijqLT45k+1siyqU3/SX9uBJ7mnEY+07BKaItDnmo135eF
	 Peiq/V1Mq2e9qadyAmPkFNbWm/ygHe0zvG/K2zEVeYTWaGbvRxWk5P6h0s3yJwO56Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955984;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5ADYEAHR/t/osEG+g2ue6xdXKF0ixMpnfCdkVkKHYNo=;
	b=Li8JeC0AD91SDbMpsVqyCbhSRrwnxrRDtwmvcDc+GgFFX9Hdj/YviuwC6rM8nGs9OZCc
	 kL+/jUb0jMrNoqjHPq7Lh2AA7Ilh3vqjiKJR8OVdQliZWi5DfA0ZnMKuG5GCXVKVk7NGB
	 QD923uqzBwHT9UBww5mbBQHJKDGxeyE1R/niWB67QxtLJficxO2Xkc1mOCCt4X/tfH7yf
	 TsUmFvS0fTqxTXCI+7vDyWogI6qeZK6ngAssc9Gvg7+E8xZuUP5kU+Ro8Di0KwXGinAH6
	 TpAQf1k0JbcYWFr3Qe5yy1/0Z/ucZTnYejtPqHfc4tbIEJL7hZwCRRQv/+d4TEglFwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPGOY5zs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB6D606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 12:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPGOY5zs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 481B31F00896;
	Sun, 29 Nov 2026 12:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955984;
	bh=5ADYEAHR/t/osEG+g2ue6xdXKF0ixMpnfCdkVkKHYNo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OPGOY5zs8I9zuc4AOyw3SYmSmDifSBXaJT5bn+VBwdvyAk3EQklWsQu94F3Zl9XTg
	 kwzv6oAOWavAEvbr198Gi38+rP8KLstnn2HLZ9bxip9wynSfq7XYOz0LeCcj8YZkWd
	 T9jaNSaDbXr8RSaUETzj1NWdqbm5m13DOF3H8+J7svhfG+fE7uzjDNq5auu2Frg9Vj
	 qqOo6pjG2DwW8S2l1R2FG18XeUzoQAcea2oNrCi2bJfuhzJco5U2HQ745g/anDfDpx
	 tfqzER7YpZZ5/tjODgSpNa6bnievp7eGaie+dCJur1kOmaGCgmSPNiCFOYS1c+iA17
	 hTm+EIMB0145Q==
Date: Sun, 29 Nov 2026 13:39:41 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page strlcpy.3
Message-ID: <awwc2jveMr_4PNBF@devuan>
References: <awrieBZoWGkUZ9An@meinfjell.helgefjelltest.de>
 <awwNERqzETlYK-Mo@devuan>
 <awwabLkgAZJopq--@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="g5i7x6jgwyrkha63"
Content-Disposition: inline
In-Reply-To: <awwabLkgAZJopq--@meinfjell.helgefjelltest.de>


--g5i7x6jgwyrkha63
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page strlcpy.3
Message-ID: <awwc2jveMr_4PNBF@devuan>
References: <awrieBZoWGkUZ9An@meinfjell.helgefjelltest.de>
 <awwNERqzETlYK-Mo@devuan>
 <awwabLkgAZJopq--@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awwabLkgAZJopq--@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-29 12:28:28+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Hello Alex,
> Am Sun, Nov 29, 2026 at 12:33:57PM +0100 schrieb Alejandro Colomar:
> > > Date: 2026-11-28 14:17:28+0000
> > > From: Helge Kreutzmann <debian@helgefjell.de>
> > >
> > > Without further ado, the following was found:
> > >=20
> > > Issue:    Is section 9 correct here?
> >=20
> > It is correct.  Chapter 9 was added in man-pages-6.19.
> >=20
> > > (I cannot locate this man page in Debian atm)
> >=20
> > Perhaps there's a bug in the packaging of manpages-dev.
>=20
> Ok, I report the problem there.
>=20
> Btw., man9 used to be kernel internals (at least until a few years
> ago), is this section repurposed now?

It is still kernel internals.  strscpy(9) is a kernel function.
I documented it in the manual pages because it's especially interesting.


Cheers,
Alex

>=20
> Greetings
>=20
>           Helge
>=20
> --=20
>       Dr. Helge Kreutzmann                     debian@helgefjell.de
>            Dipl.-Phys.                   http://www.helgefjell.de/debian.=
php
>         64bit GNU powered                     gpg signed mail preferred



--=20
<https://www.alejandro-colomar.es>

--g5i7x6jgwyrkha63
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMHQwACgkQ64mZXMKQ
wqkoXg//SbGKI+N46zlM1pMy2ldQ8X1SbUSqmp6y3CB8aLXhJM+M5T1iQbuROwDV
4+HuSbO7MFkPisvBhev4ZQYQ9EP/5gJDMCGkI7Xlq+WNNSMhiauqzikigV+yLRly
fN7nBt0mpe+hsjjzXvVbNVNF0/sISeZGRTrCWeoJHDqI9J6ZzOxmP0sKMy3ZIynd
hn/hVtr9+pzaqCbGzguYQJrK/JKzJgAXxGi3a4WFpf+Uf3EcTDX97ZtMyH3Rrtsj
ca7YVWSdlTW3KMIw61sI1gKeBFHHWlE32uM3sWEXcaA/pjViFPhcVjqEQL8Ot5Yg
DnYU94OMjuESqudbMimiGFq90nFhST1YrI9qCdmBfuOVsLiIMupyFl8YSZz6/3lS
QzZWlti2/fyejZYjJlF16f5OA/E8KRej7m5vtvrm84HqBr3N1AlTlQUQz4EId5O8
iQ6C/7GGIFBgTJptqs37/htRSlc2iKOyhkXzhGezubvVuFLOsMut6ltTlO3UupCh
zBEiiPLUGUFDsygc1SkaEQP1uvHFut0ClRKc0U0p+pgmRpI0EaTjU7kpsQSvvRlj
rfG1iDecvLZHbpSbUEWwoY9rgUZDJof/D2xrUgzkgwssrWfZJeT6oqhaiZ+X5V7B
iB+jvrKMb5XwqrTLVYnsAFurlWtczkMju6LvUhM0G75cfEWIai0=
=k2K/
-----END PGP SIGNATURE-----

--g5i7x6jgwyrkha63--
