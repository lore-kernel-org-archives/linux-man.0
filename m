Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952574;
	b=ypaoJaih1l4Uvlidb0UiEzzk4v9b3orPs6QxztXfvZ9gmNxch6AXBk6wcZikwitJyiR9
	 r63NaYiTYnkyUyeq9g1YjXhH2IaqjxXhsME3txiNYtRa+6kMO5gevcc3aJ2r+0ttXluBU
	 5wGM71IL+7M17JbXbjs2wiA9dLIoudqBhSt+bd2hKn6GJvR79YLT48Ep7Nu93wSVgP8zD
	 lhHap0Se+RDMymyV5nxdBNoIh4znnnZFcPfheINDqGrwUKOHLZq0iNAX+hJqckRfEZXIP
	 Vpl2rMEmJVEEKxB3+bvtj3Gr0hoc7C7XDIeCBQzUizk+i/unSheKo1diXdt6AzJbCWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952574;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OuDS7lYjRZB/zbRfguhz7WHmp1UeoiodqutKUTSueh8=;
	b=Du/N/nEXWo1YaRd6otB+jjuP3BBz1pE5xUkiVux4vkvWyOITa4N0+y/4fMygHtIHv1J5
	 QC2T1oLp4cM1Mz94cXdS1oVThKfrtx9e/8nNGEI1rzw7Ys0WHw105bhvdz7cp/v6XEreX
	 MrrXPCG3h3v3ieht5gaCaTxDjtxDj6i73XdToids5LJyEuEkiia3c3aX0+nP6xwXWX0Kg
	 ny2x3lSQ+F41k5pMSQMDioIg7tWQXnMD+kqsZyztZc0dcXgWZl72p0DWD5XwqEeLGVh1j
	 c4tnsGDPy1qrNvOVVmVO9HeZI4AE7dhl0IJ+FytDcotbF+E3bLwbzX+EWg61/ZyN+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY3+j5uH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC056606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY3+j5uH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33FA91F00898;
	Sun, 29 Nov 2026 11:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795952574;
	bh=OuDS7lYjRZB/zbRfguhz7WHmp1UeoiodqutKUTSueh8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VY3+j5uH14BYkOv1MEPgbWWczgxQ50/2yv6C+fU8FrMccNlMySBVOlCtHUbT/hY8D
	 LpLAzsMKiZDFfeztGNZy8FUqhzJ6hsrz2btNT67RbSYHTs1xEUoLGuQej8e90OA3za
	 Ud/BzktIQo94SR7kmUKBuduEu7yPVOnX73qbOUTW58yh6ayxTx2cVEO0lROQ5ajEB+
	 l+C7Q0CrSZhNaAp0LqdcJZtY7GGpbFp6+7zyKxh/hTekuzghn85cd/x53GtcRhtb3R
	 Kk4JUPqiuSJUWGQyJdQteR1fC/sP33AxMUBeQn1kNxjaVAQTX0LtyHdjp5hN59RMbO
	 AN1U0loB8Ac7A==
Date: Sun, 29 Nov 2026 12:42:51 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <awwPspp01wVmg-uc@devuan>
References: <awrid7oX0LiXuqjo@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="gsozmzvuu4fe5sky"
Content-Disposition: inline
In-Reply-To: <awrid7oX0LiXuqjo@meinfjell.helgefjelltest.de>


--gsozmzvuu4fe5sky
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <awwPspp01wVmg-uc@devuan>
References: <awrid7oX0LiXuqjo@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrid7oX0LiXuqjo@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:27+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    0-13-951294-2) =E2=86=92 0-13-951294-2).

Fixed; thanks!

>=20
> "This was the successor to SVr3, released in 1989.  This version of Syste=
m V "
> "is described in the \"Programmer's Reference Manual: Operating System AP=
I "
> "(Intel processors)\" (Prentice-Hall 1992, ISBN 0-13-951294-2)  This rele=
ase "
> "was formally described in the E<.UR https:\\://archive.org/\\:details/"
> "\\:systemvinterface0001unse/> I<System V Interface Definition Third Edit=
ion> "
> "(I<SVID 3>)  E<.UE ,> and is considered the definitive System V release."
>=20

--=20
<https://www.alejandro-colomar.es>

--gsozmzvuu4fe5sky
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMD7oACgkQ64mZXMKQ
wqmxcw/+JArPPjZ6iu7PhtPzqMVHAEiVEqf8hIHky4/8qoLCpTRIsCCXpksXDnRG
35LjGvxD7Rywo1ii5/r9fiaG39KIGoqgGubbv5PpQbjjV7/mOggWZcB7IuLuyYF9
HRNyhAxGpa6sKaJV4nj7XDB124LCr7OrLo0ZcMUKP03KkEmtl0khFUEm7LhDu4aE
tU91xuZhExi8XWzsGqn7k79tUMVRErgYnstabk72JVbNZpNB25ADbymWmt+R/1wD
5lGeZ5VU02Q1cd3yF3ejNH/ObpXIcLliypi2cC2gaIjPWz+oNo746U2A15fexNpi
V5qho43M68IsJIvxdiB9IAVrFjcmNPp4EZaGzWp8QynSdaXEbkl8mxC6CcNUXs2l
n7oRwQV9KoB/GHFGQCUpCXor+f4PoHpWQBKhzRIrFqBSRdlhGFMeBg5sUqZ1i1VP
BI0w73a6sTXGiAgsstSFO3aLVQ7D77mEL8SWRXHjSjg0C10StkqCe8kyzIBicaFs
v6CLxB8eWEwaW7WVRMyk8fVTTAQHlQANUqBISkaNk1/36UYPKPQ28bnDq3mQ9Vmt
v02Z5DaXOUrbiS8nuSyNBVDRSIkVlC42auFKah9Js+EcHCOwtwt8cU9AnpKVlMUG
f/tGe7eF4X5NBeJRdi5gWiIVqa+h6odfcHfHv++agjoFZbHSlo8=
=R2hd
-----END PGP SIGNATURE-----

--gsozmzvuu4fe5sky--
