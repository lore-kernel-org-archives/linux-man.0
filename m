Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951808;
	b=0KWoPJfMi9SpUNqiRHzImoztwyelKXN1QnuJKuCsgx3yX8OSGxY68sD/r4WXpisVTplV
	 9JXhnLfXhyGnCubV2zqjBJUA0zzfa1gdt3DUiGG3BM/RkKnmw5/mUVYMTuQNNcAYmazkA
	 K5ljLWioUuG/9eEtCNk99zd3jGXU7qiJvEWMKnQlB65CgaYreBl02YYQaBPYDmrV9EA6m
	 9j/1FXlhW6FUWazEcK14e79ywYth0dxt/5j9dom4nkMLK/SK+9HgEBzyur02tkYZ6rqvB
	 4HU3K5AmUFKft/JQuaMtNx5BEUdG3bZz4sMOFwMr7ggtT2SYJ26db5r9ifUvA8PaaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7JCLy7LrX7WX/kcigkgc0xfUhFwadxMjTzJRdDLegD0=;
	b=U3VZ6UFesw1gmnw/2iaQ05YXK0VEHYdveeT4IvgFUrN2vAZn23QR2dXyA7oV3fwNJSjK
	 HsiuOrtLb4iLmUBQwIzi7dA5ukE1rOzpukEMTTDFf67Zj5PNUH6G7Y7/cpCoYsmbPkEpK
	 ADZVMr7rei5DeyBN6WczIqegYYXh8Ft+2RID4BNVUolz9UJjKgKTCunIXbwA9nQ0He+Vc
	 Qenr1kF4xLeECrpeKZbOEhWg1M0FgoBeWlRMEgx6gSB7dcJJbNvo9wDnpQgaIQenIqCdT
	 i+0scLxwumAv0pvzQYyi6jzZs0WJ+1YcAktgJoGH72hTatsjK0sb0I9otYCeQTXYS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W9/vV2ci";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F78606A32C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9/vV2ci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A1CF1F00896;
	Sun, 29 Nov 2026 11:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795951808;
	bh=7JCLy7LrX7WX/kcigkgc0xfUhFwadxMjTzJRdDLegD0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W9/vV2ci7l0ZqnUAA68CKSd7w8S+uSCWeCEuPaxZEv3kesKv7ma0ZPRczOVzhmtHT
	 Zwb6Zs9FCWNv4gNgq1u7ywQvDwOW09kypf5rCE8A3CEB0KEBdkCM1bbENBPgK5aTsX
	 PHRPeBww/RJfupCvuIJwAN3zruct8/ktB0e2HMbY8t2Q3mMR2djG3iXtCrbp5HZJa+
	 7L3xMGd+AplCa3U/RmyELmr4ewZpSR93XLt9u0n5CsQ1TIKqdFAr3Jz2rrT4GIEkeg
	 brSg8nDhsOXpf864o3tTQLtzY72XXJy9LBrq5CzBfNNh3E79BXe5VDoMaai11zT1Xf
	 M5jGebbroxVOA==
Date: Sun, 29 Nov 2026 12:30:05 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page tunables.conf.5
Message-ID: <awwMtgZLntMhr4Ke@devuan>
References: <awrieHckKDsr0dBc@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="no2edtiawva7fjai"
Content-Disposition: inline
In-Reply-To: <awrieHckKDsr0dBc@meinfjell.helgefjelltest.de>


--no2edtiawva7fjai
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page tunables.conf.5
Message-ID: <awwMtgZLntMhr4Ke@devuan>
References: <awrieHckKDsr0dBc@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieHckKDsr0dBc@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:28+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    each processes =E2=86=92 each process    (or =E2=80=9Eall proce=
sses=E2=80=9C)

Fixed; thanks!

>=20
> "Each line may include zero or more keywords or symbols at the beginning,=
 "
> "which affect how each tunable affects each processes.  The keywords must=
 be "
> "separated by whitespace, but the symbols need not be."
>=20

--=20
<https://www.alejandro-colomar.es>

--no2edtiawva7fjai
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMDL0ACgkQ64mZXMKQ
wqleDxAAje0si4UOagsFTBnRm+dH2J0bLEGN/RIgQ9EQ12BhOhiEGci0wN0JO4JS
ozKzSWNC5ND23d8ZJCFwsu7ATmPdnzmgqmfommcrz4EcsYFNgjLvLKfG5eM9w0YL
si5dRRfI4suX2sNv1okxJ0lDn8ewAT04Pvqe9t/ybwN/dc45hA2gGI39q8cLZ6N+
BzdV5gRpkSVaqAKi3x8MrJM3y96QJgaE7dmN+FhS6NC67U67WBYq1+55PEji3vbU
QHQqRSa8svbXrPhebDDAbs55tAhB6KngkAZKJfXjXdMLOg0hrBGgiUy7nkq3tCZW
zp2WzQ0HAFKwv/ddGbBDkRx9fC5qieCduorMHJY1LB48/SKD8F++is2WPgRg6jMT
Fh/f1BFChR7mTQtvBp4GSUfX8LiiFX6GZeGg+HIFnT37wBo6shrGXCVCvi37YDFF
73289fUHmFPWe84g5ktHRj/ZXrMLUf4hrMgngUfQBaVnEkpicq9QzF4ZhnDdRiBV
CBDGksUVwKGG22QW6aGB99X07czCYLalsp161nr5mIUP5IBvo9NcbqXspy8ZMDYj
PKS4Fc6/ADfj5l09bflXd4E6gwCXuVc5KVylXzEKDVqzHXWYxgnmJn9dwkhmhiDd
n5OmWPP1GwVAY+0DLzgJNiXvh5nQiDzuLQdjF0lJsVptY0u3M28=
=WOa5
-----END PGP SIGNATURE-----

--no2edtiawva7fjai--
