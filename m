Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897946;
	b=l32gF0sJmNhA25uyAfpzm1S5BOiY57vJMW6NUxDclre2TYnBtFer54t+27UzwdTUPOiN
	 Aob8g0tvMxjIHI7hbzo25VqSqlLx3GevNHtOGmzvnNoPaz+dR4TxhpqGE02+L4hWjX8eW
	 7GO2rXXxLySs72hpG5zaZ95qmMe39uB/RdVoKtJKXveN6NOGQfoiVS52dqw6fiLDfAFrq
	 1Sb4ECiCfip48zQLK1OtPBupFBrxn/pj+HE82YYhdO+3oKmHzehd0O4VLIKyfh6dJetAu
	 umD+dFqgCVHsLpniyqTCuonjtGFmasV5b0k6sKpVWsIzDEQQTZQi1m0S+IHdnVTvR7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897946;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NlUk6rM9ycdwMeFUJf0ENA2qR2utb6Ph+OD7PAX6w8Q=;
	b=z5t186YfppLLFZH4wfeWOfQkVJkZb16/DQSteUP8nFiIQ9tqB4cptG3VY1wCTgpXFt2A
	 XbdGMQTXaxZCtfoC2+aiEcaGSPJ+iKTMvZdq1PLab5Lms9oxb4h/VAeKlXYG63s5EVVKC
	 8sS0fy1ofU6TnieURLO75eCMnKDNdU4NxkWUFuiqz0WP7wyJWpQ7mT+ZXU/rE9SZowjMi
	 lTfYzgYW2vPwWTyqEorIMU/Y3jKO0U2r6KPMcg4ZciSDyHlxVaJHRhUhYeCj6RMBBaiKJ
	 UzjpTjDIeExITzfo9YEKda4KJZHlEn0THEEDoDNIJ+HigDmCc7OwaG6Ouzwxawn5aSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnqaNrlU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384E9606A31A
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 00:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnqaNrlU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEAC1F000DA;
	Tue, 22 Dec 2026 00:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897946;
	bh=NlUk6rM9ycdwMeFUJf0ENA2qR2utb6Ph+OD7PAX6w8Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QnqaNrlUC0zSV9BK4GOZ96QgLR/0RD11Y/6uC6ITHcBKA2G4su29usqEC/6i5Xt3U
	 FQGMqNA9rWKqUHhns83xco+OlTi/18EG/HTFt5pShHhNlfPVsg9NpNEBPLUkFzxNxb
	 wgmbJY8HBUqpYji9STFmEEGYNmhyY3ACfr45My4hi5MWjNXNw3t/DHFiNdBw2Sv6aU
	 iox9n9xBjimc5cqwOwHfRRqlWfzavUyBThscNnah8IWgawRU/Pbwq8vXZfQCrudJf5
	 E0YHqV/zYrD+emdooMsGl5VP24+xdXH3fgFmpEs+p5zTSTUjtlwt8dzg6XzVSe6ssI
	 dCgW6Jf/BhToA==
Date: Tue, 22 Dec 2026 01:05:41 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org, g.branden.robinson@gmail.com
Subject: Re: Issue in man page fmod.3
Message-ID: <aym8gqUpdDpW3lbt@devuan>
References: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>
 <aybnVAKC9nCspu12@devuan>
 <aydiAQ3cZzrfaFPu@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="36aqvantlnowsr5r"
Content-Disposition: inline
In-Reply-To: <aydiAQ3cZzrfaFPu@meinfjell.helgefjelltest.de>


--36aqvantlnowsr5r
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org, g.branden.robinson@gmail.com
Subject: Re: Issue in man page fmod.3
Message-ID: <aym8gqUpdDpW3lbt@devuan>
References: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>
 <aybnVAKC9nCspu12@devuan>
 <aydiAQ3cZzrfaFPu@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <aydiAQ3cZzrfaFPu@meinfjell.helgefjelltest.de>

Hi Helge, Branden,

> Date: 2026-12-20 05:05:05+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Hello Alex,
> Am Sat, Dec 19, 2026 at 09:22:04PM +0100 schrieb Alejandro Colomar:
> > > Date: 2026-11-28 14:17:21+0000
> > > From: Helge Kreutzmann <debian@helgefjell.de>
> > >
> > > Without further ado, the following was found:
> > >=20
> > > Issue:    I<x\\ -\\ n*y> =E2=86=92 I<x>\\ -\\ I<n>*I<y>
> > >=20
> > > "On success, these functions return the value I<x\\ -\\ n*y>, for som=
e "
> > > "integer I<n>, such that the returned value has the same sign as I<x>=
 and a "
> > > "magnitude less than the magnitude of I<y>."
> >=20
> > Inlined code goes fully in italics.
>=20
> I'm not a programmer, but I used to work in science. Calling this
> "code" seems very borderline,

I agree this is bordeline.  At the moment, I draw the line at the point
where there's an operator; if there's no operator, then it's purely a
reference to an identifier, and thus I use bold or italics, according
to whether it's a constant or a variable; if there's an operator, then
I consider it an expression, and I format expressions as code.

I try to follow groff_man_style(7):

     .I [text]
            Set text in a slanted (italic or oblique) face.  Given no argum=
ent,
            I plants a one=E2=80=90line input trap; text on the next line, =
which can be
            further formatted with a macro, is set in a slanted face.

            Use italics for file and path names, for environment variables,=
 for
            C data types, for enumeration or preprocessor constants in  C, =
 for
            variant  (user=E2=80=90replaceable)  portions  of  syntax synop=
ses, for the
            first occurrence (only) of a technical  concept  being  introdu=
ced,
            for names of journals and of literary works longer than an arti=
cle,
            and  anywhere  a parameter requiring replacement by the user is=
 en=E2=80=90
            countered.  An exception involves variant text in a context alr=
eady
            typeset in italics, such as file or  path  names  with  replace=
able
            components;  in  such  cases, follow the convention of mathemat=
ical
            typography: set the file or path name in italics as usual  but =
 use
            roman for the variant part (see IR and RI below), and italics a=
gain
            in running roman text when referring to the variant material.

And override a few things with man-pages(7) where we historically
differ.

> i.e. this is a formular (two variables
> and an operator, no assginement, no ";" or similar, not even a full
> line).

Yes, this could be considered a mathematical expression (as opposed to
a C expression).  In mathematics, italics would be used only for
variables, and not for operators.  However, being a manual for
programmers, if something could be considered both a mathematical
expression and a C expression, I'll probably consider it a C expression.

I'm open to discussing these lines.

Branden, what do you think?

> Otherwise, everything is code and we can forget about markup=20
> alltogether.=20

As said above I differentiate code from simple mentions of an identifier
when there's an operator; that is, when there's anything other than a
simple reference.


Have a lovely night!
Alex

>=20
> Greetings
>=20
>            Helge
> --=20
>       Dr. Helge Kreutzmann                     debian@helgefjell.de
>            Dipl.-Phys.                   http://www.helgefjell.de/debian.=
php
>         64bit GNU powered                     gpg signed mail preferred



--=20
<https://www.alejandro-colomar.es>

--36aqvantlnowsr5r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmspvs4ACgkQ64mZXMKQ
wqn00Q/8Drs9Q1fFQRFJXDiIYOfZ6/ZXOegRP6UJLjSsnfMNMIV0P36QIMhUp6zE
nIealKL1prMDp5UUYlqu+yGB7cAtRLHM3xmudS+BcgEMUfjOolt7uPYCaKGmJIpw
0r7ScbmZmCTbbmkC8mvGsMCbDanuPc5fDATppUPS+E2wTNWCN6XcpvZjWruOiXG1
+HC/nb+RYbsPltFMcKB2bQXdXyJX50BEPDgbRyHocSLFCWWV2mukEYKoyCS23xOd
oAOSXvL/5N5Be2X0AVaGQpvjV5XkUwhNLQg2CuHbVFb3mS8WV0JQfeDloU67r9tP
DqJ1vMK5Qnet+MBkF8ksYOG+7uaR5zHseO+cR0IEcneQWizdszwLMKYDaMKCkuz8
VC3VQILf8fKZBtfekhCwR4INjixP+cUb98vvCmi2GCQwtROINBTuzv822+TOtZvo
TDykldw27mHqvvEGTx9/6E1ugs6HepOaQrN1Y/L7niOQ223SwP2EfWm1B0B9jPnT
6WAxLhHKzDY5P/mRriIkNSgQ9vJ35OuMSdbb9an07lZF1bFndONmzcbpHOXfv2jf
br7VemMcMFg7b1BSYoNIjK86a0YtsHU//PJjcvyqI7QZK+8t2Gc6YR3Y0JCTy2hM
OjT7E5Ox1qW8iOa+NMfuoZhboyqIaI/6cl2guGKgrnMPa2E01jo=
=MaOq
-----END PGP SIGNATURE-----

--36aqvantlnowsr5r--
