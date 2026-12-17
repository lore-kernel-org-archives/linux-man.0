Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474355;
	b=WJXXBcQx/hz18feXC1wMut68QSA6mfspmhj7F0ssr0VJsRdT1OKuMv8mHMAMZOOPrpTN
	 xN29SLBNuHETOzfdwmDeWh7Nxh5VpIcjzvKUl/lvRrpnW6bfEFO8+uocBnNz4IJ1hQhOV
	 qbCVF9ys2FafdAKZe88q6dssO/5jnmAQSviFztdV70QPuK8Xz0GaM8JKsgy2Jf0KhqXRp
	 hXDezUv1m8z1l5T/0sWhMx0Bie7FvEy3+QSzWc1FIPUapTav/k2w7PdKV1x370X1KFCKB
	 nf0Z/UuCr3ermCugF3vVJ4oV4pSVQknKYbYNq+dOcIb7d+tIYgJysI0XxsS/SGnpAjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474355;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MkdPSow2tUi0v7dQxKcFR8j/fmwB8per8WFm5xwGETI=;
	b=xJD+kmVCUHjyLVqTlQ9DTpW8tAQn0aZi5OTCb8m8os2wYzcEcBAPYvIWOaeUv5/P3w0D
	 mnozRTa7AM4+irPDYLrd31vlq2oxfE6fo9iggkvOhbNFkMTvRcV4czW3F+4aLSqKrpKNf
	 axp9Rqe1MUpuNNovOV6ngilFX8J6hhbgZkI0iIi7VrLyqxld5wwl7KmDMfhVtYKHTPGmh
	 S3G1tUB8JxKOB2zL3pye6IcuTDzDYvw2skmLB7YueITv+eVbPpLhTEspLdu8BbILZSGEn
	 Q98HCpbQ+vFLBZvyJubkEwHSGKpCid6iqPWKGklb3rXBCxr/xqxyUBDcEYqdDhhstxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojexNtJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626F7606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojexNtJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E344C1F00936;
	Thu, 17 Dec 2026 02:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474354;
	bh=MkdPSow2tUi0v7dQxKcFR8j/fmwB8per8WFm5xwGETI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ojexNtJNc4HsKqtwfqJ3659v7/45bekpv2rObzBwGsJuAoqBwybSV28su70UulsFu
	 LAXhN435n+68j8bDZfU26sUk+9GqfRIE1BfwDV/bQ2hbGLPwPe8mXNV+7JmpLbPHrT
	 FYCTlWH8obWT7BJcci5djabL+iJqkVxqy1xZkKwuZmTwR5F+A94XXvgLYYrIuR0Yu6
	 CRRQfT2bH6DN+tDl+3X2zGZuExoDTQZ8cLHthCeYdRPx16zW+pMv7oMcDV+KV8luFL
	 rRLtEjsb+zyASZOIV0yFOMJ8Nbe8e0/PPnsygc4GWRoeOcjYkGlBNv16etLGbSExIF
	 sv7TGcUH5NQUQ==
Date: Thu, 17 Dec 2026 03:25:51 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_RISCV_SET_ICACHE_FLUSH_CTX.2const
Message-ID: <ayNIKGoJDO49x3Pg@devuan>
References: <awridZ_exh9q55Tr@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="qmomnhhj6b66dctn"
Content-Disposition: inline
In-Reply-To: <awridZ_exh9q55Tr@meinfjell.helgefjelltest.de>


--qmomnhhj6b66dctn
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_RISCV_SET_ICACHE_FLUSH_CTX.2const
Message-ID: <ayNIKGoJDO49x3Pg@devuan>
References: <awridZ_exh9q55Tr@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridZ_exh9q55Tr@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:25+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    cmodx.S =E2=86=92 I<cmodx.S>

Fixed; thanks!

>=20
> "Program source: cmodx.S"
>=20

--=20
<https://www.alejandro-colomar.es>

--qmomnhhj6b66dctn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjSC8ACgkQ64mZXMKQ
wqlOnhAAqnRMG4avxqIhpXE2Gb/rYf3WhE4DxCKzNvR0pPHXmSKBNzl+abIdXZBc
lZ+8SN8Y4kheGCnaUB/q41hPRkcBpau4xvBspmk3Rxo3dzI/1vMv6nbPKUnAGvbQ
PBzrKvMeh2nLzxBJv8oVOlr0h3oaqWp3DFtEuAbNBM4JTs+JzLdabX/Db4g7zX4S
sNsSNuDC/y7uxnOQy1c5fP3N27jBAA33XYVhVKzTzQT+AeHccwHHeZG72IT11RkP
8Rdc9WG6VfHD62ilSql1R6FgEqtlJLtUdnh7aQRB3/JNlG5OtENbNPZovteYPBa8
CgtYgC+uSjASjK19fnSqkLwxM/LnyzL5vcy2UL3Ibvdhi9LiLFNR+20xlkmBvu5G
b8c8ALURyk+qhlSpax+EKtuf/FbcMWdvvQ20Q2kz+BWAP3iz+itrTmWPZfCmKG5U
orWLzv7WHwgODu8+B8+azLzqDyK0y0IOvjs4RMW8w1oip3hs091CvSi5rxjy55Wf
+naVDqoNl6ZP87P3fTZ6uXPe05OW4iRlAZwC7RhL5I0d0c0coU7YYgzkFgEhTyu2
2iDdUkl4kiSEUFGwwCxO6hZXg9p/BOzntjCbj1lx778fXW3LxdopKpzfQbEN+DMT
qq3x3hPool02+QgBMCJb7K3+Ksw59Mj7YqgQZva+oaFaM1z/CqQ=
=FDjR
-----END PGP SIGNATURE-----

--qmomnhhj6b66dctn--
