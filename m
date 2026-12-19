Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713083;
	b=n+tDDhIBR7dLehrQRiDXUfkQIP6u7CVZ52oTOUe/kil8pOZh1EkXSVDyr6kJ39iXelhM
	 +7WqKneQq8SukyWA5DJK1JtzDFDKyolRhZ0cMP8ZXMXg4j1IhtzPLkVwX4Qq0ChLhYobE
	 HD6gWGVSRyL/Dm2tbsdxKU5bHmcrUwssUOeI6A2azRlkklwdgZe6DJJsv02KMzDluyaw7
	 6KZmtslfi1fGBzarx8NjOt/1LLYJUzdjSY64MRz3HrDr6HezGGwrSBSuzAC/JaZDVP2Xt
	 K9ilhIa1ph9JCkXa6Q45bODhaaDyloHsFbSaeWN5Lz1RgGyxVvD8naDkw2mxh8xC5Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713083;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oTtlztA2fay7LnVpRwWAbHCIJbkBJ+QFKVW01AQPwwM=;
	b=vNGNr4MARzzYAzx6KT7LeOTCruZdIcmqjYfSIN1RlXwzGKohRP4VHOH2EsWiLj7EaTyZ
	 z2m+1pWSpQQGWOIGqiuQI8zaLzQTIxtwbAYcPGJONzoO+KpTWpdPOl8qR2GRh7HkjqKs0
	 qtQOk4NNOiYUIDDyvOTBLw05edDWMy6fzm4C6d3ZHtyiSpjikD/PP6K0mKxH/T0R/wLP1
	 2ftxAsxnGryPp1WoKcM1j2Kab/QfO3Atay7kqMxFaQfF1TgmtYjAlwOG+TCOXmv+cqlzn
	 A3Wbp3LodqDAtwsoMYBSbkMRcvBzlD4QbDGJB0KQqaVAM2y3gPld68M384XFdXzDWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyIg5K2N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF16E606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyIg5K2N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CA0E1F000D9;
	Sat, 19 Dec 2026 20:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713083;
	bh=oTtlztA2fay7LnVpRwWAbHCIJbkBJ+QFKVW01AQPwwM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TyIg5K2N2d4tm+xkXUSEckSrilI5GoDlCxWWEUlan++WmV9RCvyDpoCmuf53UAB23
	 YlnMQ4bpQA2mWQB3yfzysCr0w0EvKyhPZpNuyOp4ODhyRHg7jupEcozb6tSQYZxIsx
	 ewdAihH9FfjwwO8x9nz4GqG19vxKGL5j9d/7HoQOt5Ibyr86nPIsYH7/gBewHdD8Dx
	 xfJzFwQ/BIhBnxHuFXlLk5QXDV2K1C0hsLFPD9+NXkJzbLcH5i119MlcgPiTRmS5LN
	 miOctWlwroSrPG5JOiv6VdWJkpkNjUXwVRJn/nMZiC0ftzKyKw1xIEqBhlurLZbPIT
	 k9cCL3ZQCOWAw==
Date: Sat, 19 Dec 2026 21:44:40 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ioctl.2
Message-ID: <aybskviQe4h8C67k@devuan>
References: <awricgySZlF2xZal@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="j2ml4mp7vlmufn2j"
Content-Disposition: inline
In-Reply-To: <awricgySZlF2xZal@meinfjell.helgefjelltest.de>


--j2ml4mp7vlmufn2j
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ioctl.2
Message-ID: <aybskviQe4h8C67k@devuan>
References: <awricgySZlF2xZal@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricgySZlF2xZal@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:22+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    What is fildes?

Fixed already in
499c8056a2a3 (2025-08-24; "man2/: Use the common name 'fd' instead of 'fild=
es'").


Cheers,
Alex

>=20
> "B<ioctl(int >I<fildes>B<, int >I<op>B<, struct sgttyb *>I<argp>B<);>\n"
>=20

--=20
<https://www.alejandro-colomar.es>

--j2ml4mp7vlmufn2j
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm7LgACgkQ64mZXMKQ
wqnKcQ/9GBE5ksRRosfN5LEncIYUzQeitfiEU0rMDdcbto3vBcT92yTg5KT3Mc42
oUO5kfHFA3n5CMUt9H4ENvP4Lku1V/iO+t0RO/kJdwCoJ3afdj+Ign2aI64Qnffq
npynlHBVu9plR9qOpZF/Gua9QduNW/3epv4Sxz0HViD7OpAtHtj/cZ601CCuox16
ItnkFA4WglaPKbBurcv7PhwyFt4CFMt4tjJNCd8Cr7r3vKtfJphIfgbtO7PlX1nT
23o7oK+lAhfl8HN3wS0YbtTc4pp8rjeXILAEPKtdtMyyBA2Xxu8m6XRE2hIIZxO1
P4ENd1d6psYQ/fS+VXCI4Df7KiWyQENyVZgYUMTbbXEvLRnyuWvNTh0txXBA7mcs
EFdsPJP9iC3TuicRNF0omnWwtM0+Bpdvp0kbeFDdPjnyMP0LwbgxSTis7gQPzVzQ
winZd5Q+u4s+CwnDL1PjybDouNBvOLEJb/5oANGo7UgZpn6ISYIw4a4FEs8rZfqu
tgHktUzKWVeq2pQeX8qbfpIHLMoxVwEdqObgvcuWehQX4ksquO+8J+LKisjubqF7
SfCtzAecf/8TUCD9Es5OiBd8EyFcAXgK/8/H+itllM44yhHjOLZ4nW1lWO0TYtsD
oLxHywNZeYqLUVdVust2H8+78XYqkBxqQFB4q0P+747Cjsd6Q9A=
=YlQj
-----END PGP SIGNATURE-----

--j2ml4mp7vlmufn2j--
