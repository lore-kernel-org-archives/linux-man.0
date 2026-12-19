Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712548;
	b=sMglpGKfdYxGa9ZwQd54R8xm0urvEdZelnNefdCyAjYqKE6z68NASX7qCuk6VZgJ1Z12
	 Ua3MSynlD6LZylcQ5l+g2xRHyxKkXpAsRzLNyOmYJ2noXWYIEZ96Fnbv35uEyn0dIVzzS
	 azKBSXDyVcPyfUKOiT8/NJxp8XpWni9u63opTIt3ZtQR0HtSHargY8J7Zxb3EU1SkguR0
	 zQdpFy5yGkKryzpKFT61c8FL68ITy7pU8a04x9FBD3/iB6ePUTeEE6mhxffcgP0E+LMGU
	 P4PkzgCzQmIYxJqaCmNu0W+Lzv4NKAGcYnOqwZLMwQA7Vbm7raOLqF6SuhPAffbJYhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712548;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7LCDz4n9yfeqCOXQ1BvKV83fIHM5ctHzUf6ffbRYvOk=;
	b=ZxSed+TAYg3ZjCQTvCrIA5IQBu5k+cXN7dVlxI0V8mZou8fRQTnQgjI/Tx8EUmZjz9g0
	 PW75fdsWXNtlZNf+ISQr1STEj23UMDjNsRbRaVzKcX8tPpu7N2d/ho942FfCBfj//HjQt
	 sAxdO3oNS5krLLbU80WPTHb5OibHyAsz2xYjofnX6Z9Vd7GjBdWCS8+ji5jitPQ0u2XSo
	 UiNwIuNMZQubnNwwRZJSngWw/zTJLYRDhUK3ORQtAf7ynnFs9f6arZNmmCnqOliv1FDyK
	 QjEpVWrMlJ/09nIlPMaNJ07bmg1JbGasg/LXT8iPhMC6N5C/QieFOpeM3ha+2/vkA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBQksq6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D24F606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBQksq6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9CD1F000D9;
	Sat, 19 Dec 2026 20:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712547;
	bh=7LCDz4n9yfeqCOXQ1BvKV83fIHM5ctHzUf6ffbRYvOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CBQksq6I6GIB58Rf09Zz4prjqfyrXjjXHcAo1SMpFNUwxj5NVICKL297HkefzWMRa
	 2ubUcPUbRwod8gQHmPeP9urtGts4kWeBZ1lfGhP8UmlKha5EJ62Sb94OUkmOoy1AR+
	 kOqGz6wzgJOIR5e/xhlyFUqBaPf8vLe7NHYO5RJ/of9a8Gcas/aIx+YZ8sSdZyJ6WK
	 3uKVpPUas7A5vTWVuBk2jVRldVR/+kSK9kPOHhE0LqnVmoGcGHPyljpyN3wL1vZXNI
	 PuGtBkYz1NBCJWLIxf/9jxb16Yai4CuRBnXkBm8EO1pik42RJ1yVgrMVtW7CqFP6N6
	 lEqTxtG/UXUfQ==
Date: Sat, 19 Dec 2026 21:35:44 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page grepc_c.1
Message-ID: <aybqRvgsowQcobeM@devuan>
References: <awricuEJ6EqkQVuj@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="zdyaqcycxgofprf3"
Content-Disposition: inline
In-Reply-To: <awricuEJ6EqkQVuj@meinfjell.helgefjelltest.de>


--zdyaqcycxgofprf3
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page grepc_c.1
Message-ID: <aybqRvgsowQcobeM@devuan>
References: <awricuEJ6EqkQVuj@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricuEJ6EqkQVuj@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:22+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    B<grepc_c>(1) =E2=86=92 B<grepc_c> (a man page shouldn't point =
to itself)

Fixed; thanks!

>=20
> "B<grepc_c>(1)  is a driver for B<grepc>(1).  It prints PCRE patterns tha=
t "
> "B<grepc>(1)  will use to search for declarations, definitions, and/or us=
es "
> "of I<pattern> in C source code."
>=20

--=20
<https://www.alejandro-colomar.es>

--zdyaqcycxgofprf3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm6qAACgkQ64mZXMKQ
wqkeRRAAt7L6B6f7+4vesd1vPjmlclxnL/UKMXAIsqRwk1fclK0I64pSOJlTmVrK
6mabt3vXTWNgTZ2wrvmMeEdgO5U0Lc8D1fg3cF267VgzNB5e5bnLsNGS2RUSuIOF
6joVj5DI+vZIdFQtScFd8l64pa+qdyPGGVTr968TT+iTzfM2g0kgZJNS0Ayp7bFI
0oox8T8jiuH+AF6KcmQaG8hNfIYFtkYSj1c5u0YJof4TybPiAD1NvoeLS6xUTins
QNi7DWZ9yvL1Uj1yXnMC5lwq2Vh9y3HExO1Ik+9oLfz9LeX9X7uXP2p4O/AEnjqZ
EI2/1Zs7kw8094U345R+N4UNnnX9ID+X590W3PE0avhz/tQC9UMFeGYTSy0GfhaZ
ZYdjbS8ESpYzGrvXOOZqkEg60Xzj/yaPzeEdXr/QUtyAWfMdWnNcmbLcWUkKNYHa
2xJqpe1J8Cpc8mRwKJHYRH5u+81V6RVk/tNjPOsCWxA4wc5TL+gPflgG06NovwWU
/h0OSE3kc6qg8XGhXrNi0QqdOUgKgwqQumjjIS+q1ibg5ZK8/2jf4RKreOeuwbir
lrWMsoRQ9WGlgIURA9jM3cydAEIvy+eS9a0EIAx3J/VK+tXq3Ddq0ywHb2nzoNwJ
OTKvQolSc8g2k4Fg1RYSq2ke2/9AW6jaHKxSENn9eV/gRhithe8=
=vRc/
-----END PGP SIGNATURE-----

--zdyaqcycxgofprf3--
