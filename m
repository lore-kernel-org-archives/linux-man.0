Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470713;
	b=oseMgX/WGmB9QEDm1Cll55QwSXDkFcr1oNKpBK9NOR03g5uISoCaWl0nE5Uba+kSPkXr
	 o6pQtvCZb+I5q+SsmD/p6C20jlzE0XplY0wUAtjKsUJ+LOdmhNmGrSgH9YgdTMREh4LlT
	 eMuX+pf3LNj/2551IEXe7V5REf0wDCg5Tx4GbB18a7YiBN9+9YpPuEXGxrOJM3rcGThWM
	 wfeHPXrgzMilcNqMSUnOwPsLNVscRna7x0V1nrIgVi8Kw/WFTb/QSjJMNH9vOjwtiH4r2
	 0UuFlWlcT2mk80o0yCOuhPc1H+wP4EsqHKTrPzBqD/wuiN0ETxd+OWfDB69e7p+4gaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DkhXrcp5idYff28NcKYSRQgOzgZkt1t6yCw0IwSKBcw=;
	b=PbQTc2V081ZbZM3uvXUWkse5o8bFZ+AIOakxV8CPgr8wDTDIV4cJagdpRIUWwlJzEXwA
	 XQl9SYJtXYyDvG3IjwS9Z1aKFrs/KkIPC4CQ8U8njYUGr06Y0uNF8nCtX4JARgSKi9BPH
	 nebd6HFy33Mq6kyJpY7h06eY6ro4nuRRXbN6JHTMvS9gxPJn5GDIm7qwl91l5oA9hSrJs
	 TSBdcQsA/A+s5bDJpZ3HMJuvxFZCJaUYCmIj0hJrvEnXrnTfCnHTVbpQBFmZ5u9hhME70
	 wdfs/puPB6F7dHEMep9V4ddKjxECJbSg/YT7ekSKLR2LeoS5tivJAdunCVPKkHJBulw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZseWGfE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C93606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 01:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZseWGfE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 903AE1F00936;
	Thu, 17 Dec 2026 01:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797470712;
	bh=DkhXrcp5idYff28NcKYSRQgOzgZkt1t6yCw0IwSKBcw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZseWGfE6j/Gr57T1hb91X5wual9HhBawE4SEdyITXmbxw18RUuawSD/OVkMw9Ci+n
	 T3KS+mD+6IrppIrKSTWGX4d3cpXZNfggneDeD+tnzUvKcYWwH9RJ9dp4I9SfTcxyfq
	 TNPoKNJ1DxgwDCoWnA4eFfkzQTmJuoQG/ZS01ROl34JslVFHuQR5o9bIbs+58W7AFq
	 GNszgK8d3SB2hoCHGdX07CR3QpXwb+fkUVZQR3fbymcyCJKLhLiI0sfC6CX+sTyK6x
	 MQWUhaZTCj+dY73ZFEw7wuFIWEETSAh1F+RXp0nVGHLDflQmnDAwTcFU4YnWgsh0R4
	 hT3YSOzouAQIQ==
Date: Thu, 17 Dec 2026 02:25:09 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <ayM57QVQNR3qgjiG@devuan>
References: <awrid1A4skbR8c2D@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="z7nd2hvtr3pb7nde"
Content-Disposition: inline
In-Reply-To: <awrid1A4skbR8c2D@meinfjell.helgefjelltest.de>


--z7nd2hvtr3pb7nde
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <ayM57QVQNR3qgjiG@devuan>
References: <awrid1A4skbR8c2D@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrid1A4skbR8c2D@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:27+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    http =E2=86=92 https

Updated; thanks!

>=20
> "System V Interface Definition version 4, issued in 1995.  Available onli=
ne "
> "at E<.UR http:\\://www.sco.com\\:/developers\\:/devspecs/> E<.UE .>"
>=20
> "Further information can be found on the Austin Group web site, E<.UR htt=
p:"
> "\\://www.opengroup.org\\:/austin/> E<.UE .>"
>=20
> "Further information can be found on the E<.UR http:\\://www.opengroup.or=
g/"
> "\\:austin/> Austin Group web site E<.UE .>"
>=20

--=20
<https://www.alejandro-colomar.es>

--z7nd2hvtr3pb7nde
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjOfUACgkQ64mZXMKQ
wqmO5Q/9FH1JQuSziV+iwV4M1RaU5UEAN5oC+M8XtQRLWfNSNLpglKu7iCXL0j7q
iwwT7MXekrJWBjnpFVeiCWedWqsIw+HTTOg4vG7XBo52DgzCDHJW/N6Edyw7VAhQ
kNjH7yZhut+YgqSBM1F5YIAOIporKeeugAtnXT+OH3hNG3kba+xqEjj22GuQ8cyC
oUwLKA/0sGI+0NAx2lWtqHe2wumVea3aJ65Ps3vbijRa59QGcO5ZEsbdA4t/z4t6
62v05Qhbxz6Arg3IgOhIQsKh2EDkMfs3dQ+e13vAvGmy3ziTW7H2miTJMSQmRuWa
OEOUePIqlVTdUazrW1g9FXuoh4pFX2YtRJMyM6pvSJjHqdkGrJjfMhim+z6uAa3P
c3RJ+5VVKk6QTeWS6TeeiSbhuAz930AnX3BxNAFFcYS2aNETT7ijql5dhEAGGka6
J4yFJDOL5vd0Ykc26vjX2+h7zunhbWJ3mia8fGWNRwS7Qsbpxodw/2m8sDAPjfaa
hUncqqJMyD1wcKcD3ursRvjfqtKZDY1ojs70gFRQ6eq9hUWVDvSaoce+AMG49KUv
KhbgWbFvWtIlDHK00BZVZOIWTASkakjjV87CD2+zbIihAoJstjELTduVrSxEKqXf
RGTr2cIz+8kg0CUaB4VskOLMTzcSRhLHvSJ+XvWyWUrkPfwDLWU=
=61Yu
-----END PGP SIGNATURE-----

--z7nd2hvtr3pb7nde--
