Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470530;
	b=jxH9YhmdVsEUZjWhYYYKLOY3qFqfcK0tpw8pFrrMg+wy+fES+KG6e0sgeH/kHahffxhw
	 X5j/ed3pfDWYLXFtu0aOMlII5b38SqfaFbHyLX1/ZFjNqJ7vLIG5W7VxnXD2veOMVBISb
	 6P1g11+Nk8503grxdzw1WQa0hi6Vg72gfNZC4iSq3DBppAvcP4WrbCrc9nI5Ny3AulaWo
	 bRsmx0OCs8041Kn651AfTqD9QrSzEGV/vPTNycSwYJyySimq6TE8jyKPDPzWGEjtOgh2d
	 4csqmzD1fiyfojhuYabIVcLkocJXRwM8nznNuG3O07LOy2KBEXg4wCClXAbpN15zN9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470530;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+PNYWr88t6QUJU77EaWDpd75Nc8aGPU4xlKD/0EpHOk=;
	b=N6P6MwKnrBmmqxqXGkaDhXhEMqc+ZNqFTJ7CA35JEFMZi5i7706OJTi0u0wKdtd43y2N
	 l+5ke9zWAT4sLh5sKhEZkdlWJMf6f4pYZtTJmpBfHo3/KndpdN74y0fZIYA3TEDkDVxEV
	 N7ifN+KjsMKykP6OK2sIjwfth2Bru/xwXgo+vcthmhjUi1mKY7vgbefBwQFcyshJhTBHa
	 wzaksrj4hp0FYkzzxBEfp5i37ew0kZFsdi7fGdW2vcc0MV8xS12VxqXkKWUQ7nfysAi5p
	 g1hlB59niIcE29iJ+LzOkb9PvNUNc0fMV20Y6TDURMSqbVsLQZsugun4zUpMe2HPsjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PU5asg5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C8606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 01:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PU5asg5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C320C1F00936;
	Thu, 17 Dec 2026 01:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797470529;
	bh=+PNYWr88t6QUJU77EaWDpd75Nc8aGPU4xlKD/0EpHOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PU5asg5OiE1V8fZTL/pZKpPOvLm56PhbD66/sakGJT0V2u82QanjBHMSiO6pUR2a6
	 cR+oBZI1z5Tl+WyGADo9NUIrl0FQfoBHH+NiC1SmCGn7U2RcE7ctVWS0D3upEYz/nv
	 JwTr/Z5XEKF3RzoUZVI0iJlg5XA30AaP5uRwRGxwSBLAmXv7BIuTPC9uJbhb9CuQ9q
	 zBIouDmy6R+aaVicVTYh9Pt2cfGxP+D7gjmmliL8Okxw8w7IxcEas+mdCCurNNT7GS
	 Boc5Q2dStq4OkcxBVM3Ew2iYFHXKbO6iQ2fVqWuaP0LgJmA5X8l3mOH9mGNT5la/4P
	 ImTMhu7wg22Rg==
Date: Thu, 17 Dec 2026 02:22:06 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <ayM4rv09iiad89_z@devuan>
References: <awrid5sxsLDUjECj@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="zw7k3tlw63huor6p"
Content-Disposition: inline
In-Reply-To: <awrid5sxsLDUjECj@meinfjell.helgefjelltest.de>


--zw7k3tlw63huor6p
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <ayM4rv09iiad89_z@devuan>
References: <awrid5sxsLDUjECj@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrid5sxsLDUjECj@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:27+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    The referenced page does not discuss the LFS?

It probably did in the past.  However, it now returns
301 Moved Permanently, and redirects to some different resource:

	$ curl https://www.opengroup.org/platform/lfs.html
	<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN">
	<html><head>
	<title>301 Moved Permanently</title>
	</head><body>
	<h1>Moved Permanently</h1>
	<p>The document has moved <a href=3D"https://www.opengroup.org/membership/=
forums/platform">here</a>.</p>
	</body></html>

The new page doesn't say anything about LFS, indeed.  Let's leave the
link, until someone finds a better link.


Cheers,
Alex

>=20
> "The Large File Summit specification, completed in 1996.  This specificat=
ion "
> "defined mechanisms that allowed 32-bit systems to support the use of lar=
ge "
> "files (i.e., 64-bit file offsets).  See E<.UR https:\\://"
> "www.opengroup.org\\:/platform\\:/lfs.html> E<.UE .>"
>=20

--=20
<https://www.alejandro-colomar.es>

--zw7k3tlw63huor6p
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjOT4ACgkQ64mZXMKQ
wqmvYg//ZANcq81cuskKRcT+9Y4ZnIC9ryrwkQ3MhacC935tmuEusVigsl74/IsI
HzKjXQ1vCWQePqrjrqEJ2jtYSWW+8mLIeQzCB0MgO3Fd7D8FEgMcdzFAF16JsKzm
iBwRdgYxx0wHwtsTACHmLJUPC0eZ+weQlkUACUE7iyfL3LSymUi5pRNh2cNEEViR
9ZPpkIyuKWmLJfMVIvgbczQPwkVyVRtKaRqbSK1NAOZD01Y6ds9ZXiPvcxB0fTTH
lICd4q7b2O5TV+6lOPD2AA0Bjf7ob3OMVwCwj9I3wMl3JkpDwXzFsApxd+RwrAij
LG9xWGixwD4+LNuNrmo8XkyFW7RvO9aheFov79Xy4OQnD8EA/1/iChHTKgiqqNwk
DZamXC/U7bbCWte7OFIxKgc35AblIWvC1rCUeugp9nkLm9oBnIBUHbL67IMrxX1p
SXuHzA6IUQ5gvf3LtK2aGxC0SmB9AiWD8kMfqGSv4QTQ9Ns8f/WaoXyXh2tmJvKU
b+4iNxysF0KCKKIPjRabm2OPHtltEtuVy/rjhkgPjfm0A6CZCjcbIDaa+qrT/594
zXRKP182RWKvM/AwgyDNW61zB+FW0zKj4dpaZ8yk22dFiI2jwjUiwLa6j7Vk1+Ve
Qe5hNikdWnul6yuDjf8fe1sHjgRn5NbrRGAXLLfX+RvUoPCiSG4=
=wRP9
-----END PGP SIGNATURE-----

--zw7k3tlw63huor6p--
