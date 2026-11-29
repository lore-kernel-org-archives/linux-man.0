Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951338;
	b=ku+uluUxjrx2L1F+lWP9oFmBeC36cmfmWvXI1grjmh0Mrb7KGYwCKWsmT1c1wWpBeogv
	 nO+/LB+Ao1CPI72+BF0N4s4VhkXKil+BVyjOGpa+pz/6ZBCo/b3Y3h7V4zlII1Oy/GAU8
	 wpBx9AVMBF93ddY80zc7liEk4fExcJp7qfnj4b+Bbvs7eWeDp6ox6UfF6g846Bj8DlK67
	 KfpYx/fTluMOEWHCNFZVF2u++fw9k/uN/JgPLcs3PTmo792v2qpVLIcMDXCGLueMTpHjo
	 ntJZmzWVNkbDsuMkbrsCcfZKnT8Tt2UEyKLNpMbm0UY69fwzEoqwdUOEGPji/LbC94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951338;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uQ/HrDKek/tJRzBbyuIOZmqEx/AJd0Qdahk+e3fS0lg=;
	b=NimSbtV/7IMPXjQjYq/OmXqmHT+Bz8A1CCogJHY76krJptCX0X+resAHG9JaF79YoyK3
	 c5AFKoE9MYkojMxonJRAycqJUB7t2wFQZibpJ08lKqA/jJ4tR+eGsxxCh89K3fiTwGR7d
	 VMUDVebOxY6owlnQKJmAqDky5MxUWtxZt/qThlVnuz8hYF0/x+yxOKIKLA9FuGJbbPz4O
	 MO6TJtKBYYUzZIuWFNM4BJz3/s3Wc7GFW59bmDEhAm1eK3OuACo+I0z0+EmLwuybX/7+S
	 gT7sP4gpCA2VxxWx6omdE/BUSbhTC3IbDJecRdGQKLCsyQj2nLaLLUqmSGRHNZbzqfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WM8W2shk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A57D606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WM8W2shk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439F31F00898;
	Sun, 29 Nov 2026 11:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795951338;
	bh=uQ/HrDKek/tJRzBbyuIOZmqEx/AJd0Qdahk+e3fS0lg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WM8W2shkfEClYj8Iin2Avq08zTIK2iX99IQumdUlP3RsNJTAbtEsyCnuRJyhvIXwH
	 rZfgm6akFLP5UKzYQBuZG/2y9b30lAlfQeKSx3lL4eTx/f8MJ8O/N6YoJIu+kpcOm/
	 YKXXI4yOaGq/iN4k1JExLEMwLn6HLSkiXko+gGI7vewWudP1zncrKeiXyCFAnQO6Ni
	 +YnnQCGbA6P+Av7EMVBfnyaCqqjehM/OKGdreO53rNa9zqf8eRTsQEss8a2ZZCkdEv
	 HxDDKazSNJzqHNT7v3s7SKj7sSUnW8us21Opqcxj1ZL459mra18RwSUpwqyRLUVkaF
	 gav3kn6dJgnoQ==
Date: Sun, 29 Nov 2026 12:22:14 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page wmempcpy.3
Message-ID: <awwK1iUQhTImLjpv@devuan>
References: <awrieVkx3nCtPyaM@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="ovmq46ykvqlzgwa2"
Content-Disposition: inline
In-Reply-To: <awrieVkx3nCtPyaM@meinfjell.helgefjelltest.de>


--ovmq46ykvqlzgwa2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page wmempcpy.3
Message-ID: <awwK1iUQhTImLjpv@devuan>
References: <awrieVkx3nCtPyaM@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieVkx3nCtPyaM@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:29+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    The =E2=86=92 The function

Thanks; fixed.


Cheers,
Alex

>=20
> "The B<wmempcpy>()  is the wide-character equivalent of B<mempcpy>(3)."
>=20

--=20
<https://www.alejandro-colomar.es>

--ovmq46ykvqlzgwa2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMCuYACgkQ64mZXMKQ
wqnWTw//Vjkd2Jkiekh+qgoSH/z5shKfNHm1K6O6h8gUpK+A6FS0PMJ9voBWz6Hh
eNp+NhzONGmYTmZbGyQeJzhy0vSzboWsfzOTDFyps1lbJ5zqougNcCn4/B1ZtSPF
y07gGhAROIaOGrLRAgshB06iB4GQ52TEj5owTZo0kCpNJ4RjJsnW3AuuzaDUJyeC
zskhyC/U9q8nWm0N0m8rTGLIgJJsQWsDXy8MysAws4pziFdEJq66yBcVUIz2gNoI
dG0JfpNTNMZ/Z7pkiiXhq4KrzHF7LRdXpNcHPHSc8705nK80E19CySVMYOvILGA1
OMLupoyNH/bjQEM/4UF/2gb6rKdfPqGz+ustJJSbmMaqOIEWjNqB3PJ5wwfsfvwv
6gsjWtWotH2jaYMXtyyc4W/3RkHPec2vbNM8enoJwety41JqhpxyIxmPWPEY1AkW
bu7jjP8GuY8kUOFxZ/PQZMOuH0wFDHjcH5HaAiajulYS9UPZonLg3HqD4zfEAVlU
u4LXVzWjYlF1a89ZrOlYOcIXlbuLua80Elnhi72khLUuq8qDG3e4h3vHLbJRdA2Z
RoqZLzOgom4UB5EQuclHIKUHOtbPiV5p+wldFNtzmMxAoe4c1DxLKALmyFOKz7uZ
fjnKTJ9WpdWs5EIT96pfXjZWTRPDDIUB8VgjKxz/ObzhfKFw7pk=
=uuDR
-----END PGP SIGNATURE-----

--ovmq46ykvqlzgwa2--
