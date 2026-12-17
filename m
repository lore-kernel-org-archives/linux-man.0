Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469897;
	b=y+LsLcL9tn2Qj+CaO1JXnROBF1TVvYiM+kZEEFB+/9E8i3S4z+Y9l+kI533MS2MoI1tY
	 gYzmFOY0mqqKaVd1dtKOksh8DWWnx3kl8ufqXL6IcUm1ewxF4SkF3XDIL2mR/7FLOpEW2
	 iP86zhjbDbSN3OnDp0htHaD3Sz4LNdVuCO7HFNZVHIIp631+lLJaf4uXn3kjH3pV0ENAx
	 QC/MtpEqIJiqV5WXEIBsKAAmdpp9FZcDBGGzOgzJanGhIPOKBUKaVsyGgkB2ogCVyzZ90
	 R/gev24au31FYYEYWulsxMC9ZijeFvCfv00KLsVANSeO2NW/cqZpmBvDIPGPgifXhxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VGXix0AnjJS7CZ8umbXlvYsGT+/STOweJ65t8Kh8M38=;
	b=n6C0v2cLja+2LwnmknYJRxqnjsGBXXorRL2a51aJt5EjD6Lbr2cauuOJ43raEdnrjonz
	 /i8y9PWQMb1TkeNGGQRSpxn9asy3f4aOfEh5sOaAg5eIIrBGwHgja2kylYr3P9/Owam+l
	 65o6ArqXL8VZHkJhX9ZT5MmBtflNkYYzyMNuhaMYsZ5erKCJrA5b0FxNPV3pmjAyEN4U5
	 c0VrmFv6xuaRgm/Ooij0JBhmwvzy9GXWLp6LZBQ9PYIW9SJcRaii+7y3vov9H5x0807hw
	 aoUQU9zN/KEJ74ambklAIHNQ7WCU3NUGXyQRaGQA68UY1pJufaa5haIUe/RGb/8WjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ct5/SJqq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB54606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 01:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ct5/SJqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1831F01564;
	Thu, 17 Dec 2026 01:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469897;
	bh=VGXix0AnjJS7CZ8umbXlvYsGT+/STOweJ65t8Kh8M38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ct5/SJqqW74SsykBOFGzbtX2MWsRzSSzHnMVC7fCSWo8TUMOSywETyM45VJfWmTjA
	 MGV91c3Y2btTdoouJPq+NzwRhGU45X1WGlUTdBTiHvj0sB/GnD2eBN0v8ZO1o2Mp81
	 LLzFRFnbFKCzsQ3dFiAX8F2erMKhFuMs+agfpPVNNaAbYFLkuYx4a1m9fHaWewN8v4
	 F43OwzRbWtXAzHZuzYn8VZcM6KImHCfhD0TlhnACUihwNdM3AFxH4legrFueozKkSy
	 NKubEqhVhAFXyOMB1enlAC/OPTqQomHKUxPkfdqNdCIt54r8bkExsKOqnz1Fjl62eT
	 v0Yh+Ep3gT6fQ==
Date: Thu, 17 Dec 2026 02:11:34 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page attributes.7
Message-ID: <ayM2tR1KMp8TYASX@devuan>
References: <awrieG0tyzC8zzS9@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="cw3y7yrb6kbl7ydx"
Content-Disposition: inline
In-Reply-To: <awrieG0tyzC8zzS9@meinfjell.helgefjelltest.de>


--cw3y7yrb6kbl7ydx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page attributes.7
Message-ID: <ayM2tR1KMp8TYASX@devuan>
References: <awrieG0tyzC8zzS9@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieG0tyzC8zzS9@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:28+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue 1:  The function =E2=86=92 Functions marked with
> Issue 2:  reads =E2=86=92 read

Already solved in 84e1cf996f02 (2024-11-17; "attributes.7: wfix").


Have a lovely night!
Alex

>=20
> "The function marked with I<hostid> as an MT-Safety issue reads from the "
> "system-wide data structures that hold the \"host ID\" of the machine.  T=
hese "
> "data structures cannot generally be modified atomically.  Since it is "
> "expected that the \"host ID\" will not normally change, the function tha=
t "
> "reads from it (B<gethostid>(3))  is regarded as safe, whereas the functi=
on "
> "that modifies it (B<sethostid>(3))  is marked with I<const:hostid>, "
> "indicating it may require special care if it is to be called.  In this "
> "specific case, the special care amounts to system-wide (not merely intra=
-"
> "process) coordination."
>=20

--=20
<https://www.alejandro-colomar.es>

--cw3y7yrb6kbl7ydx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjNsUACgkQ64mZXMKQ
wqmKjg//WcH3wnokNb/4hcoavALBWNYeJkfQRCn1j9fTwhbVrtc2r9akRyzT2QIz
2JcdqmLXYnJYH1fcEJ6lcfXZJLa11GHLtXjGTzkbtP5uYgOrXOm0ZEUwzVjqw8Y/
z2giDKtiXK7/v0Y4BxlQCvEB0DzEU48A8BgU43PjQiIjDNyqbIswy/fEjFzfbw9Q
ffOSYT367MpDFen40/9WuFSi4RSIiCH8+A5REhoBALQaYDfOQn2chaFxOH/J8wXI
CtfDtKDDf4Fvm5lccl+n+7DVvOGjz3SyI4lHmv0n7MLBRsxVuSF4fL+cpz2IPazU
O7Jam6ZUZBuIVSZQz3hZrpTvtpTq1ggxamd3cKuKtCK+4p81J51ymnOOKfdk0Kx3
y4+DoGQzbm3ddJkQubb7m+wJNQ+chxeE/NmmU4U4eFZlAeuS+tCZukm1ApeFfA43
Vqrt7eJrvU//MKAs0cd3nzlTHbGZC60YIZ2Hhqb+4a9YYzyKIlwinrS/IBNwGjSX
xZYVh02+r6r4+SmHI0/Hfc2iwL0jyL+Mnv0z+bGg328FIcl/r7d1gFEb/mtSVDFw
+EolUnKyNO0vQ2iiR1xpje8pVizh0++Nxpbu2+dadlQJl90JrXtsWfIuMKnpdglt
RPQ2Xkilws9lKXoyfmyodJ38x/AFsAWaP5WXqt4rOhEzeVeKY0k=
=NQtQ
-----END PGP SIGNATURE-----

--cw3y7yrb6kbl7ydx--
