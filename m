Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470286;
	b=4rYQqRahUzBLPrJxEdAS1gypKvg7FuuqVTyNEe3fHkOGV0FjnoYF4rgFK55i1xkSG4Ur
	 k6037B6tHh2ShCuHY+yPv8UePjkaJ/ZFBQX34RGqfAVNJWQK/Ep8d9GMkWM5X+dHmFocU
	 JmXdwF8kcvW/iLNCT5x7fh2UddKeJCWIOiDgqayYVaIoge/jGq0GGZNeXPQF3oXVynjs5
	 8ExRUE5uEQKRHK+qPn18DYPuuivBai9hV3E0idkKaz8DHYMMLiZB18pBvC+7Ew/Olxetf
	 dlvoLZbrFAKzBXkZ+zRmAw0yT3sgdYfDVqH1cgkzzj9nsiKea2LdLGhAwrrElCQml5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r1fmHaTdZbUdqbVwzeEwQ10JA425xHiKZr5dPycRQxw=;
	b=QGGkfTqx66zYgPpelRbwColYmbN9QOXqrySL1Hr7hpOAjt9GCTt+zxe1RALBu6DwlVz5
	 /twhNg+tLJ7NsybaVB2BPCL1Zpx3gUNUkpGkSLaMWzGBgzBIOwF9JAgmKsYnH3L0EOETk
	 /L0qHCUea6tr5dwXQJQ6mjRgwbWE5Za3gZxdqLszL5tlqkU9Hb0Qk2olq1j3mOCO8ALpw
	 Rs1yaFu/2WROtcvIfWsfgTfYy9upQjgetz6Qq2Dbv1kgf/k4dlJzAesBWxcDPNZSzjB3T
	 szJriU7SsNLjs9dq0Of0DOxte+krBkS2YB8kyGdq4fhLANDISI74K9guQNBZYReF1Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNjZERwe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813F8606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 01:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNjZERwe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8251F00936;
	Thu, 17 Dec 2026 01:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797470286;
	bh=r1fmHaTdZbUdqbVwzeEwQ10JA425xHiKZr5dPycRQxw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lNjZERweVfR20cQiLvLnQH9dX57K5HSlKQ7XHlw1RtChN1c7C9rQIOAFPv117mC63
	 3IC3ZU/grrqAQgFj6d4UZRp/+zhWsXH+UPw5G6w9/HD4PpqEtirp5QHy7O/k+MAPeX
	 FsIb66BbBuTiWimkW4r/jglA2c+POg1//p/kl7rJs2mahFpm94vc9cCd17/lwy+kKm
	 FCLnOxSnjgf9+voTOjyyUaDsRe0pZKy4zrNv7vzIDPkiCOzZ7OInQ6IeYwNF8VeZ99
	 DsRsUNsCl5dT2hxTilHHVq3mw3rE95St8+0F/O6dzcQGzTRJd93rk2MgG/9eWtAE+O
	 96+5MBU9sqWQw==
Date: Thu, 17 Dec 2026 02:18:03 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <ayM4HO7alJVZGf5U@devuan>
References: <awrid3Fa1fLkC7Fu@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="xq442etq3vta37us"
Content-Disposition: inline
In-Reply-To: <awrid3Fa1fLkC7Fu@meinfjell.helgefjelltest.de>


--xq442etq3vta37us
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <ayM4HO7alJVZGf5U@devuan>
References: <awrid3Fa1fLkC7Fu@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrid3Fa1fLkC7Fu@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:27+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue 1:  First URL: http =E2=86=92 https

Thanks!  Fixed.

> Issue 2:  Second URL: The requested URL was not found on this server.

Hmmm, this must have broken recently, as I've visited that link some
months ago.  I'll keep the link for some time, and if we find a better
link, I'll use it.


Cheers,
Alex

>=20
> "This was a 2001 revision and consolidation of the POSIX.1, POSIX.2, and =
SUS "
> "standards into a single document, conducted under the auspices of the Au=
stin "
> "Group E<.UR http:\\://www.opengroup.org\\:/austin/> E<.UE .> The standar=
d is "
> "available online at E<.UR http:\\://www.unix.org\\:/version3/> E<.UE .>"
>=20

--=20
<https://www.alejandro-colomar.es>

--xq442etq3vta37us
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjOEoACgkQ64mZXMKQ
wqkpthAArlY+X5FyMoYL1jyoHC0lRaiFcrZJpleuvNmXhF8Sz0U4qXkXAZH4scnx
nTJUiDA9Hf3NR/Q4gTd0el01gmS7kZhFDIEmz1VLZ2yQvmd7dH8JIxz3xBpAKuYL
w2K38ub11+JExGA42v4vboImI8vlR/bJP+Sg2eGpRRh3LDwN3RnmuiPoUejmtrSe
TSaj1ECmr9o7BJaugMskyWwPNUMjRu3CbbyX4Tk08tVb5wTqz9nFSchGieNLt7MT
F+wccxLGiTEYmxMHnlxuX38EvBTHCrXni7jEFQX1tyBMhXe0HZL98m+N8VLJEe7u
xLcFufwMaVE6DsQle3KKRYo7wBgL+Qk1aFwsUcYDnn9O8xyuGnZteFAaCZjzGNYL
RXT13k9b7gzf7cF9yd/ZVaNPzXy5nlLEwOPwrGhq7oZr691mBRShlesitCsP2zHL
WdMtYxaYgb44Ncs9FnLibn1BFxZwMz3fjDQaCNQ0j6Rw09poGMPKdxKn2XTKZZM8
1EPy6x+NwtXhKCcqj16T3VYP5BXoMWFMaMgq9NTIzsFf6efBI0hNOt2JaBnhmTIp
pLsLAJm+u8dPLDRBkGHiVFv9tJ6RCzatkOKK6O8CB2eFrPD4gs4ZE345EZ/ZiCYg
vGnoGHVI8Jvj8ZFURYXyjRtwdaKiflEwiOxezjohg8FXDglx4fo=
=NHWZ
-----END PGP SIGNATURE-----

--xq442etq3vta37us--
