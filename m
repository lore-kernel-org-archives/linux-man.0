Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951617;
	b=1shSYPioqNAA6QZfYrvzZGXoS/9/eqQ+fE1VdYp/4F8HRGzIioZHUucqFksvD3Zj9Eae
	 k5LwL6HpN1V5IwSFds7O0sB2Gu7K10FW/oqEav8ZovZQ+rtjdFYMxGxHTWN26UafWSP57
	 reDEAXx3jyz21pzClG4cgeNZHBHTXCXmxZUa+nTWVfWJd//VpTUKVgpBCuHWFJmRGg/nH
	 8+D2JI34FHQqLyidIBc6YFpKJa1NHaOgl8/BUR0E27LOFUDQRWJU12PDuyik8Im7NCgkh
	 9uty/bBlVZefTtgsZKOfoubc5O/cNj6MuBz12Rxs35K+DfnErNQwsQ+zNKbn/Z3O7gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951617;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ltwSzHdDDZqdAS95igGLrW6jvDaWr6ORhgYqXO0a9to=;
	b=UCdi1oannqcfwby7d1oJFE+J5a6Rd2ijoan3Ic6gwCT5SHpeGX7WtUHkTaMf0j96KaZ5
	 CWyUN4ufiftE3MdQ6cmryOhCN8j6uf9mBEvS/swnyGa0UdLc8rPKk0odYBG8+AZ83otB8
	 mRmPPfhfwdzfp1H2GvvGDTJALoZd43i56Yh9Xx5pTyTR2F3GvuVnEdYwgZWfGa4fLqbyX
	 oJn5CFWOcmlV38XfhNsCGCbRIMB3eumAYHR1gHUFjGMulnDmKkNVnuJgHrNe9AM6BAo2i
	 POVyusTEuEalQc95XH7kEnpfPJzS7Li6MjeTpsmydRCFH2GU6+z115zIuDiTkstko8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mm4AGIFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262A0606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mm4AGIFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B883F1F00896;
	Sun, 29 Nov 2026 11:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795951616;
	bh=ltwSzHdDDZqdAS95igGLrW6jvDaWr6ORhgYqXO0a9to=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mm4AGIFch9TQsqfZZDtHsde00d5sy4x30pxmH9w8n4tl2/aBZ0MbE4xR7QxLr+eI2
	 5ZjikNKZDxHDIznYI3jED679uzfHbgjrFwjrDN2lpM3x8Lf21SoKmzvBCd+TyHWkjR
	 uiDvZAnqrKp2uqZXu5SvyrquJkCI3S9RqoLOPrs+REneQSgZobKv5dOiJ1/hPzcgSs
	 585FN4KzhcNtpRIKRCWPQHcGeoF9Y7E18ZY5EVaiHPsYvE5K85naZXNtTrdRFCkL5i
	 CxCuTHm4jc1QReW8YQmdHyLMBBvg/NhtSFqp+rnRj+qQBTLhCO8CLtW1iv/IajMBi1
	 ay5NO7j72ZIkg==
Date: Sun, 29 Nov 2026 12:26:53 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page unicode.7
Message-ID: <awwL8S2a8KAOvIlQ@devuan>
References: <awrieAK4DDZZw_we@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="cmia44r37cd35smb"
Content-Disposition: inline
In-Reply-To: <awrieAK4DDZZw_we@meinfjell.helgefjelltest.de>


--cmia44r37cd35smb
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page unicode.7
Message-ID: <awwL8S2a8KAOvIlQ@devuan>
References: <awrieAK4DDZZw_we@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieAK4DDZZw_we@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:28+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    www.iso.ch =E2=86=92 www.iso.org

Fixed; thanks!


Cheers,
Alex

>=20
> "This is the official specification of UCS.  Available from E<.UR http:\\=
://"
> "www.iso.ch/> E<.UE .>"
>=20

--=20
<https://www.alejandro-colomar.es>

--cmia44r37cd35smb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMC/0ACgkQ64mZXMKQ
wqlhoBAArgA1FtuBWbANtgSG90gAmoHqHLdqsJ3odsFxvv5Sopf1yEXSY9bVa44F
xNcvF0dt80wDGon+EyR0M/FmKCPRlObrVevclOYM1hivIPYOEEc+6QMh74kwVsyC
5FCBw137dht0lddhQJ4ZelApfdn5WqQHUBwtlWKCrL5S9eRFsm4+Y6h6ebttqu7n
c/cBqdQADF2mjdXi18gN3SF58k280Vwou9RzePLDSKVA29/gzdBCDqmqbyFhW3vZ
OF94LLOQ691xxMy8gYNi/DKD8Hsqw2PvABSa/iEM7tew+kUmSYUGrLeO/Xkmh4Hx
ROYdcDMdj1nyC53qMYTGgjSQLGNfGjZJ+OCHpezqhYdgw3PHwZ4Zl2SZCmvW02gX
Y5FXOcag3ILprJ7ZLZ+8jQx6LW+oqHS4FUZz47htaBXY/OCmons9DXzPwA3ShJXG
JDX1IGLYivSHJSmLpBWYXnE6j8TKJiL1JGCa+5ybldEhpSb5WwR2Hxzqr1KNYIkN
V8Z3FvHztl+OY/EqjsB8D3NwG3SiS/Uqbsas3pLhOmbYoyUoUC7i17SgxCIdKfHB
2KqoD4rwk6XJyQySdrDEU8DjQ1QVee4tbILv9DqUgw/YyMw1LLLEsxjWyWdhKfpM
LqxQjqULMv0IEXmM6rya/Gi1q0qzl4JUWByp/93Ahtm0HTyAgtI=
=r/8Z
-----END PGP SIGNATURE-----

--cmia44r37cd35smb--
