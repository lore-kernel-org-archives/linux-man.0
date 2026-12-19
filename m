Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713569;
	b=ojO13FcQ6XerEQ92k3zcmKIvl1WG1dhom5vQbIGlvw6ika1zFa+foRRpWVSSspAo9Rqv
	 LtfoXUJYM5iyU5RZxnOmnvROxoXZ9854u+8mxNaU+Gwg6Wvh8iiHUKozISu0zJ9bQIDr4
	 do7dRE+72jxiLrmBTpo/5qI5eE2Rw+RBK6zZ1HaSZwtt1y8z99bU+SIIR4U8+TSAWpYcl
	 Wt2Z5IcvrzIMuAcpTCt28hcU5Orqffednf/o0PaNi2UCR2HWN/9JhZ+GP8pdLZGH7oVHR
	 vqXOxnSFrPcBE7E+0acWX2mn6mEtZfLPLMk8gO5a//9iimTKklKb54gOef641EAlsBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713569;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lvhffCz9T4DbCIh/RYbKhYEL39QP00dXNjmt/yGfE3g=;
	b=wZw/+5l4ATsZkljoeco6HPc8+MaEQG3U3NURVSUiaG+V71svMKQCWtzMf0EugrB8axKI
	 nzzfn4oYMjmbX9CyVCsKP/g9EUb22rzObWRnBuNF1Ko4yzBTgWM4nLkF17kQbXU+c5sBm
	 c/+h9b/gEjSwhgc+tsfdkIrKWJkLwzNThyZoHi0akuUPPvNA0FUvp+OhSHszie+W11WXG
	 LDZ3YTRn83gTtMigUOVpLImL9DC3dbAFaBgfgN20rDXFbgfcPniiuRSWSfOSKhh6Dp4Xg
	 Uwojr7fbMWAZJRQbgXkTlsCrPFNlrOLfAfW3w8KpAR/yUS+mBtZmRknNtrsIOFa2Eeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYz5J68C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776E6606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYz5J68C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA601F000D9;
	Sat, 19 Dec 2026 20:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713569;
	bh=lvhffCz9T4DbCIh/RYbKhYEL39QP00dXNjmt/yGfE3g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JYz5J68CjKEDYaeerIpCuG8IPvkWWdfJ29l7JiF2c65mj8S7Y/qeF3wATesmUD8V1
	 0OcLQHlDdv1VtNQ+PZH3Nm+t4n5h39B7R+1EXul2DL+Wf0Xg1PPMYILGkKOMyLm3wG
	 1DbmBSqSeP+zGVc+Agt1HYBRG/d9zN7382QTNX8QSgK+4KMpgEXtxaqfjoROd3fjQN
	 7JWZ5UrE3fDqsP3itCzfnwnbH6/vLCPpZK/CwSNAl0syJ2QWjDKgnd3H695/aJG6FZ
	 PRag9Irzf6Sfc20XB84yfOORw80Sd7qhcbWJjGjJJZzSSNFsEVLCULDzSIj3RGHzN8
	 Qg2+l95TxmDag==
Date: Sat, 19 Dec 2026 21:52:45 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page libc.7
Message-ID: <aybugUAmM9JsgwZ3@devuan>
References: <awric-Jq6r5WLdkK@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="he5wnll67bze3qrd"
Content-Disposition: inline
In-Reply-To: <awric-Jq6r5WLdkK@meinfjell.helgefjelltest.de>


--he5wnll67bze3qrd
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page libc.7
Message-ID: <aybugUAmM9JsgwZ3@devuan>
References: <awric-Jq6r5WLdkK@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awric-Jq6r5WLdkK@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:23+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue 1:  http://www\\:.uclibc\\:.org/ no longer exists.
> Issue 2:  http:\\://www\\:.fefe\\:.de/\\:dietlibc/ times out
> Issue 3:  www\\:.musl-libc\\:.org/ =E2=86=92 musl.libc.org

I've updated the musl libc URL.

I'll leave the others for now.


Cheers,
Alex

>=20
> "There are various other less widely used C libraries for Linux.  These "
> "libraries are generally smaller than glibc, both in terms of features an=
d "
> "memory footprint, and often intended for building small binaries, perhap=
s "
> "targeted at development for embedded Linux systems.  Among such librarie=
s "
> "are E<.UR http:\\://www\\:.uclibc\\:.org/> I<uClibc> E<.UE ,> E<.UR http=
:"
> "\\://www\\:.fefe\\:.de/\\:dietlibc/> I<dietlibc> E<.UE ,> and E<.UR http=
:"
> "\\://www\\:.musl-libc\\:.org/> I<musl libc> E<.UE .> Details of these "
> "libraries are covered by the I<man-pages> project, where they are known."
>=20

--=20
<https://www.alejandro-colomar.es>

--he5wnll67bze3qrd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm7p0ACgkQ64mZXMKQ
wqnIPw//dqlMz7xoy+7cLjIvw/YPRJ0BrNM2cHlUFeF1BDoROrKyuZL/Y++q7zGR
DLuIiuy4BR+NNHlkhlmfnr4XjCQ+lVnhdfDtPuQduF32fmadbenQPsqJIOm6Upjg
gPkRqoREHX4195kgjfyd/YDsvLttxkv3doWGOwlRaJ8GLdiIxz69v2RQhhMgwuHc
a+8MtYVrpBwKCuAu/hLl2734m0mvrYnI0JMa3RY0RBpJwiEQ0o/90BDxrWubDS2J
/F8fzOrbwkJo6oWPcGN7zY/G/8FJWfTJnhkIjXGyJ2VZuy5JN1Yza4jf8TsGk40Z
pAKtW/K/YHgeBKJx8PZIl93SwS8AvoFv82Vert0QCa0vorF9qlDsJDGC9RJQlOEU
WH3NuJxLsKXOxtx/5N30qjiTLPrVc9jX7mtPELKyLAxVKWMsI8GD+DdJpBAwJJF0
xXoVWxmAlmw1ofdIES2T4ACbTtXg5jPNU1ayVtaKw/ztix3udNWwEhC0G005SCLL
8QNlXHxdTfKAkzm+vhp2O6E9jHo16021U+jzZNL9poAWiTjtS0sJgPHDxGex27pj
FwCsvgIyDn6mK+p4u33BoHbucseQPGY5q61YBafkJ1WJwP67DTAE6P7gV5izybMP
cp+M+16vkSqUeul84ZrmQKFAXAuFuILhETtYqLXkpbZpmH4sGEI=
=AEYx
-----END PGP SIGNATURE-----

--he5wnll67bze3qrd--
