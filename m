Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964237;
	b=P3xPqn/COujNjEeA4c6n8ohCqcWihtCMeZepUZLgXK0e/YGPMOQFRHt35Hv11P1HMESV
	 /7uZoxrbBLlQeOKGjYGnFB52o5MX3i4oI2oQr6eCY6RYV8/1qQXudqcXdDQ+mHXDW7amV
	 KlvqNCqLuPMMk4r6ewQAQLsVJ9VPPHabxHtqnHvvAd3rgNSLPEMCX9nuuLKhOKaHclWB4
	 87MlEzNJB0sfCe9BCdjk0TJAttOpGqVaPlqrBNOHmyZFWzYQbRBSP/Afa60EDqY8lso2U
	 Q3Y9e4vgtlGB7f8bJpmkNZPb1frcLaSiiLtEUC1+cwzCKBVnGlab3wFpNQiitOwm3hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964237;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bawj/Tv6i+J1rCdAVV4AkuPXipDmZXnlv9nEG+dJbEM=;
	b=vfezpn5bmSQ4UGVAaq2ywFm4cNl+5wZDn7idgcx1HTo3LrMGQmQBFWUreMnmYydJN9QZ
	 9vulupES2lOffjsE4wQPc3O/IrIckYs3pZHRQUUVndu7KsLeC1sjTsFd4IrDv0zTxo6Di
	 Qrw12GR5wZ9F42TzCHe4d0at16rbV4Z5aJpMw+lyosbIt9VJEyOi3BRB6wQ4D5YoyHli+
	 wqBSsHDF5s/cANxRviGYCswZapQHQoprZ7lUqBuPa8743nMSYIiRFtJORuxJWTomsHxYr
	 JHf1ltIszovg+x0GnyLQNLdboEDIrH/uiUxHyCKnsexLfrMl3ipgd7psIEfnR+ZTtIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iz3tv2o1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E607606A31A
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 18:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iz3tv2o1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC25E1F000D9;
	Tue, 22 Dec 2026 18:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797964237;
	bh=Bawj/Tv6i+J1rCdAVV4AkuPXipDmZXnlv9nEG+dJbEM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Iz3tv2o1Q7AwECTrCIrsotlIb+mL5V659XRdX9MWl/dGc+ygYr1nfxnwaB6Lg2NPB
	 tWdjXaaR4Cf6NaDYDqf/uXlMF4l2Jt0WYEXGITa11DrfgXbCSE8xL2/uK1+2nE6rPR
	 eyVIBbAn078bxW+1CbO7gED8kW+rdHsDutf+hybZDjGP0HPoEPH99EqrXDIifbiiKV
	 sk6Oih2HPBwG62614ItYupN5BLOGNmIYsIJyZIIXyiU0DQD/4NgnFIA6wHoMdOBxwY
	 P1jOsNrOCxuHiOGiLHkScDJz7THluC5+4BzLQ1qDDOoqecDwbiwPQN3Rne9r9AOEXO
	 MGDIAE65uvvOA==
Date: Tue, 22 Dec 2026 19:30:33 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org, 
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page fmod.3
Message-ID: <ayq_ptq_2A--GUdi@devuan>
References: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>
 <aybnVAKC9nCspu12@devuan>
 <aydiAQ3cZzrfaFPu@meinfjell.helgefjelltest.de>
 <aym8gqUpdDpW3lbt@devuan>
 <20261222180044.isjjk52z7rvhqqui@illithid>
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
	protocol="application/pgp-signature"; boundary="f4lbmcvecjykxzto"
Content-Disposition: inline
In-Reply-To: <20261222180044.isjjk52z7rvhqqui@illithid>


--f4lbmcvecjykxzto
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org, 
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page fmod.3
Message-ID: <ayq_ptq_2A--GUdi@devuan>
References: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>
 <aybnVAKC9nCspu12@devuan>
 <aydiAQ3cZzrfaFPu@meinfjell.helgefjelltest.de>
 <aym8gqUpdDpW3lbt@devuan>
 <20261222180044.isjjk52z7rvhqqui@illithid>
MIME-Version: 1.0
In-Reply-To: <20261222180044.isjjk52z7rvhqqui@illithid>

Hi Branden,

> Date: 2026-12-22 12:00:44-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
[...]
> > I agree this is bordeline.  At the moment, I draw the line at the
> > point where there's an operator; if there's no operator, then it's
> > purely a reference to an identifier, and thus I use bold or italics,
> > according to whether it's a constant or a variable; if there's an
> > operator, then I consider it an expression, and I format expressions
> > as code.
>=20
> That's a nice bright-line test.

[...]
> > However, being a manual for programmers, if something could be
> > considered both a mathematical expression and a C expression, I'll
> > probably consider it a C expression.
>=20
> I would not bind the discourse of programming or even Unix system
> operation so tightly to the C language,

Tangential:

Funnily, we were discussing in iwyu(1) --include what you use-- recently
about POSIX and C++.  POSIX does not support C++, and it's not clear
what POSIX headers should do in C++ mode.  For example, iwyu(1) wants to
warn when including <stddef.h> for NULL in C++ mode, because ISO C++
recommends <cstddef>.  But then, you get things like posix_memalign(3)
declared in <stdlib.h>, and iwyu(1) might wrongly ask you to include
<cstdlib> --which might very well declare it in C++ mode--.  But of
course, POSIX doesn't recognize the existence of C++, so if you want
posix_memalign(3), you need <stdlib.h>.  But the ultimate consequence is
that if you're writing C++&POSIX code, you most likely want <std*.h>
header fields, and want to ignore the existence of <cstd*>, because they
only give you problems.  And <std*.h> will continue to exist forever.

> but I am an admitted iconoclast.
>=20
> > I'm open to discussing these lines.
> >
> > Branden, what do you think?
>=20
> There you go.  :)

Thanks!

>=20
> > > Otherwise, everything is code and we can forget about markup
> > > alltogether.
> >
> > As said above I differentiate code from simple mentions of an
> > identifier when there's an operator; that is, when there's anything
> > other than a simple reference.
>=20
> The use-mention distinction[2] seems salient here.

Thanks!


Cheers,
Alex

> Regards,
> Branden
>=20
> [1] https://nhigham.com/2016/01/28/typesetting-mathematics-according-to-t=
he-iso-standard/
> [2] https://en.wikipedia.org/wiki/Use%E2%80%93mention_distinction



--=20
<https://www.alejandro-colomar.es>

--f4lbmcvecjykxzto
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsqwcMACgkQ64mZXMKQ
wqm0cRAAg9EOWeiBq9tsf0HvsEMUngrskH2kA5YWkzVbul9gNKsjkqswBhQmkQNi
SgDCcSkiCfTfWk8rIMAdRqwMtEw/eQSCnNm2ws/tKWR+XTk2QuF3wVbpEdFPRXiU
WJFSpvRX+Ba0lPR3BkyTf6DPncgmBZq2Fziq0plsDIHto3ebnDMMr8bS715hwJLX
ZEH7CDA0sXYKZyvh16JA8y+XHWTO7NsA39SVoyFEyYG+zivSePvWzspBLIQA2jfY
eH2O7lDE4EasjpsNstuR/ZTKr0airfLTgajPo5wi9l8zwL0pAyd18aeOmccGuD/0
69UU/BqOdGzmJXDDpiryoAeLeyT+qTz8HiyYZki02EbvDpWL7nBmIYIhynUmyRfB
zbRLfYnKAlEKwAwGJWLGZRyo/eT+7ZiYCWHV1CeEhd3hTn5hLHg9qQoUkazQJHhz
tqkCGRsUEjLpWXWE8kT6OWdUJF2aRLq6JCD4Ca7fgRNq5nr8HtzrRfb0eV3MW4Q+
pXZeWZfrKMfENXwLe+zkGKoj5x5xKnYTG0/8rb7uHP8BGynsRpczS6SLMPKATtGZ
Ts/Wy746YIR0PBlnLzEgXA+RdfKogW1Jqk9l34PEe0H04F8PifungcWgw9CstRSv
+iwi5c89p5F1c2qcnTS8ma2f04XlxqDKg/Nc6kHmWiWPAaF8Z+k=
=sZQY
-----END PGP SIGNATURE-----

--f4lbmcvecjykxzto--
