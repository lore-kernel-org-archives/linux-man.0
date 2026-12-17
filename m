Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474838;
	b=bvfTbXivaAcpl/jNDmIB4b/UZbfn8ST6Lom2cO0uWmwFnjLiMnBCRo7MNXm/JEJorv94
	 hwdlVE98+DPMFDQfZqcBAsloeaT2kbQsdBS6lpB0yoAJsWVIlZi03DEV/RWSticqglB7b
	 t7GOBzU7us/y5LPpw063mEfGIUTUosaU1FCvOOnZNiqlqFDAC2jipZgf98oT2rZ8R5hmj
	 R9veI5ukX3jm+ZiUh+xcc0Z8efh/dFda9L8kcoIauL9sGxzSN3Q5OPod6VMH8reN9Nu3Y
	 G+qI442YlSc7k1fZ6dSGOgOH2BUj9MwNuTZ/SLfWoSWWdOcrybYKt7RRv6uxcJpHZxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xt5XsJsyZX4pf0I6uHv0bPvQpQiD7hTBAq0u5t+A18w=;
	b=PlFjyfa8dTsbGNMO5yeJHD44TPtDp2fQHnx3cVUY9/bN3t8x9pBA+b65ND5yk0VRpTYQ
	 RgfnnPOekNLOL+IydCxgLjbp7ULI2QJ0vQBIiQlaOEn+xagxhpeDrubE/gMRGEQ33BM8Y
	 Go5Dfp7jQHtMJuAf/hpP/gEXzn12li5VSN7FH6J76RSQmB7pnfZQPpOxCh0fwWnxP7Qs5
	 n/B/WTcY2mXOIzwUY+vLE+c+98KgjOUfAf663k4uyS+2ib1YOXOlKUskSFE0aJ3uLp8m6
	 d73WNkLR45jIjfL2CmT9vgs0WFnB+7FfSfzoWEfCWB/sWsii0jOplXMnNXGiJZYckXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itYO7uNO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59726606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itYO7uNO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 373E81F01567;
	Thu, 17 Dec 2026 02:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474838;
	bh=Xt5XsJsyZX4pf0I6uHv0bPvQpQiD7hTBAq0u5t+A18w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=itYO7uNO2pS25QsD8T7fRk1PPJsMSyYckBF5hrUUMz5rLFRidc63vbFRVXn2inIqB
	 EwFGvb6yGizg7pkVGiZxAMcRHj1JACQ7mTbB3BcWYQj6rnOfnxxWwgNGe6mDTdvefJ
	 mHvnfIlfwLGLtOMwuMt2FwHTpS5NynJO9dMB7o/lHm8/KEQaU8j9VF3xMa1KmfJ83O
	 akTJb+4bX70CqfDo9mTPqiKYTVIPY6cPIzqk2/ATZqbLAJvcERR0Y6Kxeg1SW4OwrQ
	 SDT+Z81fJItvTbkKQf8YKjIqgQkmOy28MdAD6+tM6duG8v4qefFlyAi1yRqqvVQKZ5
	 lsnl2pkRZzywg==
Date: Thu, 17 Dec 2026 03:33:55 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.3
Message-ID: <ayNKDGZTp7oF0Rw7@devuan>
References: <awridIEDwo65yATB@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="jmtssld527xxdunh"
Content-Disposition: inline
In-Reply-To: <awridIEDwo65yATB@meinfjell.helgefjelltest.de>


--jmtssld527xxdunh
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.3
Message-ID: <ayNKDGZTp7oF0Rw7@devuan>
References: <awridIEDwo65yATB@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridIEDwo65yATB@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:24+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    vdprintf, =E2=86=92 vdprintf

Fixed; thanks!

>=20
> "printf, fprintf, dprintf, vprintf, vfprintf, vdprintf, - formatted outpu=
t "
> "conversion"
>=20

--=20
<https://www.alejandro-colomar.es>

--jmtssld527xxdunh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjShIACgkQ64mZXMKQ
wql77A/+NS6wA2CaLoBn1zxiP0YEOv+zpJBph8IWqAAeZ8ViLfJi/nlK17a1SNU6
bhzBbpFuZL8KsLDuKoil/pNn/Prw11nT/Jto7GZjjTy7J1n8UL1ytGLbgnWZ3IG/
P8rnG6Qgz5y3QJiKGJMPW8oi7kFMWAsAgylrRoRuUX/cPMOwLdvMslDvGa3u0Uxt
ruminu6rYbWLZfraHU9fID5Kh5IPM8NZh9L2h1RZ6GZR6zTqlmxY9+0ojPSZDmrV
O0bB41iQ9x2ZnLnWmEzCDAY2xS7XSxCaJHrsC3iWqgIY4Wq6sHRzSvUFQN2KSIit
MCEZKhDulLOJRVyFCeB+Lh7Tgo1pAWsEjyXPXoqr79yNUFRJbSDajBQSd930MCTL
TUp93AYKIbl9CCnF/EPJnST8lejuTfVpTiy67voKHsFBMmikqf0w7XXwodgodx1T
n9DCK8XltR6zHeX69C7NKGoSIF024a6xpnkpvBbtgXpagpGHwX6P1jkUyp+sfvxX
JV6R6eGEIKYSOEETx+EM1gYTZFQXvtuu/j3Q18CyUEkPM2IATgdYau5KmfJ4ILvt
SSk2t47tCpKkwSM/FTrzYr3E93kr5KxDPXnSsN3+Nnxme4Hfmg5juVv92IEaVyRF
ZqsYzxEtynYC3G3qHqL++xEp8YWf7bcV4eXZIrfBMz0JFI/hF2M=
=DZSz
-----END PGP SIGNATURE-----

--jmtssld527xxdunh--
