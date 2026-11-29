Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950622;
	b=ERDmmcWLy06/2IeyRY/LuKlLbJymURh2/sFklOucFDFWJiN46NBUTrcVrOpKQ6kmnnv1
	 6bTq1mB0gzRuXNbjlsPC4CmJbiUp6OmJ0ugR8JMfC1S3hIRCMe33Ggb9pj1hWEY/uOv97
	 jAzc4YxprOz+xD5iIVo1r1veWtZdJEeiWuY25X61SC4ICV3acD2Ljv2Jy5BmHzU2Zwxac
	 5yNfftmPJCMnCGW7K4YUmEq/6jtLPCNjS1wE4jtbgCVvKgmHoInBYxwD6sYZzTyDeLoG7
	 Qv9/T/Brh0vFZEiphf/ywX2oK9W8XTE9oXGQ1EY+JbbTboY9t8HrrU/6UzcO7+Iww5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950622;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qoosuDU89BwAFLCVerAR/UjCUPh4WXcyDJzC1gY6a4w=;
	b=ZB+CkHQVB5tnkctmX6UgVLWUQC/sZlBS+FLr9qs9SDWs48Hc12Dp4f4cR/vWxqTX2PFL
	 n0Nxu470DSTbc1uCrama3aW972izTyIJcVvNSw+/hHk8/Ln2mELifvbqRYw1gdrBLNWWs
	 AAiH7mqUv9jLoFs4ROYEQc2d5AkWqskE2y2eIPE9ZKH/60XX0eW/30dg6FfCJlYsaVSJB
	 urQGB72uaCU8zw50TCDgtqgW6SgDKS3s1bD8i63kacpDwAsLtLF5PJQ8zdpX5F7QCBxRy
	 ZHdS9aVocDApqDw7aCIYrAIviRnCJD1xuF4ZFg6O/h84SZOB7PVAApAU22ni7mlFTow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhefvM9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64726606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhefvM9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01E5A1F000C1;
	Sun, 29 Nov 2026 11:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795950622;
	bh=qoosuDU89BwAFLCVerAR/UjCUPh4WXcyDJzC1gY6a4w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NhefvM9hv9rjFB1TIkDEqYvNPZnFNH56XuQYhHzs+QH8zfU1nLH5nexbn0j8t1KtN
	 3ILhZQyZzgYfqC1lJJqYJiwTgMymSb9TriUExCys6r4EVOLOclAcAc4VXqx1IiYEG+
	 tqXfW8X84lSm73Je2LY0PT5/IoxSLOIe+an12t+eswOY6rk9cuya8T4F0Z5zswqwqy
	 TmNNBhpNQQwOZAi9joBXgyWhOQtIq+7MCgVkk4yDOD7GUX/v2C3wboT3tqaXXkwAgP
	 laGwbsYLoVNjxOU5HnvIx9qLH/f7ZpZAqBf5QWd35XD7vqwXxqOpODcKtrcRDU/Slu
	 iWeC9aIvphpkQ==
Date: Sun, 29 Nov 2026 12:10:18 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page console_codes.4
Message-ID: <awwH36Mex7Cze3Xv@devuan>
References: <awried6DNrLLTYrG@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="ehktwjk43qtlftxk"
Content-Disposition: inline
In-Reply-To: <awried6DNrLLTYrG@meinfjell.helgefjelltest.de>


--ehktwjk43qtlftxk
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page console_codes.4
Message-ID: <awwH36Mex7Cze3Xv@devuan>
References: <awried6DNrLLTYrG@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awried6DNrLLTYrG@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:29+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    Why hard line wrapping?

I don't see hard line wrapping in the source.  This seems an issue in
some software used by translators.


Have a lovely day!
Alex

>=20
> "Set screen blank timeout to\n"
> "I<n>\n"
> "minutes."
>=20
> "Set icon name and window title to\n"
> "I<txt>."
>=20
> "Change log file to\n"
> "I<name>\n"
> "(normally disabled by a compile-time option)."
>=20
> "Set font to \\f[I]fn\\fR\n"
> "(the escape code is normally disabled;\n"
> "see \"allowFontOps\" in\n"
> "B<xterm>(1))."
>=20
> "Cursor to lower left corner of screen (if enabled\n"
> "by\n"
> "B<xterm>(1)'s\n"
> "B<hpLowerleftBugCompat>\n"
> "resource)."
>=20

--=20
<https://www.alejandro-colomar.es>

--ehktwjk43qtlftxk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMCBoACgkQ64mZXMKQ
wqmang/8C2ZXAI7xTRqMj9oTP2/0y8JIY0O28gDsK3/cVKpJB5YIbFBdnFJxlvKG
97A5h2Fct8lFhgzk1YaZpG12HNJeJsW5G7YM8dc0uP5jkr4Zhi4w1MBhK8SffB70
7AKzYUGB50W9AZNxjc9DezQFtsIfw23fgQZXDoiUZl9dhEDuhZsiUhBVZUWzuwom
vgXl7FmlhzvPLVCdtb+pA2n78P5wi05ri9RWhUxjFZ1YmUQWN4CVPE2RgNRfzUVB
tXKm4n2FQdPJv7/RsLNbgnnXlwgl/UUbDjt6aicBMzquOhtwr2LOhkO0cZNuNW1c
GJ9YNsyCJokpdxLMeGuG3ZjCh4s0HvvvLpaUg93U46jwg2ox79n6VIGHsv6MwI0w
6capCHBIDzaL1WZ+7aN2fCgQhKAuGB4cHZRIHG2hcUP+73P+L94CvA3P0Tn+XJJn
AMjqPy8J+RRpNJ0LFNRGvZIdjlVXwCmX4aihS3g8XXgfMhY8B2fsoWDtzrR2MOxZ
CMdglBnqRuFb69rP3sbBGViLl5PvaMPBuTpzs6SHsLu9+Tc7gXXMTx9WVCuvEYb+
pXMCKxhxe2d6FtKAxCHOTZlatFivmrSjSeZKXmW9Pb5sLvh4F2LgfXkXmYXtXhH7
oImdigdWmu50e2MZlXivCl34++3hsKel92nL8S9pZCLyh1GBLPo=
=gZbt
-----END PGP SIGNATURE-----

--ehktwjk43qtlftxk--
