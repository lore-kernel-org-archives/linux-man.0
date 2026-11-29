Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955020;
	b=L5AVPe8aodDfqs/k2kV+j2EGwva6MGVgD5rd1XIkDAC40ZLpWoZGbZRThakElcxxpTg8
	 JHSCLC8MkJWaUNnJliyOPTngNyFH67/sr7mZ9V+tAjaLxth7/ia59L4GKfZQrU1j3wGU2
	 OwMWC8PeEcnEbGQUK8vQD4DE8NiNF3P/U6H+i2VxAVThyUoUU0v4ilHGCFdGKfjS6CQ07
	 dN2h4+81DjehtqpwvJdHJeK0Pf9/ce7Zvbq9a5EUcBlg+kH4K4yCzE0TUhm3P/eDYMfNA
	 qXojW1HyQRjb0y/zqWty7v0WeglAPP6AT2rU3VX3sBltAGdcJ1ceezZUHebkHFXXTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955020;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Mime-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Public-Key-URL:
	 X-homepage;
	bh=Yzy3bd1DJndbsOQ+ZfkDSzpwPXk+CANSD4d485JU9JA=;
	b=iESkbcDTFSiVcCs9TuvooiMYtORHC7njMGZLm5Z0i3giA2RqzfJxC+ladF9qbHtzP8WJ
	 mV1ek1HVUFaHNm2fiK+0PEz5HFeQdvH1Xdde0Oa8pgw2wyW2pMh3LqBdKmToMfG8uWqVF
	 3Y7VMz0LKCBE+TQBt+fyOBgHIWMboJtBCmtI67LRizpINAFQwp4J0/X55rLzljCJUnHSZ
	 U6hqLzjdcg79woiDETZMkuRtF3MMgBx72YvVedkRIy83sIzw5HjhWxDo21BY6qqYUR2Fj
	 Hejs3GsAkIyAsCkksyb85dvE2xyuk9jnbAipFAGOw9TWfTYejMZ2CyU9IzKLzCycXSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b="fE/e+hkv";
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A30606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 12:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A30606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=fE/e+hkv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795955017;
	bh=Yzy3bd1DJndbsOQ+ZfkDSzpwPXk+CANSD4d485JU9JA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fE/e+hkvy2Mm3i3dkEm+kSwDUt6YlGr/5GxEICIGbWPXObt7EeyNJ63zYdQhC2lqm
	 MkUEVcDQI4DWqDyk65DffhUKSXWdWL1D3tL9CwND+bvS7w3V6rgqZxpoqavoQn6T5f
	 vUUjCXd2oE5BIEL1Znr3uB9iLZV8jJoi5eaKWa2FMGQlsRRL7Xvdc8uAF3GElS7nTb
	 MuHxWiZEr2WDDDvakmDX2xSDc2ZszuAWcH2lCgwnJrVfpGVhFsEu2oPdy9KdhYdB0h
	 Byexq5bp4yjRcNvbH7yD7of17giA3GusQL1MRkGCkKWlfSwu1Varg4aUVk93uBNG6G
	 cmod5PsVy6ysA==
Original-Subject: Re: Issue in man page console_codes.4
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000200B6.000000006B0C1949.001E3D35; Sun, 29 Nov 2026 12:23:37 +0000
Date: Sun, 29 Nov 2026 12:23:37 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Subject: Re: Issue in man page console_codes.4
Message-ID: <awwZSX9wPho8uLLo@meinfjell.helgefjelltest.de>
References: <awried6DNrLLTYrG@meinfjell.helgefjelltest.de>
 <awwH36Mex7Cze3Xv@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256; protocol="application/pgp-signature"; boundary="=_meinfjell-1981749-1795955017-0001-2"
Content-Disposition: inline
In-Reply-To: <awwH36Mex7Cze3Xv@devuan>
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

This is a MIME-formatted message.  If you see this text it means that your
E-mail software does not support MIME-formatted messages.

--=_meinfjell-1981749-1795955017-0001-2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Alex,
thanks for handling.

Am Sun, Nov 29, 2026 at 12:10:18PM +0100 schrieb Alejandro Colomar:
> > Date: 2026-11-28 14:17:29+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    Why hard line wrapping?
>=20
> I don't see hard line wrapping in the source.  This seems an issue in
> some software used by translators.

I marked it as possible po4a bug.

Greetings

          Helge


--=20
      Dr. Helge Kreutzmann                     debian@helgefjell.de
           Dipl.-Phys.                   http://www.helgefjell.de/debian.php
        64bit GNU powered                     gpg signed mail preferred

--=_meinfjell-1981749-1795955017-0001-2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEbZZfteMW0gNUynuwQbqlJmgq5nAFAmsMGT4ACgkQQbqlJmgq
5nAxgw/+MimVqnu6PM+0TddTpM/bnjvT0KOZHj8+m4Lqdy/Fu2b97rUBues58DYD
GP6oWuN1Sd4bkieWzA/WfsrzX/bovB/9s7EqIIRBogPfRRgjySwpYGTj1Y8b1vAq
ZHpiuMqAlYCkqOmbCn9db+3VAWiAvyRY12GDhvAoB+Fnl+Ylt/3P252dlHQd8Eo3
9Po31p3lmbA63qTHXDRpsgLmFwQnVJ7ooxyIXgDdP5x9KYduwWNwKXMXFq+tlHHQ
wEsLrEuGMTAlKac9kTRzDQX3mQgdk+qOjJfgLwUYhW2aLt+IP7V9E1p3RG0HHgrd
RmMeqiiusfHyR3snKGlhmi8h/SLDmvIyQVdbvsIcydGXWWGxgd8ZH427SnHTXIpd
f2p3p9zQVO/bitTB3h95e2eod0dBVo78n/7b7CrmJNZEcHZGjqmiBdUJTPN1Bilb
n2KbYIqyZ+N/+jIiYQNLd1afBJ7KvZPnxyJjrZpEQKF7T8zndL6hupoBpQoIty02
6kcMEOD/bKFFsg3gnQb1EmqlZq2LjK9JLgMS1pOYpB5w2X5gkExIkLOS0wp0bXm1
43MwEKIF5o/LTstlLgmxHuH1dcKq5zNKqa+fGsM7B7DoPP8NuOsICumFTkYAI0i1
F/+CQPhxTwQ5qwunZF9KjxG2CpN7+f/VkrkAaQWJ0ln3d5j76pk=
=U5Yg
-----END PGP SIGNATURE-----

--=_meinfjell-1981749-1795955017-0001-2--
