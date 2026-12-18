Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631578;
	b=x32/PqQmbzQKP3BdS+nm/5QX3PoKZwLbpcE1x4LZgKUmgkhlNWRxK42royv1CtxUXfTy
	 I7siKrKX/dtBuI6qiA3bLbBzliltk9PZigPCVIqN1N+5fl4bbysb7WerNEXr4lUpsUP/O
	 g2MmY5kpibzwm6767wW7RqIKA2hEBb/tr7TzlbxB2XrzFtmA1KFGVILRAq2VTs+FxQeia
	 NYyEbSFufAS1F4C2dgp5rpqNS/rs5wpaehC2Vbw2ZBmDyuNVPJvZIRyQN3hs0mMKOok3F
	 2yhgaqft7DkRS2rXf2bwFOV96R8o+PK94dKn0WUK3vkzAabaVL23K/xXGU36UQyrtcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631578;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vUgnx0pLhMjlLk/LtUYdtA4iYrZfFF1TNJ90tNa92wg=;
	b=F2/vYh+kCFp8riwfsVpcov9m0Xukb14WddUsK3sPQ0G9lrInqqNEFg7K+EiaIOGpmY8y
	 5YMQo0jQTM5CvbfSkOivfJMzcR3O7T9AdA+dt8urQRCiIoLuY4wr++Q/LCI1IQeXzMla+
	 tB6HX/rjzKe7b+S78nuBHpQDWmqXommjH+ia/4MMLvdNF8bdtTn9frBrynQ81nwtRTm+Y
	 1qbtrLmGQS8bHYhOtZiIjyvktHjiRiDTZOE4BCYd8WhWaBEISN+wmcVRiMy8i6ImcwzHJ
	 BR/lgbDBxPrPoo5HsRKd2d0TC8aNzNB7kVfYr142VUOSLmK4FyrHIosR3FKxQhYlIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdHv9iFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1EE606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 22:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdHv9iFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E85E51F000D9;
	Fri, 18 Dec 2026 22:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631577;
	bh=vUgnx0pLhMjlLk/LtUYdtA4iYrZfFF1TNJ90tNa92wg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TdHv9iFgHvRs5bDICd8orI5RGzhKQB5c5nt7rlCbjou6XmrHtPWZ6JhK/Nx9GkyZx
	 Pqfh0RegeiY3PBCV+uJpAUR5+EU5H2kAzUaUSV0aH9J3AOCxh5s2ZYk8Dn32aqTu5K
	 WMVGRIcGDU+3WsXKkzVKUHu+M2vgTFzgUBzSDRPID1JBLW8hdZi2omhmzV4stqTYmv
	 4q3ujsydWche/YJVoIr1lXHQghHObDxISJz4ewwxIMqPDrRHm/BRIDMWbkq6miGbSG
	 lKCAVzB/EnJ5SE+Tvs3uDO+LlV03Z/LADyAu8baBh86OnJpDt+eUf1Xk6GkGZf6A+C
	 6FDbEoKQLABZA==
Date: Fri, 18 Dec 2026 23:06:14 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page libc.7
Message-ID: <ayWuRJook7s1yeJZ@devuan>
References: <awricxUcJV2RHHp-@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="dyzxlpkfjitz5k2u"
Content-Disposition: inline
In-Reply-To: <awricxUcJV2RHHp-@meinfjell.helgefjelltest.de>


--dyzxlpkfjitz5k2u
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page libc.7
Message-ID: <ayWuRJook7s1yeJZ@devuan>
References: <awricxUcJV2RHHp-@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricxUcJV2RHHp-@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:23+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    http =E2=86=92 https

Improved; thanks!


Cheers,
Alex

>=20
> "By far the most widely used C library on Linux is the E<.UR http:\\://"
> "www.gnu.org\\:/software\\:/libc/> GNU C Library E<.UE ,> often referred =
to "
> "as I<glibc>.  This is the C library that is nowadays used in all major L=
inux "
> "distributions.  It is also the C library whose details are documented in=
 the "
> "relevant pages of the I<man-pages> project (primarily in Section 3 of th=
e "
> "manual).  Documentation of glibc is also available in the glibc manual, "
> "available via the command I<info libc>.  Release 1.0 of glibc was made i=
n "
> "September 1992.  (There were earlier 0.x releases.)  The next major rele=
ase "
> "of glibc was 2.0, at the beginning of 1997."
>=20

--=20
<https://www.alejandro-colomar.es>

--dyzxlpkfjitz5k2u
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslrlYACgkQ64mZXMKQ
wqnO1RAAiRpqs+zedNdOm6ol/CdO2Ykqcl0qsXL76DsgW/nlljLnFbZGvUxhZMqW
IUBsnbEN2WstLwnr0bXB4s3NO/t8eCp5tHABJmT2P3SqibOZc99kIK85eNofV8bB
Qqmdry8w+qHhqJE525egkFp8ZATZOG7OTUk7F7M1snDiIj2pVXZuMDkzuVoMKHoS
MJm8SPzN/QJoT6VwxatoMzqGCPlYJzK+j3foaXmkIymqzsFxDSIG1D2aHmD/0SH3
Esch93dbKvukyCQjlUcBwvtg+ZLTrLyxNJKFjerG/CBuUVDFugquIrYNCYk7Ro6e
hjZ5Vp+wIfDSmZ/JIafGbSU4M9NMbXozmaGzOAIK/n9Mhwv0pQ3ffl7GV4UJVV4V
01Fx2uzbb9/eMNxI8NRjVX9bObdaZbS41OoEYQGjrPtEzQjuP1TpROqk67yd41BJ
392DfOFSqkERdouQ/gNFNQU+j5zVYTtNjyajmK23LaazX9bjLd7O/hl8eKcqycYV
FudBFG82XQABFQBeCF5Cixs+PLqqHdaIPWT6UEZ7nmL5CvrsQjX8Od9yx5P++iRu
uT4WFJ96cjzDNOpayL9etFFRE08PSESmGWUBRHwB5NXwYiw/y56DTUBLM85M0VfU
e+GbbtNoKIU+kwHwqmnseD+EFqornEL2Ku4/rIWZx8++PWSaW7A=
=enbQ
-----END PGP SIGNATURE-----

--dyzxlpkfjitz5k2u--
