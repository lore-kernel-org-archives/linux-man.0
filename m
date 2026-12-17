Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474963;
	b=Xfu0jODP3I/iL89oKdCA6muGTaXpOhib3lrUUi+ckQ2TZ+p+D/eCBGNqDhmPp0SQ7unq
	 w0KsrAhocMth+LRALMWamyoUB5dHkYv6uK9F8ie7C42AyC7u+EfBxBb7RrtC74AeyAWZl
	 ZclpGBGOdQv7QRiPD0fjKmX5kf2Edg6R25u7FsxNcsFlE0x74HaE9NO3slG63VKSoN+dY
	 i5nBiuMlfuzemYQF4KWE+q1qsNKZG45L7bkr5ulnX7WgK8KAmo6Y13CmOAbf8iqBs3Cf1
	 pjRUeqTnQYfLJZFNKy3eskfkNO8kdX1bP/I2G+tCvk7Q9jPDt8wZmy2MeYFg7CmVMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SAO5TZ1reLNhFgnfIoxhbparHY/QCeYnqDKa3915zN4=;
	b=vvwm/HwtJT4cv+yZ+/HdZozQi2864Yh/CMRTCxB6cFiulRg5OT7BzXEmyoRvxG7Zxtw8
	 OhP8fYmKvo/E4Oh9WZxtfL0CSo+vAntvGjODCzt//NIQt8qHxQZ8iXuKObOcCRRRsP6LI
	 Eb9/H/PDFzR7ezhblCQysWvHw4okKtW6oY6UMXFK6cqTXjB2Wb//tzhg2zx6IhGI9Ki8u
	 N/IiqLUYJNT9ZUy5IgnEo2CXwl8fl7zkcTnhuCea+pn91NlaT/P1EqxDrQOol3ZqYTzil
	 lzbxMSH8S5tcI3C1dYtaqC8W5ooTC2jmMgKRs0Yg/uVy2oorR5N5nLBT2pvwUGvo7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flEqiW+V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78881606A33D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flEqiW+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22F481F01566;
	Thu, 17 Dec 2026 02:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474963;
	bh=SAO5TZ1reLNhFgnfIoxhbparHY/QCeYnqDKa3915zN4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=flEqiW+VCf7tnWKXMC9Y4QZBXh5ksttfatEgzuuBFN8APo0T19jihtNWeO8F9rO/R
	 wAlz5c9ZjdEmACFJD9pcRuFqF4xdKlGrZg1tfudZx73eGbSBp/AO44XfL4sfgDfqlw
	 /MCcmhuFWY4HiQ88KtW90Y1QwOCee6RX/PzseDmt6i3R09aUGw4k8kH98GQMUJYzY4
	 cW27Z1A1h/qxOy3SNqDap1/SPE2S9qaFmvjWM4qK4ClQU6KVZYecBVD4bxkAfdzcJa
	 b4ECFyBZyswl41xgA6YrH6FnC1LoYSes0NAXKLU42l4Rl0HlxXjHNyUvPgThWWLJJ3
	 shYONZVTHq88w==
Date: Thu, 17 Dec 2026 03:36:00 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayNKiuuuRhkOmO7n@devuan>
References: <awridPbVNlDH3IXo@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="4gdq4s73nmla6pgi"
Content-Disposition: inline
In-Reply-To: <awridPbVNlDH3IXo@meinfjell.helgefjelltest.de>


--4gdq4s73nmla6pgi
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayNKiuuuRhkOmO7n@devuan>
References: <awridPbVNlDH3IXo@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridPbVNlDH3IXo@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:24+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    register_printf_type() =E2=86=92 I<register_printf_type>()

Fixed; thanks!

>=20
> "register_printf_type()"
>=20

--=20
<https://www.alejandro-colomar.es>

--4gdq4s73nmla6pgi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjSo8ACgkQ64mZXMKQ
wqnMThAApzhBFUGec9GWcuhb3xN2nDycdn4qFFhPkmwsPMoor47G9HxfBLNj3xJ6
EGeUV8Zc8LiFkAI63iQnGJwkqpq0O2nHi+LokfeBs/bJdMgFbWIHzyiJuggcyLRf
mb8Dy9FjPG3wEdDnEcv+z8JiQdxFEF0LT/CFubJqD/17GijD1It/n1doECpUF4w/
n0okvIwHJMSfZ2Nz7Jnfd0YkkI5BdTw84uu29Hi2c2an442zxFScgNbi9aqRhWHi
OPseJg8GpTWqkSaOUzuZivIuZIWfmBFZ03qdHdkieyyv8xQ7JubC1gPNNg8BiUbr
PxzstuuvF0beSWPBoloapXCFTZqwV7VGCBjk8TMsmnzMyLL8DFkK81nuOWCsNAeW
84w9EvrO3QlhtTJDVrazuc061x7RbcqEgvjqtFOg5PsA/gZUa2ZA4z3Mlm4FgGah
T0BoBjDCyTGpK8CzJBCtW0XtfScx+VVRZhcNXma8nc1Yl9Ea1IOvUwtrAuQZAApo
VUaTpFDdpcVqlW6G0ZoQdNknY2CeaOWAjS/S4YMvZhk2tN119wPYa0F0EnAKSkFJ
YUHDycZrs95Ch6HzT/dapCRquBAo0JDCqRXHVAu0bPnarrv+ETgmoiy6rXq4tdLo
QbIjmZILyLY+KiYR48rVpRUFWBRMtikgb1GkIqUQVwm9LoS0a3E=
=WJoH
-----END PGP SIGNATURE-----

--4gdq4s73nmla6pgi--
