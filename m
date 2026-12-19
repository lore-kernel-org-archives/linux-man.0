Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713026;
	b=uEsBjl5EQt792jryJf82KBea0ZZjX7RpF6FjMC3S6bmxIlS5fxAFUf6Fz2YGmiEG5eCA
	 d15/39YcaLe+AhJUIgIm2rolTCEtrkyiqPNiy5qUbq8yc1DTRqRdrzv/bWxYH2sqLcxT8
	 tYS9vt7nkB4ysOOhh2nAlFT8cQuDfEARdFkvxoo0MgqVRRyJrD6t8zkoKzaDNRrWwA9DI
	 ztaIYr7KuDGmtsuleKBH1NvB/01uqI4g19mGQnA4XnuQv5D/20h/u4F0qWdG+MfU5yhmd
	 fxwngqX/BCWdWQeIUjWHpFC+/rbP9ac3bNX/WsairVMBocQDEgviTVu3qL5ETRKHqMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713026;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ukliLazy9sUFzCYJf7zFCrQ8deWjbGN5/Mw9GnOPFIc=;
	b=A0HPef+9MIoodi5dqjCUlvWn/V5iSsRPGNhCN/naQQcDWnoc+eGstGC0/nY+QkcFKD3n
	 K3M03Syjp52s+wEQpfSU/7m30mSD0ZDObz4A97i3WYS3ZPeX8m+z91FrDTq71NGXXwaG0
	 kmb1OtAc9sUipFbKoyAaJee8sFJjQB/idk5P22i/BWQdFHT9aRFLkhUqqkvR1eiza4jgK
	 MDJVyxlf6zxe7CPCl/2uApmQl79OiJede4cVs8Az8RHe3lS6Vls/UAX/Dq2kyvJQcyYQt
	 ENZ+xRrSH9poX5RaRtv9Dqbjx19/eCHLpLaqOLv7QEPljv25w493E7Xn2rZhWUr2lBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PHnJJF/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA65606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHnJJF/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15B8F1F000D9;
	Sat, 19 Dec 2026 20:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713026;
	bh=ukliLazy9sUFzCYJf7zFCrQ8deWjbGN5/Mw9GnOPFIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PHnJJF/lkO5GPuCYWbUwhPI4W62g0kujWDcQa5qVBod8aGXKafNVCJSf0CzpzJDzb
	 B5ZI52o76RrXI+xSd7fK3uv9kEV/eOEC0907rbk+cWV0KWKIt6tK0OVcFVKXvyt6cY
	 ToymLnSaN7GBA0SF5SYlMCyiSsar8gwP8T9UnSE3N3DPJuxmKbWWIPxryYrmmsZ2Jj
	 +k5D6HiMpYun0oI9yuzh/FSJyzn3ZpZcXfqgEWjctm3N8kzGppLaoS/6uzsweNee8Z
	 zG8kFQKxbrIrJVWpOdbF1+S/J1Ghcawp5uSO7N6Mtug7W9J0nsKLAI++VJwzv2dt+N
	 5MATbsJbN0+Lg==
Date: Sat, 19 Dec 2026 21:43:43 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page io_destroy.2
Message-ID: <aybsZh9oTRFk4q3D@devuan>
References: <awricoQ0CNARgIaP@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="cfexpenuabk4jjeh"
Content-Disposition: inline
In-Reply-To: <awricoQ0CNARgIaP@meinfjell.helgefjelltest.de>


--cfexpenuabk4jjeh
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page io_destroy.2
Message-ID: <aybsZh9oTRFk4q3D@devuan>
References: <awricoQ0CNARgIaP@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricoQ0CNARgIaP@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:22+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    In the synopsis the parameter is "ctx_idp", here the =E2=80=9Cp=
=E2=80=9C got missing.

I can't find this bug in this page.


Cheers,
Alex

>=20
> "The B<io_destroy>()  system call will attempt to cancel all outstanding "
> "asynchronous I/O operations against I<ctx_id>, will block on the complet=
ion "
> "of all operations that could not be canceled, and will destroy the I<ctx=
_id>."
>=20

--=20
<https://www.alejandro-colomar.es>

--cfexpenuabk4jjeh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm7H4ACgkQ64mZXMKQ
wqm6/xAAuXEPcPznZ5wEJPhFS6RiuDEIDjG4ewTPthSPJa9Qwkmbgalnln+8ycS7
iHvPn6dVmjQ9EPG1lxAha0A3vigjcCakW6epl6kNHzPWwaeLtaHED3fNZtAowq0R
h8L6R+UzXTCdztg7ho4Y2o3vA7H/W+qPPBK5m2XaJCghOhRycBKt4BSgdtruDnk3
AhteFt6advkNzs7ltZJt6sMKlgx5/zvHh2tYJY1rc+6h95cMcfFY7xbKNTHjr0cr
f7dNCaRpoenBUwgPtbVIBqKQnNb4FLKCQ6Ew4Fr+5fUByjp1mh5gcs0b8BC9RAL0
/yeOWQv/XG7rwtOx/Rul3j8N1/gsJka8DwXwWt3/1MRTDdVHS2uLGN5bJGYXiKvo
ug7ZA9ieBuPCYR+HUpRyG8LlzWKeh23LPR+nSEjur9TElPAcDJDebp1Ceev1d0+y
qTmMH2ayFFGHy1GPLFCm0BG8UBcRI2LloA9Ts7Fxp8lykk4hvaj+bXZrdVgNQoeu
C8WZdYeGgAS8jDrerecGvfrKU0T38JxMDUlQVogoYddBWszdTRFsHJnv05syHO0O
oj9OiKRjEVCayPxMfHHFDf297XNODJh6uXwEr1zK1rxds1OlGW3f6Ib82i8ACkpc
c7uzFxZcDT5xtRDsUosmPnk7BDFhdY9x6mZ+yqgnmVqMeyWHEZ0=
=h4EZ
-----END PGP SIGNATURE-----

--cfexpenuabk4jjeh--
