Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951087;
	b=apmZSnijvsERgNYEMDDcF0EoPuouWsm7wmoA3AsjExtvcg6LCU7AgEk2HrB2FyoEjBiH
	 5o+8zTiNvUfFPr8BwdDSPeDP34cEJixpYAwOORrtUrXseq7elNfwAEjsaTRwHQ9rl1+iR
	 AygSledAZ9KIDw7GVdG4H55ZPzKC7VFlgeII5BoDdgzdUKcc8nksyHcEyZqDsuMDSbD7w
	 7XHWV8KVcPHXirpniet/4lbrS3ezuQNeqQ2WNrmel9Ea0l/5aXW67sa3unHstL5hKmn6i
	 NFh3HmpbDQxDJl8HAeK4GSkRlEQ7tnaADwByzL4fOkEcuPOZILIzJsi6xdkJy/apUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951087;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MTKPm7dMi6Crhdn3fcdWD+naj2TBEDg5QElHdBizv+o=;
	b=svBhwKCDVXovz1kkzbe6FPvQRSUiMa8WA+fW1/ibG1WJwM2e2mlBWFOXtLGSfI3c7VGm
	 9GDdw8WbQPonhaiYJX68NNMaiUsVJ7TbvKVOTTrgesXwDJc7keTlknv1wj1okJoxiKHvt
	 dKP1sJrLTWa9k3jB0UbGsLSzkVnqAZe474icOlykIJKpq/R+RITKbM7uG9h4TcCjw3qi9
	 QD20WSUEcmhyt7alc+ZMyVJR8PvcoAZXDPr/ZF4g1o4/zLjotoAC+OMge+EMtFg6WHVek
	 2mUBitJljPaKqb0KYJxyU4RJCIqkrGHjufWKrjA4899Se89O4hsIqFHpm+7PFUPWrdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d7/TTsw9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B3C606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7/TTsw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A66B1F000C1;
	Sun, 29 Nov 2026 11:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795951087;
	bh=MTKPm7dMi6Crhdn3fcdWD+naj2TBEDg5QElHdBizv+o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d7/TTsw9KV5B2Zlj6cpa/NvhATBmvqhG2YXPbpKi141JIX/BcG/txumCOjEjM+KXq
	 MHXI2mtoLSGWmi+Y8quCnLp2ZwRlqiPKQYKzIUKatxNLZEJWOun34a1xmlzsoz0y0s
	 H6KkNrcCYwZuVgT0D5fIDUnVCpP3lHOAydEgtHQxiwTrSH+KPpQ9sr20vDnMFStziv
	 t+nN0cjTiZnjZl564Wz8AuTXzHTrlx5oDXH7BFdQVkinywcf/ToJMe3y5CUVL9Y1xM
	 iNqwySfWpDaOEjqPi/jxd2YLdiWHw4MJTQagA/2T3nT3gJRh+muWYv2VZQiE7rAGNr
	 FgXQqIl3Gz75w==
Date: Sun, 29 Nov 2026 12:18:04 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ctime.3
Message-ID: <awwJ2JlsoHIMjw3z@devuan>
References: <awrieVlYr4V4Mhsq@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="tnlbbsz4acgibjkb"
Content-Disposition: inline
In-Reply-To: <awrieVlYr4V4Mhsq@meinfjell.helgefjelltest.de>


--tnlbbsz4acgibjkb
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ctime.3
Message-ID: <awwJ2JlsoHIMjw3z@devuan>
References: <awrieVlYr4V4Mhsq@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieVlYr4V4Mhsq@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:29+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    I<asctime(localtime(t))> =E2=86=92 B<asctime(localtime(>I<t>B<)=
)>

This is intentional.  Expressions go in italics.


Cheers,
Alex

>=20
> "The call B<ctime(>I<t>B<)> is equivalent to I<asctime(localtime(t))>.  I=
t "
> "converts the calendar time I<t> into a null-terminated string of the for=
m"
>=20

--=20
<https://www.alejandro-colomar.es>

--tnlbbsz4acgibjkb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMCewACgkQ64mZXMKQ
wqnD9Q/7BuQkaOFNFxi+UWdxp+spauRx0UWGINv1t7PQA/4zkl1DbSgLGDbgDW43
U2IsycHaWTeeqA46iCYk+q8qlqPU1TF93GtG14WqRxLYand6CvURs+V311WW/sEU
u/PpI1OvjQ3VxziIPW+RXzqz512KWsefXEmESiw9Md36p4tVRiHHLpW5+9rb63Rw
qThgBwLc0lFZPGEGDIHEiPm6j7Ega0ZgF1aKI1NrsIMzsyteyfbDiDo1NBOUTNLX
01w2dL5crIss8vXhVZZpvmAv2qR7s1DfOB/MdyoA3Lgh358qU9aZSNvMMkyv/nVp
VBgUEOfMDPNpOY4xxAy1KKZdyOZzIAIMdOrc9d5+xX9B2QHHG1Yeil9ZD/V1Xvwk
SaIIvxf2B60yhBVOy7T8v8CU6lmNJMpGe+iDXs4+NGKx5QSuWcQqAGTt31sDhzbA
F5lRrpkRQ4P55YECOm2vNOBh1lQyiyyvqZvv51FJ7EaeZIpDiehlK4ldC1gLrfEh
94rc4o1v5EHM6W7Kqqv/f7zQ2+0bXgDhkINwg6s9vKcCHM4iQrswMxo7qyP7GgSt
rWXA2Uw5zQGdHaIgWmtfDuUmMXgffO/8CKZ2oVK6REgbR5r7ydHrO90/MfRjH794
7hxcqHW7FRtDizqQFzJnNaRLXMgeJr2H/NhUVDFZBJyuXy3M4WY=
=DwWd
-----END PGP SIGNATURE-----

--tnlbbsz4acgibjkb--
