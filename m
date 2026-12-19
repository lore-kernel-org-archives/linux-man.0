Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687668;
	b=vdQHRejDUjcFFqaBf5l51PXbeqzH0MSVqs/d4DzZ54q1qGY/iyo0VY6OtDEQNbPpsQVZ
	 xBCdG5DK/Wl762i7ls7zT2TJV4NCsXzMAW6I9NH0v8GNr4beDYBRaLx0rBlTovvnROCr6
	 xI3lkeRAKVWsVJzVYyNzdeNx3E1FSoVO86ZhXPUTSfTkYMz5aBSxyO0JC1NJSasGcew0U
	 blIvaOLAxfHZkcQGuBM5HZDCAtY2H0pUXCf6z+K7ukMdyb/8IQfzlqXK9cggZD+o5Hd1v
	 sexs4n65v4Yb4KAkzKIMcpLzZCg6pGlFIfMWBoMC9aU7Qv6+I+ilEXNPgn4oQelU6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687668;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zVZch3Ea7cfoBPc4ymoQmWE9q+ydKXzBts6klZqwnOE=;
	b=kvteLeTeupi4YlMD+FK8sFKU52fHRacdmPcGh/e7RCl1lHJhn2qY0Qc/CbGmPivS28KK
	 I4K/SLNBNi/X29Q4WltYGvVso+u3xxClqCnevSTS3f969TkrIx8E0RBzSgyuYvdymRO8d
	 xYQPEK7PNMumBrpHvQNke/pDBoOtJiGaKwR1o7/hk7Z+zGwSmMPVnzFNjaFCEX6030Rkf
	 iBfMESc1hEumMv6J842O90W/ovxKIV2OK+/FdQi9onYi/z5vDUm6naqVHtcmV8oTaMHwz
	 omxMQCLMtUUHNwuI0OLtlyNyipMdOwBT+bjUarq7b0tbwGrmKzP/THpnaoQmSw1S8kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMKSrfG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D96606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 13:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMKSrfG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07CB41F008B4;
	Sat, 19 Dec 2026 13:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687668;
	bh=zVZch3Ea7cfoBPc4ymoQmWE9q+ydKXzBts6klZqwnOE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hMKSrfG1QzCwuAwlysOxgzk2f45HAw0fDcnMr9J2Jk3bPYcfJzT0Bzo1Y7N5OsemG
	 c4OHLw4S12w9lh4NIvTl94pYW1HtWHsYHcX9vD4cExaKcgPbF7jykfHyEdmI7xzrGA
	 3qMW4P4aOEYGnyDndedx87lxg1qhCivoC2D19pbdSm9H6Ur+AYYxEaQJmGIWiCGLmn
	 8E8+vpA1EepG+I+XZ5BWSFqyGZIBwQpHT52jq2Nb6FZb7o6wGvhyFtR6ZLyBF4e/yE
	 W056w5muKErVOtyL/NQTpsZutmWorWxnZU8XIViJ1CZOZzr1oYxgiqcQ/U1MHc3yp5
	 AEg8j444S9f7g==
Date: Sat, 19 Dec 2026 14:41:04 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page libc.7
Message-ID: <ayaJPgCoORMjduKc@devuan>
References: <awric_DItZX8mU6r@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="rmvuu5bjkwe66km4"
Content-Disposition: inline
In-Reply-To: <awric_DItZX8mU6r@meinfjell.helgefjelltest.de>


--rmvuu5bjkwe66km4
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page libc.7
Message-ID: <ayaJPgCoORMjduKc@devuan>
References: <awric_DItZX8mU6r@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awric_DItZX8mU6r@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:23+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    http =E2=86=92 https

Fixed; thanks!

(BTW, this code was from mailaddr.7, not libc.7)


Have a lovely day!
Alex

>=20
> "E<.UR http:\\://www.ietf.org\\:/rfc\\:/rfc5322.txt> IETF RFC\\ 5322 E<.U=
E>"
>=20

--=20
<https://www.alejandro-colomar.es>

--rmvuu5bjkwe66km4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsmiWYACgkQ64mZXMKQ
wqkSXxAAsUKJmfD8L/L5RMV6o8fCcHG9RR+uol6/sk0W4TecFfRkcsyrjaI725kr
K4tgblcCYKXwHeKiwWvCiN7mjfzUqmXeRlmiRFecsW62bpgSGL/zWfC/KIOq8yPh
ZbnObo0Yv+cqfaT4YsaZQwb+/jW4Cvbv07MDnh5Eu3Ir36yBfktgfxP6VX6buv03
BrR7VGNPjrlZmYYFkDc2IUu/hZdG9CSt8pmVwFGW3IBDD3YH8b0QnX7ZkYXLnxSx
2yAGHck64l8J210Xxy8NVSYbjPIqhdKVVMEeWnMBEBYu3ZxpxxaTLlhsrYwP4vT6
i+q614EIPfsJBiXXGKrtNxzFV8pg/2Y4lOsV/pIk4OVsVTTf2Pg8serI9j1OS8xM
+/b+0G+o4uFLHdROJl9SWY7CZZcSHYtHv2Vc5a3ohgcSI+8sYfR6pNQl6HwTNDH1
W8aAsur2By4XXy+wTOFnfhMOBQhV4PGjUOlLlHiBzi7QW/lWPVbCVFXoHvNUjR+j
59Z/SV2hkoCuv7QrtMq20wqtEdhr5u0C/1GotJ/mtcN6c6Qmc17J2oeSJL2Xa2tu
taTOnn6bq6fZdmB0miwSPqgN5OsD27Tm/3YA2QtWXbjqG33B4bLt5dsEbCsSvPgl
Is4mziJeL3GxRQHvIeb68lmOxptyyo73glCdQbmtXjfHE9jNeJg=
=x0GI
-----END PGP SIGNATURE-----

--rmvuu5bjkwe66km4--
