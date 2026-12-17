Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473845;
	b=Xt0CF+OJMr3wYm1nS+C9gjSlEJ71itYV4IGdhaVWReztHO+0OlxWFsID/dBGU3iMqwUf
	 r9Epa7PAAoX0bljxpCHSs5gqeQlTEkJ8TjGa3tDmrYhJBy4yIAxw75Naqh+TUwvSUAfiN
	 jpbRd2NEkBU66Ir8FN65I3dd2mLyz4uvOBR36ispw0Ofey+Mthnk5XUP+mJagzt794H1Z
	 Ze66j2d4aPMFm8sBPcNeSPfMAh0u0Fbom6hNNcw2S8gUs+btzB4f6G0KrFzUlcmQGTB4L
	 K4sOKTvqtp0f5h9dz8toe7YDwOcb5wlKdF3h3ifbU/iLjOJPoWse7OYIO6pSMUyfbAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473845;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=g/YTgerHz5Btyf/ErKrIALqDMQ8G0jYGlgReyWK9E58=;
	b=A7Sk23rwGZAi0SkumdRp1WOKCJXbo1KpuWUZyljshMjDJKNs+LdZ1xUSjj7VBLzkVX/8
	 vOpS3KjoWh7haNOYws956GhdTuE3N96HdnnAd0YPFEJwvBLLsmlZc5CoFADwsL2NdtGrE
	 PvGKLNFUrK9tG1dvyWwbkz4QWUYKa+0wwUbPf3bY3YswCqnk5qBtTM3PXChUstdsK4/BL
	 gJw8IZzAafUctxT65yXi8GyviLMqCjjMt3p69BoA8H/gWqPYuxVoFCD/Qeo2C/0ltiffb
	 0rA7sI0AsOtiUiYYoDzTf90rNCRuzcnZVy5UbnTmgStrb+xcT63tmHiyT+1UCKAR58Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwUp1mfs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD437606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwUp1mfs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672ED1F01565;
	Thu, 17 Dec 2026 02:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797473844;
	bh=g/YTgerHz5Btyf/ErKrIALqDMQ8G0jYGlgReyWK9E58=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FwUp1mfsbAqsTs6gp/gEu1zzgpkQ3CLG0MgWuxfI/JICsZ7T1cnNdTe1mMNA1fWmH
	 I9g6An7NvUFw+FYeg4hSmUeBjRaR/d7wMdRma7AJWpgVciA7SqI4ypbyws6N8Or2NQ
	 0MlYWyJHR2KF3R56l4iwEy/u563Uf3TTUnzVKHt/A+jpOUhLAMiIZY7HIVSEuE/6SH
	 Pcny+OBs1oHRnskfTEdOlSFu+89Mv0iR/J8tJVaDFXkYIuABkYCpzG4IDpcQCHbcBd
	 n9kDrs77rH8HGXFTNUPFkaa/59lRr3vLjI7e77hG2sgDBfo6hUVC+78A+CqDrhszhF
	 RB1gPD8lX6D4A==
Date: Thu, 17 Dec 2026 03:17:21 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_UNALIGN.2const
Message-ID: <ayNGJH34iHbRT0-S@devuan>
References: <awridsknW5Y_Zj0l@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="mnroc4vzb6zguvka"
Content-Disposition: inline
In-Reply-To: <awridsknW5Y_Zj0l@meinfjell.helgefjelltest.de>


--mnroc4vzb6zguvka
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_UNALIGN.2const
Message-ID: <ayNGJH34iHbRT0-S@devuan>
References: <awridsknW5Y_Zj0l@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridsknW5Y_Zj0l@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:26+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    on Tru64 =E2=86=92  on Tru64 UNIX

Fixed globally; thanks!

>=20
> "Alpha also supports an additional flag with the value of 4 and no "
> "corresponding named constant, which instructs kernel to not fix up unali=
gned "
> "accesses (it is analogous to providing the B<UAC_NOFIX> flag in "
> "B<SSI_NVPAIRS> operation of the B<setsysinfo>()  system call on Tru64)."
>=20

--=20
<https://www.alejandro-colomar.es>

--mnroc4vzb6zguvka
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjRjEACgkQ64mZXMKQ
wqlNbQ//Y0a25YgvqC54xqbD2Sk4WXud0jLhLF32rQM1OK//JVhHr4QVd7RLq9TR
W7p/XQE5f+WNKEM73/VfqNY81usoxDmL0J1Lk2p4N0Y3fIf3J8xb2eo/hQBOOITH
7grKmcIrqB4UevRpJFPkShjSeTD84hC1mF4mCkNeUgdVfmdOklTJUJ8+bTh6pGpA
b7Jmt7vz09aEupwNpO29fN7Cwdx5hZ69YLQZIq7xHc4IR3eYFgqtEvhRT1NQaTuk
vs8zVXRQciMrVoCN/if/EywPola6oCVUJcuNg2Pt8V5GJrvrKEvthgniVDNzFcF6
Q6WRwe76ua0v7hR4byi0ukYRVjpx+u7Xc+AXstphDeMRy95rSlDBxANpqzbrcyxy
cUgai+mwYpthDBsgRe3KzYobb3kor+YniNSwqVVmk5bjkiuLMsLrw8j0KWEpXR35
hW2NWElVdxIfxUn32WYkq5CNJVbdk2rKjXo6EQqIwdwtR1ZBgoyfD6Ch/r2c+gAS
yUvwV7DU31s7oUg5sSvwsFyDGo2ix/HKRyBUxVckmFTbKYYNqcTWme3Rwi6OKymh
Rop/BctucxV1LQbH3ZqszbZTJrFcLgLXY+a3P6Nc8y456MdQLZdo7BfGpTuRPwza
gP1y8tNHtJwak3f4f6rpvuZDimss2pDEtWdpFfvufeU3Ng8shw8=
=gmNZ
-----END PGP SIGNATURE-----

--mnroc4vzb6zguvka--
