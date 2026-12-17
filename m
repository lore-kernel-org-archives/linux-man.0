Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474688;
	b=buWuiKahhkzFmio8NaMdaWiRZNmpd1hxkGDcIGvOLlq9vnSXFsV3CP0Js14BjN8lOaFX
	 MWX7i8SxD7LI0KPsqfNVao+733iKHUtyU28vqHzMaWXkvEMTyXYuTpkI+rrfr45VEuGEY
	 CLV/i+h51qphFNWhq6HRv4WT/klKRVLZpywpQAINTywirvS6TqNxCPaLkdw/OFy+1M53s
	 PEQKShwrn9u9Vm9MDYz1u8ca1dKyO4YMeTFL2AuORnQ5HQ2fyabeezuZ199RlqAYHyiWX
	 442yL94BIoPTEEaMl+UhIMlY4+uC04Whs1kzLvQCyuTyyi7sRJYxI9p3ih6x8r+8nsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474688;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4feZ7VUnvKB+u36Xo20Yp8f63sD/UsbIURC7l7OU0Y4=;
	b=Wt+hq6e+kTbrM4QM33Cowe8nIYYe3WDJpdLDwKBE7/FDoybU7UFpDIipByZksZBGAueh
	 5iokLCrUUeOJiDl82GI2TWX/pYm+SJteT4MelW4i2OEZOLmozjWfnYD2WSKHjEUAJSNn2
	 n8WfCTCXwhvR1l9JjTKeaiPxjBHyw/uO0WIaqP20N1QFzrIbiE+rvNIBnivT7V396QXuU
	 aV4RlqJeUH3L4rOvsltdow9miGrVTyYy/N7zlak/94HS0G9LIQeU62tlqGYtBeYsswaHA
	 jDERBLafYx7KGdio2iKZRsNfwIYBKb7T1EHlMbubmHdYMzAFIRSYdL4fR+QE1x8yKGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bE9lIAUW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CBF606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bE9lIAUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D48B1F00936;
	Thu, 17 Dec 2026 02:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474687;
	bh=4feZ7VUnvKB+u36Xo20Yp8f63sD/UsbIURC7l7OU0Y4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bE9lIAUWjA3B5ULSCv0Z6FWv8sLE4d9JDVOoeSuXI7sOmxMQX4fAeZR3J5YdMrZZ0
	 jSoyyGukkAWWF6czBn4HuDFnzzutTCqOOmj4SVEnCmiU2O5oEocQMCKFtlQ/GmIXm0
	 MDnBCSkIyAhy96tN3o16bAGKuHifMfVC/j/NPYgjH+WE3tixuxnvWH5AePzLuzW9Du
	 JjOfEWTWB7PYrjBEhK0HBxvTC1Zt4OokdFUFOG0A9BldL6qy6YccGKXRWmUbtPkffX
	 zCY2464VLshqa9I6uvtZdK0Kx/coEN0jP5KNRHJ6JWxMQu3QJh3c/gywTNY8GoDOna
	 Bgr6uNF45SVDQ==
Date: Thu, 17 Dec 2026 03:31:24 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_RISCV_SET_ICACHE_FLUSH_CTX.2const
Message-ID: <ayNJdkOx6jn-SN8t@devuan>
References: <awridWM8KwaHmSgU@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="jquespcu3i6qj6po"
Content-Disposition: inline
In-Reply-To: <awridWM8KwaHmSgU@meinfjell.helgefjelltest.de>


--jquespcu3i6qj6po
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_RISCV_SET_ICACHE_FLUSH_CTX.2const
Message-ID: <ayNJdkOx6jn-SN8t@devuan>
References: <awridWM8KwaHmSgU@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridWM8KwaHmSgU@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:25+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    cmodx.c =E2=86=92 I<cmodx.c>

Fixed; thanks!

>=20
> "Program source: cmodx.c"
>=20

--=20
<https://www.alejandro-colomar.es>

--jquespcu3i6qj6po
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjSXwACgkQ64mZXMKQ
wqnsLBAAmVerepQUJLJRmS6doFXyqUhYOnkIWYoZLZaqOoPlvzPUtHMCrQEzCm3H
bpiUgN6dYBxDILfgJPkhuA7xBH/cxnMQkLwToCOdQk1khKPpQdc5js0FCEv+2DT6
WAT+gm5l6xcLXQYP5m0TW09679yYSrOohS1FZuDWhL/pY9nZ294VeCkHu3HfS+1k
ATcWgkGse8KlY+fxCoGRGr83DYVzFhbEIbXYZXHsivBQ3+9NzD2ZT5Kf/hmJCiqC
a7O35dcHW4FEEGDEAAUlEysVHr++11KwhI3egxKRumoCN+QSFH00hfE90HEMe0OJ
OqMSDJwYTC1y7lGDqiFq1U7TU0g4It2IAq9Lgr7ZPRT7DX2AUyHdnEpqckulKSTB
wNvtC0dkzIIgPmnv5X3A24VyWilOr8Xg6yarlFjkzoZfmGPE6o6XPoWQ2pH5xYJP
Oyh+ul5bsr/NEPUF5QxBU9DPXtL6y9bOYrou5HTc/ZOIy+p8AQGQGS543XSxchEi
KF7d3knxu/ULn7w7g8i8bJwPp0uF2MLQMurwTH3X3K5ZnN1WHtJ1j/HHnV+INHyx
DrcdNLP0q906ta3JLS6V1QwAF/059e3duukOvhQSWk6WKzL5RA7/HV+zP1E7M9Go
/7PNfVrZvbI41ofwe5Bo/kZnY8DLP0aajXy1SB3UrlDuKVO4fnc=
=/ogK
-----END PGP SIGNATURE-----

--jquespcu3i6qj6po--
