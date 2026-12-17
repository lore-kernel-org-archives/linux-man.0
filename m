Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469303;
	b=g1GsLNhyAImYYMLZFCcxvyfJz0GoCgrx2Mmqq/2wUopUgTFW6h9Lragc9Aj7vdCd+FIs
	 CS0vtZAYp15afYVXQQD9vTPBt74Ye0y+TWJymPVlV1nmZOKCPxiGl5PJTPRwMtQfY6pJN
	 XKKUTs+2xfeNH8IqNLbi62wVsS1y4YbTSmLo7aPn5XgAOoQGMJWPsEpgXjwOcfd7dRbbP
	 uG9tT3Qvf1aejbQIEpJz4uFlYFcA6neh2H+PBt897uK/glIAL54rcyvOOjVAqZBMcLj7Q
	 BVlATiquc7VBPPWyeSL7hmLX2MtJ5N7Rk/gHYBJWfhi5196KxuYRsbYZ9bt5DEIL6PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469303;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5bmLpnbWRSY2jSWn0OohkmIwF5uVtsnzMbm2SHOU2T8=;
	b=BQkaKm1rN2TLQXW9t2ncnldv0w+d9j5qlTqibFRbKXn04ojkAltD8IfMI5B7BTrS/YaC
	 y7V44yML1YoI93GYA0Ny3eiyvGySVaeyGbi0MICPZX6fdKR0bY6ovtOu4DLZk37xn1baF
	 sbOBUzOnhhCbnZp2Q5OSPHu8lkNPcTFmt2QYMOp1DSbFHtLaPT9PezsLdG/oc5e6z51cH
	 Lm+UP1MqNlU7oPoVG1xhj+g47UDRx08P2mI/OIBGFflpBg4naxN5djYaUUzbwMDPnSFCT
	 tRxvLqdNm9Y5YFylpckcQa+aw7MW13sBbTBb1bkHZsuHqzUQkhthEk4rr0DC+ZFSu5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L61pfz5H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E80C606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 01:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L61pfz5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EACA1F00936;
	Thu, 17 Dec 2026 01:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469302;
	bh=5bmLpnbWRSY2jSWn0OohkmIwF5uVtsnzMbm2SHOU2T8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L61pfz5HkGlcadNfQuiRnikHDjm6Y0KkoWs3DNkWbT52RWNJ3p+IKfXk9fzftUi+g
	 M+8vlmJv8qYtNC+R6pb+yIUtYEOzL3cgE6BNUTuiBaQ7SKD1bB5lLnSGIkg0sInutC
	 dLMVvB5ZFUjcj/J8UKFqDkYUwoubpuBnBXgy4y2F5pnlQgUxXglcyGcTT7mLPpb8r1
	 Y6aZjeEMheTWrUiwA21RhyjA4thR4FOwDwndH1qn+1+eGNe9fL5klzjXQN3smjhBGE
	 EXme6JQphhxrv/NpM7o7STtzzP9nELyfrrl/yRKMyRpZT3fD0OhD6stabiDn34A5Zb
	 MvCgpEjMHmMtg==
Date: Thu, 17 Dec 2026 02:01:39 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Carlos O'Donell <carlos@redhat.com>
Cc: Alejandro Colomar <alx@kernel.org>, 
	Xavier Leroy <Xavier.Leroy@inria.fr>, linux-man <linux-man@vger.kernel.org>, 
	Michal Schorm <mschorm@redhat.com>
Subject: Re: Two copyright notices missing in 6.20?
Message-ID: <ayMz7zaQibkTOTnz@devuan>
References: <9d4eec62-bfab-4cf9-ac48-c77dd57b60ac@redhat.com>
 <aukT75oZFuvhwiEd@devuan>
 <0b9233b7-3c3f-4209-9d01-a1c94aaa8439@redhat.com>
 <aun6mEuYKQG-1IKv@devuan>
 <40697762-75d5-4d08-9740-4e68b379d80b@redhat.com>
 <aw7da6d3idmbHvgf@devuan>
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
	protocol="application/pgp-signature"; boundary="hkwnbig5p6r2zvse"
Content-Disposition: inline
In-Reply-To: <aw7da6d3idmbHvgf@devuan>


--hkwnbig5p6r2zvse
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Carlos O'Donell <carlos@redhat.com>
Cc: Alejandro Colomar <alx@kernel.org>, 
	Xavier Leroy <Xavier.Leroy@inria.fr>, linux-man <linux-man@vger.kernel.org>, 
	Michal Schorm <mschorm@redhat.com>
Subject: Re: Two copyright notices missing in 6.20?
Message-ID: <ayMz7zaQibkTOTnz@devuan>
References: <9d4eec62-bfab-4cf9-ac48-c77dd57b60ac@redhat.com>
 <aukT75oZFuvhwiEd@devuan>
 <0b9233b7-3c3f-4209-9d01-a1c94aaa8439@redhat.com>
 <aun6mEuYKQG-1IKv@devuan>
 <40697762-75d5-4d08-9740-4e68b379d80b@redhat.com>
 <aw7da6d3idmbHvgf@devuan>
MIME-Version: 1.0
In-Reply-To: <aw7da6d3idmbHvgf@devuan>

Hi Carlos,

> Date: 2026-12-01 15:47:37+0100
> From: Alejandro Colomar <alx+linux-man@kernel.org>
>

> > > > (2) Removal of Linux Foundation copyright statements
> > > >=20
> > > > There were ~116 of Linux Foundation copyright notices present that =
were removed.
> > >=20
> > > I'm waiting for them to approve it formally.  I expect they will.
> >=20
> > Thank you.
> >=20
> > If you need any help there please just ask and I'll see what I can do.
>=20

This has been approved by the Linux Foundation.
Message-ID: <CAP31P8sQH+j8gHULez=3D7uTb=3Dgi3OVc0ZB0p55H=3Dj62zE=3DzQr_w@ma=
il.gmail.com>

> > Until that approval arrives would you consider reinstating the copyrigh=
t notices
> > that belong to the Linux Foundation?

Solved already.

Please let me know if there are any remaining issues.  I believe all of
them have been resolved.  I'm preparing for a release soon.


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--hkwnbig5p6r2zvse
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjNHMACgkQ64mZXMKQ
wqkv+RAAnnhWEFtQsYFD43Dz3HU0tH1keuRQ9gOBhwbOd8/oUuKMaP3021zLoTv1
K78FCDBrzM5BD7tbegcEqnLUGZ/UEC0XA1V9eQ40sEB65n2ixBDoRTdHWj39q0gG
IUW2VVGBra9l9oz36OMVwIA9qLuYDckkki3gP1DnF1RiPZ0MO/Id3n3KERjaWMbQ
ZG6IoBLDeunPiNal6GZOWSmySUBgbeZcaX28QL7hhSIky5jScKPIDg9QovsWr/g2
1t4WPXPHyVkMpa++UBgqasRBjQLWTPqVXW7pghySYkfBsDUg/umG/rHXOerF9mvO
lwxFKosEgmj/EsmyaJbwEq31vARiPRIgxLJi6nExB391javMhZzZIlbUYjisBLsN
LdWXF7YKMSHm4+bmmeOwityXDkfYgDdDENj/y3+bTGlgi5bZRV7cmhpKSsxsdHgt
ipacC+WK/1Fd14qja5IqlOTclaLiY3kX0BT+ogV8sQPYM5Wwt64n39Tor24/ZHfv
MY3Xm36vCCJ2ua8m3vp5ZyW6zn3q0xtjdMzsoB90aSi5DMr6e0zHl+aP0KyNgHyT
kA/oq6OX9i1JOgE4YZJrzHRT6mVHuCpWWsAajUybVfh/KzG2zGd3Y++RWKh+k+9K
eZ5iBYc62Wuc0BbLGJWvIwrDgYRfwDYCjTwgmIg4gqpF/D+ZS6c=
=Ncr3
-----END PGP SIGNATURE-----

--hkwnbig5p6r2zvse--
