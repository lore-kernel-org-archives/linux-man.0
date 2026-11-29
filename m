Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952211;
	b=sFDbmUk7/6ACtaMZ/nSQQZygEB/XtV3NdeJu/f9NtvIrPp6zLmn9AGN/2O8KKaIU7u2B
	 4ITv942mIeAERP3KktxQ+kYYQM8jIbmbdE9T46PaMurJ1O9+j7gZh8FMliwPJn7CRarU4
	 dDyfST7c0UFMuByv655yitX0sHfkyGezbzTO4S4R13a/1c7luxEQGI3MKP6exsqENHkS4
	 D7wu50PL6VVCQrg/2RnIEilV8vwaK4U453+vgfg3YdzbkTM7v3ZIEDT+C8uGxn/H80ARv
	 I/97DvzRRx9OKdIas8y9qV6GRFa3q1UkyG1y6WskWzWGHL8ydtC0kMyDXil9n+WIOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952211;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xOGM7bXdUW78Jgmh0dGTV2Rys6vWtIgKu13L0HsRYbA=;
	b=KmkA0MlSIQj55YAwZ33/y/juXUty/AJFaotkHyoApGbelOL2L9V6BOhAQUGrB3vy8VQn
	 PlwW/8ujdHfGQQcyEsTGvBEgB6eELN5jWPqIS3Vb6ypNbmgF5QfKSq9Hx7zha5g87ppVP
	 X+B2dDiStkn9f3bFjDKSSAhr8RSHBPKp9K/0pyvkfaYsz1UvsCoZGTO0DGyhNvB7XI6pt
	 zYEZeGei//X2N2kacfMduuUTYSOwQH/CqndXi5lGcFK7blp9XJZDCNXYCZ+puRL3Ngtix
	 QAHLg1oX/TtNPFhws7XLGGVr2AJGkhBIKZvPYOv791P3xJsd4M9e2BXKWbWbUcjrugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqqHZGf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3B9606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VqqHZGf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2321F000C1;
	Sun, 29 Nov 2026 11:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795952211;
	bh=xOGM7bXdUW78Jgmh0dGTV2Rys6vWtIgKu13L0HsRYbA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VqqHZGf718FCyt2JurkVP41THj3VAh2+pCq4oxMyRD8asjd/XtmDkg0P3GKd8HLIq
	 AziDkkjL3TcVZJpp/6tBKccRAUm9r40AfbXcRJuDeyChxMMneDXq6kIF6Dqs87fWXW
	 tgrvhHE6MEFoHxsQLFKnxdOmYz94lN1InvzcBDACa1cjwZCruDT88jbj0l1AfPZTHH
	 XXAnWO01cQ1AN1OB0ust+3JUYcmdIo04T9nOYUM91sDszfrfe/AvZm9EatUtdg6Krq
	 AFzJaI9vHRpSFHgRcgcVdDKNolQfQx1SSomqvYryNsu8t8Qs5G049gkkawH48rBG8d
	 6GRxEZTCrq00Q==
Date: Sun, 29 Nov 2026 12:36:48 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page strerror.3
Message-ID: <awwOR19iU1ij4Bgp@devuan>
References: <awrieDbtQ3hOyxVP@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="5u7rv7zzwfrvt2uc"
Content-Disposition: inline
In-Reply-To: <awrieDbtQ3hOyxVP@meinfjell.helgefjelltest.de>


--5u7rv7zzwfrvt2uc
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page strerror.3
Message-ID: <awwOR19iU1ij4Bgp@devuan>
References: <awrieDbtQ3hOyxVP@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieDbtQ3hOyxVP@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:28+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    The title is not understandable any more
>=20
> "strerror, strerrorname_np, strerrordesc_np, strerror_r, strerror_l - str=
ing "
> "error-string"

Improved; thanks!

>=20

--=20
<https://www.alejandro-colomar.es>

--5u7rv7zzwfrvt2uc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMDlAACgkQ64mZXMKQ
wqnoiA/+OvpNnsrkcDI8LDFWQ0t+lyIgVU9ZE3V2xRaGdXpwCHYZaFIHBWWb+cca
LX1RtBaDh0zNhiQopq5r2iWrGgpScO7GooGh3Ww+ah8/jZR3/mfEfatu2XJcjiBP
hlLfTM1zTxuUQNsM9qqazq1lZ/vD+N8GK5J4hO509TFjPsTZ2605ttUjp3Oe3VSs
tLyU7gNBonj23Ex0HRjTvjocwtpcdg6n0EzX8QmDIF1tr6a01toLbHfUFxyJMcU5
OGxTY6Z/W0qdFzAaE38LwPXRRRJiphbUjIXbYjIGV8mi2Bn/4OtOyyQ/j+9881nS
dGAfn75R00nqnre8ZLhy5YKNHPwZTnCxp5B3GgkAnJEQccz6TsA/Kv/ut6CdmHTt
mTnlY0WlcwjYJGbVcrSSd33paAOEMHBGms11QBrU/vFY0nWLTemqaETVdT41tDni
ARKqybxdS09zoRNlafx6hXH0Lq3wO3TRdCKdos1SMcvVFKn4s+N/+u5t0lSawq/X
LASzoqUNbF6VS83xd9emeFYJUxN1U8FobyTNorBFU9qktgywFg3kPYIkKzetYkHa
ZPQzP7ZU+YYoFICEzwF5jMhUyG419+GGbZf4c8Su/PJQ/7O70tMzo/sagI8d2ABQ
66YXo5GAj7SPvMdGbusUe37ppyW1Wddo0gJFLktN0a6OuKNrf04=
=hsAE
-----END PGP SIGNATURE-----

--5u7rv7zzwfrvt2uc--
