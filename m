Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950774;
	b=xE6NsF/Klltuzs82bev9GmqKygNw5ZeGPIfM/51m08k29LLYHafzRHDm3vbWgjiw4uNn
	 mMJhzzLYbrZvFmkakpJ5McbWx5l6Fv1Di8FN4rUUap202bNgVDU+CxWPJ24ocZzj3RHHr
	 kT9Beb0UDyXJ3jHv8rCdZIRYUm/JwDUwEgL5IUvtFCiDmhSxYK/pJCKi/7VT9X/Yc+Ynw
	 fRDn3jvg9BQ5aZlw7sxw+7FhqiaLuYHWZb1qy+42Fgj0bTXYf6GaM0cdOFCpcDtkUoB9j
	 LEkL7HQ9lkDduovUWsBz4ECKSe8IlAVDd0P3qz/CQUlygsDVeEEIJfCzUQ0AjeXFmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950774;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OAywkE3r+TwzC19m4MKsIdYJyMO4hXNCywguJ3LDlRw=;
	b=mK9dpRhUfDDs3oyGf5duL0+fhXjRsagdPCjajn0+nmJKAP/LxozqyQrYIZKUg/QLmDNe
	 ljDbKVBOk+aT/Fd5PaX1mhGFsX/QTEQNGyiUCNl1mYoJSY0brhtsMQPlm1Cwv5EzmFoCs
	 0T+652NRJjYL3vE9j3R1iQykp0yHI7JfBLFqIkbFBKT0+YW+W3elhSDiCVQRykxF2eRF+
	 wqP7uA6noLgt31akGJBHljrjPKBg8pa09+T6rronsMx5sjDyfpd17pC/SjE1Y5CIbzFcS
	 VltU/I05EEDGCARchJU7dLjQwe68dZO+/aOgjq5Blxi0GQUC+SfXCLh1NZvqjgZY0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acN70zTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99E2606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acN70zTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FE021F000C1;
	Sun, 29 Nov 2026 11:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795950774;
	bh=OAywkE3r+TwzC19m4MKsIdYJyMO4hXNCywguJ3LDlRw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=acN70zTVr64N743ndVVI/XPegAx8SRbxt+ZQ5T6h5O6eBtgYM5aQj9JU2dAGyLGZ0
	 1zrLT+iwzmphm++I/cODuFvs93WaRsZ9B+iYDXEMUzSdYnoB/MHiOlrnYoIpGs5gTC
	 rDMVNAFer29Or1ZKM4sUpR8DwOiszhXvOuoBi/Yw/w9SYDHwC9rPfmpRPgVIEV00zz
	 2qXaVAp9NrmoHpwOmDlz3pMQbLI3SY4w2TS4Dd5CAL/fTsgtBP65YanqPgeoVpKH7d
	 Afk1mE/A7Y+CN9hOZVQ84BMX+EB80gZSw7Zcj3T2/MBCAccnzpdv/gdi9FkNoiXmW5
	 ha+PZ5g7YoiuQ==
Date: Sun, 29 Nov 2026 12:12:51 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page console_codes.4
Message-ID: <awwIhT0O62HjK5SR@devuan>
References: <awriedmGUDnezqv3@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="fak2mipvy5qbszs6"
Content-Disposition: inline
In-Reply-To: <awriedmGUDnezqv3@meinfjell.helgefjelltest.de>


--fak2mipvy5qbszs6
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page console_codes.4
Message-ID: <awwIhT0O62HjK5SR@devuan>
References: <awriedmGUDnezqv3@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awriedmGUDnezqv3@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:29+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    I<vttest> =E2=86=92 B<vttest>(1)
>=20
> "The I<vttest> program"

Already fixed since 25967fd2b5a0 (2025-12-26; "man/: ffix"), contained
in man-pages-6.17.


Cheers,
Alex

--=20
<https://www.alejandro-colomar.es>

--fak2mipvy5qbszs6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMCLMACgkQ64mZXMKQ
wqk9SA/+KxzU/lWTmxS00XxlEvPALQR0nRa6wQn4APeu7aKj3Ho2EnLOR3kJX9yq
Y3/z1Dcvw2u5OQzOHWmLVgQw4dzp6FuCWSF+dTsf6QXzDOjS4g6QdO/Bd6tZD3m0
nU8h265T2WqwHJDJbV1iDC2RCpDLSury2Ox9zkCKVd+ryTUQaaNyriRmI8DWTIgZ
38z5XOt+5yqegtBDjA0qKiDd5qjc7mXDtUoPwPeyCAFrgr6+Um8YlZHvEBQ8PaEB
Ohwqcgj6RDWmBEDfh3E7sdXDX9XQe535vrn305FkKYYLpXDX3Vh4+ucbSfdNn28D
3xiAEyrPm87TVifZkgzN7M+0/tMnYuV/nAsRwzR54y5Zzxi4HapXfH3Kiew+tf2p
KadtB6O1L4cojGfG5y+xCFlFb+yQgvQDxP2hcXt9Jc/m8j+V7LJSbBTt5TajKi8z
3eCcveWC9s+IntqLRqQU7n9ULq3A9mMORzUtbvZuxPwhfI6iq303RdiFNvP85O36
Z/En1xskS8w2CMm/8FFEzRV/XWaYInI1CwhunjRvRC1h37m4UZudbhWEwBsZqVGV
WFxIxuL781W1gFe4q/0sHGmgDsPin49nziEuWWcXRm6pjNaLhfeP6f8vJeaulhtS
m7kgNVdmT8YM6tAS9fav5QCd6wqwo2eX0ajruJdy1dEvdfeWFQA=
=XhC7
-----END PGP SIGNATURE-----

--fak2mipvy5qbszs6--
