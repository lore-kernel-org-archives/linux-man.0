Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474064;
	b=1hGHHvDjCoH3T2F8AvBheH+mg+Jqqgy5jPBDbFW8Ki1LxQp6C8elbUWsC6clt9l1RXHz
	 2J7S5ZF9IYm6tALvAHOgkMsJsMyq0hvv7JlhLjRaSQQcIeGxvVvkKHpkgedKyo4Wvt9N6
	 7OihYkDr1s35my0ZbcyOHkyjf78ZIjGrvTeLtRYBt9S2RLuD88TFoTGp3BLPSLoNDciXP
	 CvvuzYaEmk9lpVvcH4fLLEG9+GU+lCvrhQLEgecq0TAzRxkwr+jHmIIVDe7Z0EuxTtn0h
	 yZhdObPESudTU1N9nD1mcS6rmOFmfNn1qgB1+oac8I5lLus3MJEr3RkN7t0vFxfbiyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474064;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CHith9yd6tvtDbnPBT10mnUfKAuHoRvSwksrJx/oYog=;
	b=SETh/AAHoqZQEPbxaBHOoc7I6t5wGl7fV6uXHE2aK+TvW7S7LHonZ4EvUg8VhCEoe0yi
	 thHj8ulQrm8FotQCiJ83+a5Y3K67bjb3RBKokVR+iNy8wtsgfib356pkTzbEsp/koGndU
	 08nBDhjdbVRaZbkiwLFW+E4N/WdSpXQFHOBDOXkghs4pbWUZZLY/Y/hkhLRSKFJ148oqJ
	 wCCDyz03pDidP/TRnon+lcPhER/ldz6kN22U4Ij/rA/nAggZz0SoZZKbiaKLmHtoynU1B
	 VAKcopvXsWKEj2i3mvIKGVPawk4PMVvNwJeV8y7X1j5YKFJGjFHZ17Bacyu/XicMRlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ca8RS1F4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDB5606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ca8RS1F4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292421F00936;
	Thu, 17 Dec 2026 02:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474064;
	bh=CHith9yd6tvtDbnPBT10mnUfKAuHoRvSwksrJx/oYog=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ca8RS1F4yzA2YOaOzL4sLzWRtDI2xR02MmlkjAegNEF8IupdNHkskQNETyoFu8KXD
	 9gAHOi/R9hzvea3MZvWoR75DRNuqbcQVH2TYP9DzAxm3c/9Nk39CYxhUlw47ZB/lAE
	 HErtiTloeqX/LMleSxiQ3+k722v6oW0hNXbOW+Fzn7Ym//FcFOSQfY3/1mBmJwO/Pr
	 8P+XlRLiXWd4EvL0aONlis4bobCpxSsL1HFewkeEw/6XQQFw1GC7DxtajADn+Tdqvd
	 nQnE8H+H37hxWSsPI0pObMGj7zDju9s/pInjmK9FIriUSFihI9/f2PJgeCoQJnTwyC
	 4coA6L3p9SHjw==
Date: Thu, 17 Dec 2026 03:21:01 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_TAGGED_ADDR_CTRL.2const
Message-ID: <ayNHBk1v7KnaxldV@devuan>
References: <awridhhQozpMyTyv@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="xpyquesztbjmnmd7"
Content-Disposition: inline
In-Reply-To: <awridhhQozpMyTyv@meinfjell.helgefjelltest.de>


--xpyquesztbjmnmd7
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_TAGGED_ADDR_CTRL.2const
Message-ID: <ayNHBk1v7KnaxldV@devuan>
References: <awridhhQozpMyTyv@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridhhQozpMyTyv@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:26+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    I<support> =E2=86=92 I<mode> ?

Fixed; thanks!

>=20
> "The level of support is selected by I<support>, which can be one of the "
> "following:"
>=20

--=20
<https://www.alejandro-colomar.es>

--xpyquesztbjmnmd7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjRwwACgkQ64mZXMKQ
wqmk8xAArerw9Q0rIjGq4oDA6ortWrHVIyO6ALAzJgtnyeUKG8ML1o0g1kbJAb9s
WMlKDLTrOdwfZUtQYqFtakL9yKMgJqoDHcd0r9zfR+Eu3xnp64G30VZqMfV6uO1g
7zR6NV1K3OoAa2wiE6SeFv9m2TNAHuxNdBfft7VzxoSTvTiFe6M1uJuRtrXmJjqE
eo9n+XIIQQeSJQfOPbCckf8Gta3V46ujN/td0pi7G5RWp2IhUht0SLclJsr0UhLq
MORbl4xoBxbcryhAgl8RaqMtIXswwrfUq5HPVLBWPkQBpAY0pAsapxmXyfbHVLcv
P3XRDBwGpvieTi58jRBl1sy7Pz3SBHxXf16hhBN3nZS5D+aw5qPQTKgbFJDkR2G9
NSCtGIcctT7/OtIcOUN7BbIToscqXluicUe5b358OXuCo+0Pa2AXFFmlrBqSIpIX
URIFV03AjCM2PU4ikhOprqsacgCiwhDXM3GV3DrWDxtvsPrhGgRogxiQJZTAm1FT
QAoeI7VmTSpFyxYLW0cGK2txmtYYvjC61EK5n4V5+yYTOyHcmsWrUVh+ZZ+cldtq
a5206ESN5Ttvd6TpWl0VDy/BXxkikVK1et6Nyb6eNyoQm9/1fEqa/emxdC6FfAM/
XOkJCxirx4efug4eRjjaIOZCQLF9By/BA6C80WI8M2RkShI3S64=
=JMny
-----END PGP SIGNATURE-----

--xpyquesztbjmnmd7--
