Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474103;
	b=y51dXKZVhE8SC7dv7Tq/cVFhUJRhj+ZeeGFshJGyGdIyqDnANdCoBe+IEnhthHLWYv6I
	 ZRCA7QCCUuicQFh4t+tS6g78p+1UgLmj2nREFg1eXs5XY4HT4h55ed6ZOW8U1uREAt3bc
	 RjOzQhoVIW0VuyNBwQ5Qbxk2JO6RVgcPSsacpE/w6aAmYLfn9cRPw+wUXCiMCVUz04YWt
	 mu/Qf+joFgUFBwIT10KqoYpf9s8jHuRPZlfNr+OlJyfRXmkKieWQQeInb5Icrg7cVqfYf
	 AAt7lODVmbhw4evXY4cG6/5U2+nxSxCf5foHYfhQotnyz3N/a/GUxHiElT2Te7ZFJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474103;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PtaWcrRMTMvfk5Tb9M87VcPFNLoqJ9KmEilyVkuE+vw=;
	b=3vFDVJURaff3M/n5OJ4RprRxkJKuatBL3B7TUZeGDFrjqbZBcXh6Ep0yGOH3C8Pw8SrQ
	 UZXRNbxSqCP/eH3roYvt5BmD638XhA+D5hYHUmcj2+KvJO94LfBSPL7krZwx2qgaktBdK
	 iIv5KNIyXEK3sPJKe4IUKgQBEvbBAhhgHQyoVhf+xUES5h6p86Phv5YH1wdhyLIKU2Hvc
	 7XqlS9OILkyvnyhOfxnpqa0Z2AlSeVyi5DC8bIBWa7/wXXJFt3wSaH7EiJB9W4JGvE9yU
	 IiMnMASxsnyYu7iJjh/oaZSFjpcqhX2v6+SyMm3XyOfzO1hM0nbi9JhzT8fnp07Jlsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIZb4LC2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C21606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIZb4LC2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 958901F00936;
	Thu, 17 Dec 2026 02:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474102;
	bh=PtaWcrRMTMvfk5Tb9M87VcPFNLoqJ9KmEilyVkuE+vw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HIZb4LC21jInrh02MKRO3+px63TxF/0zRUJoamBytbjurbsHbGxccbhgLb0SiCR80
	 Qic0SpTkdNu9N9Z3CVr5EPjGksPqCJpW8d/ULj+yeEt5v5SRgJbDFkEBCZQG5WrzFn
	 Niy8ZUQdnfT95gRNYmSu9OCjP6JGBk1WtxvE41SCDZHv+fsLpVzFXQ3BjrkRioEg9h
	 3tpebxtaw6Plf/xGAFioobMv2EKa2wayBWjFe/fcMiEFhkUhiYPlNVT1mWCLIFxzvV
	 mbXulBTfXDlXDXTnjAGHQTDxlfr9qJbF8J3c5DaIvJQFX1E8Lrs0eyOCkmkgq1htFF
	 mIPSE3SJNqyag==
Date: Thu, 17 Dec 2026 03:21:39 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SVE_SET_VL.2const
Message-ID: <ayNHKUjfDcYG758q@devuan>
References: <awrid9udZFpe8TTA@meinfjell.helgefjelltest.de>
 <ayNEBjr9bFkte-Dj@devuan>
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
	protocol="application/pgp-signature"; boundary="pauwgdofx4y3qypo"
Content-Disposition: inline
In-Reply-To: <ayNEBjr9bFkte-Dj@devuan>


--pauwgdofx4y3qypo
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SVE_SET_VL.2const
Message-ID: <ayNHKUjfDcYG758q@devuan>
References: <awrid9udZFpe8TTA@meinfjell.helgefjelltest.de>
 <ayNEBjr9bFkte-Dj@devuan>
MIME-Version: 1.0
In-Reply-To: <ayNEBjr9bFkte-Dj@devuan>

> Date: 2026-12-17 03:09:20+0100
> From: Alejandro Colomar <alx+linux-man@kernel.org>
>
> > Date: 2026-11-28 14:17:27+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    kernel source file =E2=86=92 kernel documentation file
>=20
> I've applied a different fix:
>=20
> 	For more information, see I<linux.git/Documentation/.../sve.rst>.

BTW, I've applied it globally.

>=20
>=20
> Cheers,
> Alex
>=20
> >=20
> > "For more information, see the kernel source file I<Documentation/arch/=
arm64/"
> > "sve.rst>."
> >=20
>=20
> --=20
> <https://www.alejandro-colomar.es>



--=20
<https://www.alejandro-colomar.es>

--pauwgdofx4y3qypo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjRzMACgkQ64mZXMKQ
wqnPExAAmD8IT9cFMPEjnP/1sgldYbxbqFp1ixofEjhF2zynkCtLCmVU7sDd5tzh
qfHsXjYhMixjsFeOShG+47Jy7PxvqfE5nRPnd/nnQP5HZJUypHqwGPXPLBKIG+NQ
t4Q0ssqGDO/kIM7itagOkijQuTQ42PLrECvprGG3aNp1w+9MVljfy0KE7sUtVa/T
M7H7su5mlrEs2K+ab/V1yx1IEYAfhgQxNrpx81v0nrvz7mKHQOUkOIwz6DZAtHtj
nG7quXVvmDJBwxzaCBqIuy1kh7n1NfGn3wj8ibHq31HJmIZk4HYr2jtmkjd2T7as
/3ieKaP1AE+I0KYUYT3ATiiMVFilizZAC62g8uPAR78qy4X2aSP9uJ0xi8edaRQR
Eso2U3/22y7ereF9jl2SH48E2Ct8mnLFvb5UtgTpm8iOdcx6eKCZlmaUwRj2LrgI
Izr8K4a8DtHn0sU/J7Ou3J57eadFVBj2A2UzJGIwxyVaIAthYF0Azmt3uC/Ppcg6
1+h+oPB+fr6zezadGdvdaG2yTpi+xT3t7paRRZjWCU3/rY14QXyoeC2lD31IBfr/
pM5nnq8gWDMqvC1FauVGttC637JD2lRBbACkzxaQycVi66hry9bSmFdvblqK9QuL
bY4swYx3iDLIZ3o9Vzmo0aMZ6SK464VJ79Uw+D75WSJ8vG+spz4=
=dAgR
-----END PGP SIGNATURE-----

--pauwgdofx4y3qypo--
