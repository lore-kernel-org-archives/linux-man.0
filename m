Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897234;
	b=NmNvQy8mdPk2sULZ0slHgLP0zWNTtLYRdWNdowPWeYlmali9UxGfyrwoftxkas8udciQ
	 QRK7Cq2+sltJcE44xrXw2fG6ZxUfNrmp6nY5+H3J4qq9bDCNyFooR+SyqUYb7JRyJCDCC
	 ijqW89RiQ8tfS8/+2uaPTyu0VHlTxKTnZ/GU3b7itpskSkwcEfxAbHtGfFsPOLn+Dj+cx
	 y2ydfGBgRtA7k5zKffjDZNfj0WyCYLspapF0RvwH+hjIcwFiMCqEW3U6wqTFqrGiUp+CY
	 u5sHzRouOYmVjOBihxn4OVSAZiCBkH/mqWmbKstNfLfzQuGuDDL37pHt551V3uH49jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897234;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6T3xwOdDNOExvgCc8PqnbL8X5sPHhqU3ofZBX4HKSU4=;
	b=y7h+coYmLgU3j3PaAHv0shNs70B9f0z+LKgF5JcEUmKTVqt+qSrHqaso1FQoKNSHX1X3
	 Q4eCIBTbe1vDIMOIIOsz2lsT7EHhpBeVVJ/Pxe8VFRREDHIgDtSVcOs8yIEXonSX9k6OQ
	 cwaGLWFJ7rg+ZHJhM21GXUTDpts0vdoSq7kKZ3ggUf+ZAOpojoZZlZC49M3Npbd0VkW8t
	 5Wa4ZQwJ0sjWp1VdqQ6pRMrZ4HkNDrleok+5wYc01QGCeH0ApkjG89IkCaAPLcmwamY4K
	 3zYzN7pK0ZPThHxhv8IBDM67eCrK4FqXNbZig7PgNxzPssdZsTYDP9HaJptOasOzstA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXws3InJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5382606A31A
	for <linux-man@vger.kernel.org>; Mon, 21 Dec 2026 23:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXws3InJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A462E1F000D9;
	Mon, 21 Dec 2026 23:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897234;
	bh=6T3xwOdDNOExvgCc8PqnbL8X5sPHhqU3ofZBX4HKSU4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JXws3InJgLyNbX8W/0o40oUN7PFmxjaGH5bLbQS82VRNcgz+3UDVfaevWrmE8Z9Jq
	 K5RxO3iqZ9VRU1Hd1bgbzu5lBAb315RDX5qX8pD/pjevzFGww0IMwjzw82HaKN95UL
	 HoaoSe7CivkoSjhqDGkpy6yHC3Uzb5Jwi9sWbCR1xOhhl+iRjzBxXOVPlCi57KWVOU
	 3IsVQ6aO9Tvhy47sjDBc2En1UmYXIgMbmTilI2oIJITGR9QQ3gm31W6cUzEG0PnHbh
	 KAT5n/gFDny4UT4dwAIaHJO9CLnwQ69c7vzhAWfsvc84OsYy/P6il0qBbGxj5V89RM
	 nco6ZSyVN+VzQ==
Date: Tue, 22 Dec 2026 00:53:50 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page io_destroy.2
Message-ID: <aym64Olpjiem8rjH@devuan>
References: <awricoQ0CNARgIaP@meinfjell.helgefjelltest.de>
 <aybsZh9oTRFk4q3D@devuan>
 <aydkI5MSNFX-B9L_@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="vxde3cy5zz3cqrlv"
Content-Disposition: inline
In-Reply-To: <aydkI5MSNFX-B9L_@meinfjell.helgefjelltest.de>


--vxde3cy5zz3cqrlv
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page io_destroy.2
Message-ID: <aym64Olpjiem8rjH@devuan>
References: <awricoQ0CNARgIaP@meinfjell.helgefjelltest.de>
 <aybsZh9oTRFk4q3D@devuan>
 <aydkI5MSNFX-B9L_@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <aydkI5MSNFX-B9L_@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-12-20 05:14:11+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Hello Alex,
> Am Sat, Dec 19, 2026 at 09:43:43PM +0100 schrieb Alejandro Colomar:
> > Hi Helge,
> >=20
> > > Date: 2026-11-28 14:17:22+0000
> > > From: Helge Kreutzmann <debian@helgefjell.de>
> > >
> > > Without further ado, the following was found:
> > >=20
> > > Issue:    In the synopsis the parameter is "ctx_idp", here the =E2=80=
=9Cp=E2=80=9C got missing.
> >=20
> > I can't find this bug in this page.
>=20
> It is present in all distributions we support, can you double check?

I see it in io_destroy.3, but not in io_destroy.2.  You sent two
reports, one for each, so I'm not entirely sure if it's a mistake on
your side or mine.

Let's wait for a release, and if in the next release you still see this
issue, please report it again; no worries.

> > > "The B<io_destroy>()  system call will attempt to cancel all outstand=
ing "
> > > "asynchronous I/O operations against I<ctx_id>, will block on the com=
pletion "
> > > "of all operations that could not be canceled, and will destroy the I=
<ctx_id>."
>=20
> helge@twentytwo:~/texte/TODO$ LC_ALL=3DC man io_destroy | grep ctx
>      long io_destroy(io_context_t *ctx_idp);
>      The io_destroy() system call will attempt to cancel all outstanding =
asynchronous I/O operations against ctx_id, will block on the completion of=
 all operations that could not be canceled, and will destroy the ctx_id.

This seems to be io_destroy.3, for which you reported this in
a different email.

	$ mansectf SYNOPSIS man/man2/io_destroy.2 | cat
	io_destroy(2)                 System Calls Manual                 io_destr=
oy(2)

	SYNOPSIS
	     #include <linux/aio_abi.h>    /* Definition of aio_context_t */
	     #include <sys/syscall.h>      /* Definition of SYS_* constants */
	     #include <unistd.h>

	     int syscall( SYS_io_destroy, aio_context_t ctx_id);

	Linux man=E2=80=90pages (unreleased)         (date)                       =
io_destroy(2)
	$ mansectf SYNOPSIS man/man3/io_destroy.3 | cat
	io_destroy(3)               Library Functions Manual              io_destr=
oy(3)

	SYNOPSIS
	     #include <libaio.h>

	     long io_destroy( io_context_t *ctx_id);

	Linux man=E2=80=90pages (unreleased)         (date)                       =
io_destroy(3)

>=20
> As you can see, in the first line it is "ctx_idp" (last letter is a
> "p"), while in the second line, it is "ctx_id" (no "p" at the end).

Yup, I acknowledge the typo in io_destroy.3, which I fixed last week.
You reported it in
	Message-ID: <awricgGc2xtTqM0v@meinfjell.helgefjelltest.de>


Have a lovely night!
Alex
>=20
> Greetings
>=20
>            Helge
>=20
> --=20
>       Dr. Helge Kreutzmann                     debian@helgefjell.de
>            Dipl.-Phys.                   http://www.helgefjell.de/debian.=
php
>         64bit GNU powered                     gpg signed mail preferred



--=20
<https://www.alejandro-colomar.es>

--vxde3cy5zz3cqrlv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmspvA4ACgkQ64mZXMKQ
wqlHSQ/9H8G+a6J4gMmr3QvcERskUUSwOlBRoN3BpZYM/prxAaULGKwyxjc5R9Ob
FRfAB7b3UtswcXT/mGqeywfPSKEILP9XBxo4BLJu9OHfuJ1ps0uKid/QXwKwNXa9
61Ab+e8GbJE2BG6DdRqK7rEMrKvPb3bEo02pdHejXiT/Jp+xVkR+yHszC5hXwrRp
8l8B5EejGu/5RO7aOAXqgPYH2YBWuSazh17XxxUX8Cj8fIm44Gwo5MvEY5PBAC7F
/Yv0B6ytw+2VTz+XRHTJA+xxoSksKvRfMbk0KaQ2GkIvbqKK71X8PYD55aupR2Po
UWDgjh6CgjbMuymJN+DzuoAsqlQk4XjANafWBG3rWp1ZJMtezzqlEn7DcBskHqv6
jrRp/a+5QpONzgsxKn/dMYV3X2/5R1ABLU0R5hnqeGai5/7ZYeMA28bKNmhVrljz
UJKC2R/9Aa591fTGxy6FWK1FF7iTmpzbZQimabOuisnWItLYremQ+jRlqeTnXvZI
5kklEnByBGwyJxvACxlGzFu7RyQEbst0nTgiKP3M16MVsTKyj7Cmv+jBQe1KRxhC
y+PA5ga/+T0yOR33cO98O6DDVsq0pjS9vkk6U3+q7cDDXvrV7xT4nUZTWEZNqVoS
VF6/cmzShlgWCxf4jM1szXWRRvyk41DK1ap9RuwTbK4/X+FeWS0=
=A5s4
-----END PGP SIGNATURE-----

--vxde3cy5zz3cqrlv--
