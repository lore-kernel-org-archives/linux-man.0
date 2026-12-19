Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702732;
	b=tFXG7q49x88UBANiliy/HRjcbEmoWuM/201WvCvrSf041HVZnLLa8CNdgepGzukdNyVh
	 qKj0Hq0MH4g8Q8whQbXWtUbvlnZbIB7uzlojV/J1nxsWylvlRA7825qbNy4THj3no3Bdb
	 l4lSocj97UPowUG249PfTOlCSMm6eX92mZ0Tl8vyEeCwyCk2cJ1ND9vfdxNA8DJEQwy4l
	 qG2+ov3G4f+0ZwYVCIQz8aPZn5yYHw67coIH8YGxSRK4pRfHvg8gbmPUt+0CEUv3/4ZzX
	 xQ1hKimPZSibTFbx83URX+bU3WukgIrAHqjS6JJgGing84DmeqobrgFqIBuxyRwKoeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702732;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=68FQJZpHmST3UB91N952P+LW5A2UWSgKllcltzgClTo=;
	b=tJ0R4lZhWQxY9/GmICWzVsO4wOchq8ZCj8hC0nAWSXtJonCJTkifpfLfnVOIBJkG9JWa
	 Q9y1TL8OxTeHdJEZpxJ76uwrt8Xns9aGVHPKDUIOMEkvqhom2pFT1Nr1D1zHaSik12rYO
	 TqUVyxUsRxZpxmH74uctD+LSDgeTgazMRh2LOyczbo6IX3WmZYCgp8SIydFY7tlB+vwzq
	 j5HskMc2d1Bx3c56vazBGeIti2NxX4V3PtHEgBTr3iIN4MnnmcS+PeNbK5RYft8qRww87
	 kB6/tdwDENZ8NQmkR63eoMg7KWi769Sm/Fd5CWNVbSjaHIZ12L80oKry52isL1lQ7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBjK6MIk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A6A606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 17:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBjK6MIk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23F881F000DB;
	Sat, 19 Dec 2026 17:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702732;
	bh=68FQJZpHmST3UB91N952P+LW5A2UWSgKllcltzgClTo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UBjK6MIk1pwkccmMRL/VZbNZHq0YjLkktCjXPm2BFqXRuejtTDaCOkwU9tldwlmpx
	 RVWZ8AwGxZJx5ippk4QsXEjaitc+FZttXDL5zNHJo5W9SnwdpoNSwYXzVpM3qZl7h7
	 Ce6w3bvHU27LGihjAHmu+3+IDU0p0l1KspuHYQFdhKpKbxFxwPG6W3FSlF76ONYrwd
	 idT8DcGZGN7yHMbHczGZE6yfaDor/J8YHm0CzikjIVtlG02TXrXRKPQR3A13dfPkRR
	 EbQlbB2/TyBbPR1U3regTtEZ4ZUphlyKqSq3zv+3OKlsT4V++LsBAlS2P6abWog+3s
	 gtMK6qDWjabRw==
Date: Sat, 19 Dec 2026 18:52:08 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page feature_test_macros.7
Message-ID: <aybEKUoDhzo_2Pj5@devuan>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="gfzml2fjmow6ry2m"
Content-Disposition: inline
In-Reply-To: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>


--gfzml2fjmow6ry2m
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page feature_test_macros.7
Message-ID: <aybEKUoDhzo_2Pj5@devuan>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:21+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    I<-D_POSIX_C_SOURCE=3D1> =E2=86=92 B<-D_POSIX_C_SOURCE=3D1>
>=20
> "Equivalent to I<-D_POSIX_C_SOURCE=3D1>."

Snippets of code are formatted in italics.  This is correct.


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--gfzml2fjmow6ry2m
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsmxEIACgkQ64mZXMKQ
wql2NQ/+J/HkS99dArFX14fvJVGGv4iZQd46r/3wAUDCyP6FIR2ckYZFzsh3zTFx
arJsSrhUtMQgsxFUUAtuxWyfZb+bIDl1FpJTCRsYvTR9En8zVi3u1fFeVxdYABEM
nmjzkkbLx9X8aXFimj6kqX8VVCp/xoZHilHUzuUolZdY2CNxJQerEa6KYluP2Vk9
+D1lL2npS65kj1IavommDQM50Hp9oHrcsEkzWUjquDPEg9lCOWISCL1r+B3e8K+b
x05qR/b+7IrVeTop099S/uq+2K865bxLJiSRGhP9DhX+kSmbuCBqUm6ujXaD1HiB
qNXu4Yi5zRHaOyB2b4mQ+u3iLDAAHxR+4hPRbswzEWNrKGrM1cdZifz5hkm5h8Vf
jo3EIEze4Z0k1QxmkdPEJ9vmYq4H3m0u67yFHz1aq3q2yjwK/sVtOhx/UqKjf1Z6
qPPuztyILz1UFO30FlwnMHJ7y+o6G4LFOdKiYZWupQeLHHDDLzinW8N8tG8VZ6Ls
IgOzV8n5HniNN2q/hxTL+Txj69B+kYS14YuYKcaQl2fVJeyx93UH/BBeFcmJgXM/
qoVpUhiiD1KAoya/VVT9aAivn3RroqO4lqrvb6S4XrFu5mi0O9rBC8EpjFlplsxv
tA+uHUGMg38ukUIfWGJQwj02HffZ/XRYzRxFVAF82ge1EHQTjK4=
=MyOT
-----END PGP SIGNATURE-----

--gfzml2fjmow6ry2m--
