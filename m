Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632015;
	b=AdQwu30srViEcQa+CMcD7J3pJmxNiwRHf3R1RBE3LHDFl1mWgy7Bw1OjC/SOu2PzH8EF
	 55/Odz0mfGsizRQaodqmVsm6/riG2+W1CjM6EMdTBnwYbfolQV0T8HdreU+Ri24jU4rZ1
	 Z6wyyjhazkkmF6fc6k186QDN1qqk/vdvg/pHj6u/YunAu+IhnEhah71JdDQ7cHMOQckL9
	 Cbrd1FRwPl1PczBUTG9rMYqlcA9YczdhZQ4KVdIiFfZvE/O6T9pD1xsffMKuwBjlOpOkl
	 4N+Nl0bjaTFLyfkF3ram6x0pHdEcnhqiRnXa65u9P4ts4WrP23GAi/3PyIAm5UadAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632015;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WrJ2qpzXPtpS1A6lN9CK91w2tPaaQ7u8aLuyfUg61rc=;
	b=dDfxtidVTPNHcqT8JydRfWmGrBdXOAjKkeUe7VuW725ypMB+WKBwX9xFbc+JE8XyI1E0
	 bU9XoAgHA12F3RYCStdZCqYCbhzY6+jICIvEVgXWhpf0KOGx+QHgRnfgErXufcdL29ctT
	 SP2+7yvt5mB6oyqpS09TG9iwWlCFAuksv76KJuY9IvCXdtrgh4HS4qrrsHwOnWjkdQckp
	 0A5tYItqmNy5sJQBsASsQP6e8BAnYROK8CwOgWCu/O1uJFM+HpL3nrS0S7YQQepwUzxet
	 6LLlSxmarhpuOgvaIbxq58tatBHPhzWgwwPQ757Ts5zcJ9Em2PeOoLrUSDESQo0rRPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FACb4bC+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4C5606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 22:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FACb4bC+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630931F000DB;
	Fri, 18 Dec 2026 22:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797632015;
	bh=WrJ2qpzXPtpS1A6lN9CK91w2tPaaQ7u8aLuyfUg61rc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FACb4bC+Fv09ng4i5Ft2eZWZSpE/h+xf4T8bEckwGkvWCp92NUPx75mei8rMfvu3H
	 EfGStwter4gJbO0KXLptVnBiJbLtQG5EYAmZJ8d2VglpVU/IuGoxQFuddeu6d3NqSY
	 de0WNbx6YxREhlwyxB84zQb8QM2XpVOUgRFoJuTCxqX3mL8GGs72fTnN0ayOpJ3X/Z
	 ZWwENKOjHcRmYuLb76n735Y//LJZcY7UfnnEluZHWefACus5uIN0k2wV4euLXFrptI
	 04YkJEITnHZ0xYsi1RoZfRUS54lkyVCpgxxFjvrBSGqSPAj4hF7nIJM/gan3BbnNTN
	 p0w5pd3oWE2oQ==
Date: Fri, 18 Dec 2026 23:13:32 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page memchr.3
Message-ID: <ayWv_4T0JFOpv40t@devuan>
References: <awricyKBXlGhKexS@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="3dxmg7kqgyfg4fle"
Content-Disposition: inline
In-Reply-To: <awricyKBXlGhKexS@meinfjell.helgefjelltest.de>


--3dxmg7kqgyfg4fle
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page memchr.3
Message-ID: <ayWv_4T0JFOpv40t@devuan>
References: <awricyKBXlGhKexS@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricyKBXlGhKexS@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:23+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    The string is very brief and unclear, reads like the page descr=
ibes a certain "search character"
>=20
> "memchr - memory search character"

Thanks; improved.

>=20

--=20
<https://www.alejandro-colomar.es>

--3dxmg7kqgyfg4fle
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslsAwACgkQ64mZXMKQ
wqlmew//b0/hdMugei5TvrsL9gu1GtdrHb1ocIxYEz6AAdaS23u1gVb0AnE94z9Q
PIqLCsmy2jcNiLGQvrFl/9ePyDGe/01UXnH9QZMIbWW9oeAeOjWaVcs6XmgEn4lh
g+943KDyHNQoQWxv3ly2IMK2aA9jmOUEtA1cQLJohK2GGwkXNug+cnJjFGKu71s5
RVfKnX3fSJTscZCgDBKZGMK/T3Yjkj10HGhRaov4QbpsyRDnpJcAqmOr4mNtyGR6
CEyZ1kcBno5CabK0b+E+1KZ5UzFMM7WuC58s3Zs9XHBK30mD6PhLsptz/id3mIfI
yvXrmlXSzOo8vwiGwk71F6eimFJrfkBI3n6BKJe5+ko7AD0UYqFMG0Zzi8eEC/wB
CMUnYxP4JbhHr+nToVAcbC4A51zdF0/k7vr/QCs/DdGHa87qYDHvacuma5zvP9qn
ZADOmehM5wijhO0fF6sqPIgO1sNXVGczC7tVoCWUfF585mhx16ww0QsgYyAxPrhp
Ixnmb+zWaLjphUDYYKunKak0qIC15g2QT6ar4A9JUQtJlLC4+0X/J8GcjkujFqjH
Nw1PsfjFxwLftX2UnP7yTHeazbylvIwdh2mmAjHvtcyNB7RSoyfkvvlYJq6Iclfm
7xwIELmU00oA513T9VYlmE8Xw2PF0M3ysQDsfH4gz0IIlvNLu2A=
=RhXn
-----END PGP SIGNATURE-----

--3dxmg7kqgyfg4fle--
