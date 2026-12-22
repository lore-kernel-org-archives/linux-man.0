Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898209;
	b=TZ13JrDlVwPNevpMzMZMEJkDAR+CKYbotRQwRsqSWseHSxWxol5V0u/2NsG2kNP8bVT+
	 51zY8fcCEGEGwFyaYCuuPkzogYhTpM7zuEOWgOItTYHuZoAfP6vqI+hUrOVUdIc4AUOV7
	 XY5Hf3XEV1FEwI2HE0mhwZKjlek5f9hcOpHmFYc9a1wBhjfgBxFdmFSzDHMrndI6Z6Juy
	 qgaJa0haNAGkBNyBWxwnmbxhg3e4SSYbusXJyFWXNeurc+9s3/Lybn1ALdiAmes8X3h+7
	 qPw2hxe2duwMq6uMZ2QfdqDbwZ5Rvg93ar2K9v4uKZncPvJGjBJ2HJrq0s0xn1FfVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898209;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uVBVMIzoVBaZVXMqhYG/3ygv/7Tg0TqHOt+iU5EnqP8=;
	b=D/wb/pcL5yCyfBPAV/aOpo7pDKfGFHGnVNJwxJjknF4Out/wbnIDQ8HS36skgArYd7Xo
	 zgaMUzb7V8bditWIKjR1bnOwPQZ7ZRIqKzg2PBJM1Hh4rpt0XWLIrsEfoU9VHdp+T7nDe
	 +lqNUkjNIPIzpDiEO9nqvIepvZLWxlGG26G9bOTag6dAn5ZHmPDm5w+9MB7tQ0Aa6mHp1
	 oxZPeOZmAJXRlKOw/EQ9Ll6EWnaXxVV7oY8qz+9l8ZVmcvR/6N/zuums/dgPJABS6KdKE
	 b7NB6ZmqHTV+3SRKMtf8jegluFnDapldQ8TCm5aFrpdkW4cJ4uazXB3g/UdREQqMqag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbY5G7Z4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48820606A336
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 00:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbY5G7Z4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFB21F000DB;
	Tue, 22 Dec 2026 00:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898209;
	bh=uVBVMIzoVBaZVXMqhYG/3ygv/7Tg0TqHOt+iU5EnqP8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BbY5G7Z4WMTp+ktyyp5Qkl4ROqT2sYCB/h49OYnVsUJxDzv567OZftMtDZ4z66Sq9
	 oRY0NtlNNse2f10WLCJgi99K7ekfud+/m0HDHB0afe/ATzjdNqwU4AL/BQyWMz6BAy
	 IIhFU7bPLjoURFFl51GUpWe+SQBrlZt9lU74DQ6wryHFD6SFa4SaFvnj6iTm4XCiCz
	 pE9IyaDzUHD9gAnQTA6xixHTX+arkmULhENBFw3/MHY/rr4ofaSOJwnx31z0STukpB
	 bRczLqkXQbQ2YYqny+H9u1SjHlEU30Gu8hf+46+yEUoR6lMhxsqri0r++9OV0K/LyK
	 68v3xZM4mQQbw==
Date: Tue, 22 Dec 2026 01:10:05 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>, g.branden.robinson@gmail.com
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page feature_test_macros.7
Message-ID: <aym_NHBwmskZw_A6@devuan>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
 <aybEKUoDhzo_2Pj5@devuan>
 <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="xgysaw3rwn433etn"
Content-Disposition: inline
In-Reply-To: <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>


--xgysaw3rwn433etn
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>, g.branden.robinson@gmail.com
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page feature_test_macros.7
Message-ID: <aym_NHBwmskZw_A6@devuan>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
 <aybEKUoDhzo_2Pj5@devuan>
 <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>

Hi Helge, Branden,

> Date: 2026-12-20 05:00:03+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Hello Alex,
> Am Sat, Dec 19, 2026 at 06:52:08PM +0100 schrieb Alejandro Colomar:
> > > Date: 2026-11-28 14:17:21+0000
> > > From: Helge Kreutzmann <debian@helgefjell.de>
> > >
> > > Without further ado, the following was found:
> > >=20
> > > Issue:    I<-D_POSIX_C_SOURCE=3D1> =E2=86=92 B<-D_POSIX_C_SOURCE=3D1>
> > >=20
> > > "Equivalent to I<-D_POSIX_C_SOURCE=3D1>."
> >=20
> > Snippets of code are formatted in italics.  This is correct.
>=20
> I'm not a programmer, but this is very confusing, because usually this
> is a call on the command line, where you would print it bold.

This is another borderline case.  We could consider it code, or we could
use bold, for denoting that a user should pass that literally.

=46rom groff_man_style(7):

     .B [text]
            Set  text  in  bold.   Given no argument, B plants a one=E2=80=
=90line input
            trap; text on the next line, which can be further formatted wit=
h  a
            macro, is set in bold.

            Use  bold for literal portions of syntax synopses, for command=
=E2=80=90line
            options in running text, and for literals that are major topics=
  of
            the  subject under discussion; for example, this page uses bold=
 for
            macro, string, and register names.  In an EX/EE example of inte=
rac=E2=80=90
            tive I/O (such as a shell session), set only user input in bold.

This could fall into 'command-line options in running text'.  Branden,
do you have an opinion about this case?


Cheers,
Alex

--=20
<https://www.alejandro-colomar.es>

--xgysaw3rwn433etn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmspv90ACgkQ64mZXMKQ
wqm83RAAvlmk6YO7grwIN0ZHElZjPiq0PLNei+4X50eJaItYzSAf2RDLARb/Spn0
uvbvEkMs4wlRS0QiujOjdtjvpqkbyToLGmgP4gOyjFynQlFbPGnUbqLK/VuPEZJw
gvXL/awg1XJfEWZVEd/PCHPccctMU8S+ix/7CNlgB3I4tNpKc1710tyCJqm6RwI8
hh+85dK1VtJYWFumaVkVY98pm26j14mdAj4765vXcJvE3NuIOd1IxRvNSwJeBsCs
F48HzDAzkYKCBADRFdvBXuQFmonD6f9IccCoL1AtF79lwB1hCot9RLIzdvX+WZl8
Us3sXpb1pgHZXygFgaV1khYlEwAAAklbgjNwH7fak6asE+bH/nS5lJlo74OmOVej
abdNwgBi7SnETa3ch/juDMxupbVNXU65UeS7kqG0PdoXht9o4vfD01Cm/4AZYz1I
Pxf8J7pSvC2Q3Rzu3wL3ZnyAGKZPhN1E3OpFRO1qPWkTcDc3Hv+Coi2oTxbQTFqv
RkcZaECP3e4/c8wl7l9llXOSnSOaw9OHBu8xtvB0dCWAykzChEzWih/117ipPW0S
NneDFdh9GLsaulWMSqhsE3uoX50xov61CT7VqtWFrW0t3iUTARoKUts5svqJEh46
yF/527EzjSVnToweaIb6dWUFN4f/0mdbS2066T3AxEwgkO2C8RY=
=Yr7u
-----END PGP SIGNATURE-----

--xgysaw3rwn433etn--
