Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473969;
	b=bGyLcZ+n+4azlqWdA+/hqcN/MXICOPVA1whIlETX5eGi1hy1kwiOIWjU7M6gVUufSdgn
	 h5t1zJtqvnf73cDMIvXBdLnI114vnlP1xCqA1ww6R6KMgOxbs7tCmCYnQdx/3t5QSe73w
	 tHZrzWEYqJ8YWHSutjTKOHnX6r83fA+rwZMpTjst9sBFd5728UkdpclcaA2A9etsRXBXu
	 j8mGLoLQyuYF4NgvaJFr04+HJ79RBmpQzIxV5zsAe9BGVSD6k0rmBLMZW/fFSgpCEL5rA
	 swugittMTMCKtj7x87frH9UXNxhrgN2lXIkxi87ZhcUztkyv3UAeH4Qor3vYDaN724g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473969;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RoeinY5dFPe1XpTNvC5bfnPClk88Pj2G0mTSuZuub8Y=;
	b=gMOX5/8WaglKwN2Kp/IGhCFUoM07MFlz/Dgrnlqm8YVHuQ2jd86ZnjUnAHg+XmfgnMdB
	 5rJadhbyfM1+3uNSyxgCGoXBtkUcNJwIb1goU9AHL0GpBkxu9pwWiHeVW7Tql6EPrPOA9
	 OcIpkXpisI6Xp04Y5NRFDvWgvHwQgymWjDnCRsu4mSvF7sDASTxK+EJMd05qLxwDgbUz2
	 dzE3KJM/G35mjNXJQ+L25QYSuiuwMv0aWlpGF9zG/nlG5xSSkJ5f4TOCU2S7ZSO/i3dYG
	 hX07oCT9HpIhhsl0Z4cZia0HlkSzYgw4f6lnDC60lQDAEzmkywLIyqxhxLtNlCsm0AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T51S8Ja/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B910606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T51S8Ja/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6321F00936;
	Thu, 17 Dec 2026 02:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797473968;
	bh=RoeinY5dFPe1XpTNvC5bfnPClk88Pj2G0mTSuZuub8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T51S8Ja/wSfphDy/+nDk/UL/ZMESG7XOAm8ry6FJgG968Zn2i4X69t8YCdf7dvsVt
	 2/CffH9XvomdU5SKeqmhpLtejC3QQ8CdnXjpXi9DgQEs7XwnFpwD3ZlueyT/ydlIAT
	 EaTrQA2EMLNA1hH9O24UPL2+w5fLrAuDOCKxMre8opkMgJ8vluI+T5mTz+gC6nmVPy
	 gJdDiepPbp51Cj2RNsj755wJNrioG5QhnrH0SY2exX8ah/fkNRwCODD9+8gRbd9+oT
	 mHqbmkU4LP4866u91Y8j75puUvSwZYM+AHuu5LnCxRnQgVNofKWiCBdKjxQLnx2uYt
	 2eIDT97+Xkkmw==
Date: Thu, 17 Dec 2026 03:19:25 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page alloca.3
Message-ID: <ayNGoYzUu7jLe4S8@devuan>
References: <awridua1r_vJyDHQ@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="mn3c7lflpy5g3fea"
Content-Disposition: inline
In-Reply-To: <awridua1r_vJyDHQ@meinfjell.helgefjelltest.de>


--mn3c7lflpy5g3fea
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page alloca.3
Message-ID: <ayNGoYzUu7jLe4S8@devuan>
References: <awridua1r_vJyDHQ@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridua1r_vJyDHQ@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:26+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    built-in =E2=86=92 built-in function

Fixed in all 3 cases in that page.  Thanks!

>=20
> "The fact that B<alloca>()  is a built-in means it is impossible to take =
its "
> "address or to change its behavior by linking with a different library."
>=20

--=20
<https://www.alejandro-colomar.es>

--mn3c7lflpy5g3fea
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjRq0ACgkQ64mZXMKQ
wqntAg/+PpS8QSfjCcSH15oHNR3TKKSZwNKRcl+De13eLc758FOfpiACriV+ODdg
I3umk30rSZRZLeJNu4pH5uicmsr/MbizeeXuRbI7BRs38QTgJgv+WOyFl2bVmaZ1
0UF4bsf4fv0gn30zNxU9YupMFutCxX/yA0Ol61/XOoR+A2/yPRKamzCcOHR1jC3O
JXj2zUvOmFFGQ175OZbBCINCValtVOsEymfw9pMTnKr9Za/YsAayuQA1UMyVW3dw
nhcEJG353pRpd2WhYUvNc8E1JiY5of7xXrxTGy5ALsodccB5zHMST6bKjk3GZvrR
fF9cA9Pyzw7neFaZm9c/zn3OSM5wYJXxMi4D5gVX0yY0EvB5+U8tB9kPwII8JLhm
xU4EqhB8sxqXFN2xuOtfR7LPIN4f3DyXhj53im0m5niJca+cQY31w/GKkWUDyquk
axqT8F0muA3Timx4CJpBw8btnhX67Tjmff1pjzUWFSwej493I397N18pvaEicvHX
QwMyyCXFhmsm+jDVs2ECiwOtkkUt8ChmWN7Yb8Mny4o+UntKfausPi8wMN/XHEDs
6MT7eHHgSgS8SxOWgnZloAYupbELdCxrqPql9jaZu+E/2UYDXOfX1Sg3KwlWLHxg
HAIn/9xmdmN8x8dZkhiK9hl9oFKUF4IxT1h/2qoYMHLnr2ik97Y=
=vAGa
-----END PGP SIGNATURE-----

--mn3c7lflpy5g3fea--
