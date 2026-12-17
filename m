Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474781;
	b=bctIM9RYmO2kIWbSSSf0LDZzWtQw7R2FmH/2qSqjpCbvGf7uJpeHvyp3qSX/FiphnX5j
	 5XpMLsgf8kzWmKsBnIK3h6jsWQ4EQlf9kuNnGSIToY8sUYNbMFZCZgEUXaPg86ScaCPPV
	 But7BuwBtf1TobFbN107ccF543ZYNkZZuFow/F9aM0pI9VcTezhXh/mH16dxPNEI/tCIT
	 uq5TyhjHXUXnQ3YcFKH5ewFl09aXh3c65uRselUiKbh20uA2TUMibPIRO9LsYcnw9nWyY
	 i1ta1G9XHFdZiQpOji+tRFB5Xx5V1o+DXonXO1Jk0ywIWTv51lFVUUOl0cSxq94nG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474781;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ed/EYkfyfkos2SdgHXGyt1cWpl1zDyfjGo0J2ZbHeE8=;
	b=iVF07ONuQcgLnYQTfi2g5JVGi9QCOsZjO8u6wiS5rIOQ26wIKIQ6u4GFvY7w84fldU1U
	 21T7UkpwyN9tn442GLZiQolf8ZIIQNGR5SJWtS7fyC4UugWX6xrOS9L6h22CWlWph4sDo
	 kWm8qOMipb1EmtjjzP/hSqq2sS578Ki/P/owkUZPwXoYPUOy6G6oBEupJftyvxHLJlP+x
	 NZV9Cbks1pP0P6AAS3311VO7uvqO+yDpbdeXh2BIN6lfdI/oy45RRb/r7GuNCLLkHPxo5
	 gBKQ1v6wu4tzk34sJIo+Rc66JeuE/kfD3eDeiau4EZjU7kwS8BlxKtd3EIDF1GZS4eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APXUBtb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BFD606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APXUBtb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE92B1F00936;
	Thu, 17 Dec 2026 02:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474780;
	bh=ed/EYkfyfkos2SdgHXGyt1cWpl1zDyfjGo0J2ZbHeE8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=APXUBtb1qpYzItDQO+6jbD8hWw4GdcXzoha/VpmEJPToOdIHeAd7hReKB+Kj6a2P7
	 q2a7PGccmAfgZ6DqPs0tvaImt35sV79zvd05kSsiCSzcCQx6WCwxQbBQAP/ofCsBom
	 Jw3jx6zmbAb0BDVZ5uYGXMTvY/VAzjrap4gbyZF+lqKgSmkAZuP/EoHXrzCZXJK1eM
	 HjBx//fwz1metlmveq21YkrthnHECQ0kPD9bsbNPae4B078/InFKDEEvVRWnzFvgV4
	 CN2pnrlK8j02QuXHlqywJ/e/ccoS9fCvaSomuraWZFuOgjRiFqcj0B5I+NjTbYsJi8
	 rTP4c2QvHP8Gw==
Date: Thu, 17 Dec 2026 03:32:57 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_PAC_RESET_KEYS.2const
Message-ID: <ayNJ01NjJvhBCA2p@devuan>
References: <awridcnb4loNme7s@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="lvq5oevwwbiencpj"
Content-Disposition: inline
In-Reply-To: <awridcnb4loNme7s@meinfjell.helgefjelltest.de>


--lvq5oevwwbiencpj
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_PAC_RESET_KEYS.2const
Message-ID: <ayNJ01NjJvhBCA2p@devuan>
References: <awridcnb4loNme7s@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridcnb4loNme7s@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:25+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    No full stop?

Fixed; thanks!

>=20
> "generic authentication \\[lq]A\\[rq] key."
>=20

--=20
<https://www.alejandro-colomar.es>

--lvq5oevwwbiencpj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjSdkACgkQ64mZXMKQ
wqmhYhAAl9qFVgVceNiERXYuPvj67YpKfOTw3FRF+Mn1WBuuhItlKifDmNwe0Q93
W9THegvdCfpVq7x158pP/zj7EBj2MEaiAyWS1i5BVRpPJ9zpV7dO4PQIBjRkb9Id
bU/0OPkGYNbqvJSCz3EI/4JfHy98PQD5Rl7yZATKnFbv5eYUatqpwHUsAcY+Swoh
zEonrLEg0x1ssVjR7m0wwFXAxpMJL5CTwjlruT9bfdPfi0M8qHWxnqvu3WZ6NMwo
UM9LBbuy1EWSVCZxM5uggnh1X862ZDBuobgYfnaPpMzHp4qvoGpI7IdzvRgcFs+5
rC05D+Zx3ee0QYCBgfTaggz3EedNYZotRKRwCIW804rd8OckXGXEq+NOtd1lUwTR
2qKWkDMwITdjii6FNv8KjIS3nbyFASLk5b9XQMQ7eZpL7XuPbNJvDaLgbLsSZGa0
fdwx1uiEewR8a3eQMDfJJD3a5z1m7o6Lo7eTMCf9+X4SH7oWysDCVfYzn062fXjt
Hxq99iBnTdOfJhTTO1yt3Qi1T6xC+KaR5vzOX8LZsc2k2ucam+2actsoapeQeYvs
M+qHtW7THyFdhsDmZ0dhm60Z1GGivLMC5xyvEM7FvYGm+QbYTDanrRQI48kWhx/H
iyotlhcVq+WswJ7gquoipRKGaQD3fpUGO3gSATRajzzlXbaOcdU=
=LWUW
-----END PGP SIGNATURE-----

--lvq5oevwwbiencpj--
