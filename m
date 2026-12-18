Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631777;
	b=zJXMbMFxJC+H0UCdy3vP5q9zCQU4abzdgk6vdPciNbTMYhimE+7a79UDSuV4KTSK8z1Q
	 I5KtPmde3GCHbw95zWu+agPkZbnSU5opVzBud08btzMNNoUJ7Nb2vJJgyRknDAJq+5L1D
	 Wv9kxTBhBDoQAE2a9vBdY+TV9wn0TohwMK3uRot7uH0sVhTsgmgw055rta6/wCL0waAIB
	 iKRLf+MFByvqhlPnOqUuyZ5rZsQs7RzkzeqlN8oMKEwHYISJZcRyL2ORIjioMdk2/+xw1
	 7OxKITDt2ZhZbDV+HK8hgrtMCDXuImBW9mbOZItWmlRNmehu3GrEb1y1A7RhdspK9tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631777;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JeTHWmWQfgnZJesRi8Rf5qkNkADY283BMbGHKpIArss=;
	b=hkUWYxgN0LroFkc8DcZUkbteQc5eEyvwbjjoJtxLWWqRmJSJdewGsl02EguLyQztDECl
	 4Hfh6nd/1NYhYxeTAYzSAJicS6OITZ+DkjrSmddlH0CQptjtV/hKam8giVisUTdnTkzIf
	 hdtZOZgVO14Oyka/+wQL0Yl5Jb/bR93fn8ocBYQeYBUH0rwQwU4RqF4kUdBTjiC59zS35
	 SBXyEuAruKXWvvKgcmnh6Mua7q8V734cnoM42huyuO/SHp8NmY6ezsEgJQIMsYBCczH0P
	 93Ohu9SN09Na9r0BD8iniXcWJZ+8bzBItXMNMGSAjR+hAbUCQHr7oM9qrLPPn4VQF4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfPeh0O0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358C9606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 22:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfPeh0O0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169B21F000D9;
	Fri, 18 Dec 2026 22:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631777;
	bh=JeTHWmWQfgnZJesRi8Rf5qkNkADY283BMbGHKpIArss=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RfPeh0O05u1+yEia73xiabswM+fZtug8FOiAogA5GtUpCXshwEcnboe1Tyj7Crp2M
	 Qio7FY6XaJ5v4YVUQG1MCcm0IhRgEob+CsznZ5QL25k2EuSY0twHUP8ZJEH8yzKGuz
	 1dcnVeK2SLwAsODAXqE6B+5pgAchgDzh+AW9AoSpTihON4WYEkgfRDyd5msoLDfa2x
	 TFcXB7w568oHUYqe1ytgDid/yZz5/JLAM2lzifA5LfNJWamzK/ICXtYk/Lhkc5a3u5
	 LQDmi98IfN7YkrlsrtOwY3rKYf7njVGBPHRyW6Vj1MiLKcLR4f2dSJ8XyYFKyCtNKX
	 k2VovXolA3EEA==
Date: Fri, 18 Dec 2026 23:09:33 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page __ppc_get_timebase.3
Message-ID: <ayWvF6cBxZu_V1ov@devuan>
References: <awric_ajspgRR0LQ@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="t7d4t3spckxne5qh"
Content-Disposition: inline
In-Reply-To: <awric_ajspgRR0LQ@meinfjell.helgefjelltest.de>


--t7d4t3spckxne5qh
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page __ppc_get_timebase.3
Message-ID: <ayWvF6cBxZu_V1ov@devuan>
References: <awric_ajspgRR0LQ@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awric_ajspgRR0LQ@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:23+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    No full stop in NAME

Fixed; thanks!

>=20
> "__ppc_get_timebase, __ppc_get_timebase_freq - get the current value of t=
he "
> "Time Base Register on Power architecture and its frequency."
>=20

--=20
<https://www.alejandro-colomar.es>

--t7d4t3spckxne5qh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslrx0ACgkQ64mZXMKQ
wqlsGxAAgQ5eq3PzEz6JufN50dgngbsLQZ2DNaUhlxNNT8I1Clr4aS9mZbbWEo3S
Lle1PlFUv3+GhUpekNqHZ9aPwooX2RyvQ5SzeaHiYs5NVl3DezJ2iWqTUcxUMk+G
Uk/3bTgENpUhKyfQ82QDkvL+vw/O05u+i0WKbKdqKqOTSWa0mi2oG0SpPA5MamV9
zWqxMlgZsF8dieNSHRCvL8eC24idiZeFJ0HYRFihXpDyHapYk52Od/WdVaEZsZMs
C+0dovepqQpmaNt3G6lJJlIClaTEsr0CKdaztU3tDmO34RXEPfgYJBeT8np+JTyy
CJ5e2Rx8acntAYeVWS8l1Olwt/SnHMfqoGpPixDG6NCDU1uDHbjr1SmZ4tYnFjCN
431kDZ7Vg9EBg7phFxBzYAmM8hNnXhHAWOfz+KZEoDKtpWTirmw5jA2BFKCHhEFH
AZ4ovqIu3x4HagYnt5PQjwSCIlXssfzpZygItlXFtvgJAGZhjgynW5n4X143J8FW
75hJqLhnpJl82jYEmHBQyr4A6CZQeJf+WRPWRRzqnPRA0mJt7fjhBy+V3NOxGBFF
xGN6slmTSsHWbUePFopWu808yTFohxUHnefErxmmQgahMPGwqzqK969/J+bl9MMb
uKU8+PZZT+6sjOF3gA2pMuo9+QrtDqwnsF8kU3qZKFIFNBRU7j0=
=Azzc
-----END PGP SIGNATURE-----

--t7d4t3spckxne5qh--
