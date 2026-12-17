Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467092;
	b=z23kSJRBG/fZnvmeX9QRZe1E1xRwcB/5+4U7JeShDBBV7jy4k223xOZG4VNxcrweSx9t
	 DOksY/vJZhdsIcmuHpN1b3lCbQ0jXh8+YFTEs1R6fDVyz8dW8lmLzAtlA7akqmc8xYAay
	 pJiPg939EwWXlcyZ8GEDwVOagNQ0rJMw0yaOm/qozD4hM0NClB7hbH6y379N5XbaBasPT
	 AEnb9SmWfn334POBgfIhXvtlM7WZ6EphJXRLlqo6xcY4vf+AZ2nWTEmH0kRSHw3Jl65AY
	 OA4O9MlsNhEB9ML+QbuTxA5k5WYkB+msnOpUHt2qLmuC7LWmaOh9qKxBLdrWfvgKpUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467092;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IkcuP0tymyyXvNelS7TO8LJKmzkvBc6hGWoH75BHsRo=;
	b=LQIZgJwYwxkff9i++E4HpcHuB2fvNpZJXcJBidlZqa0nJFQzcL+KtzKPFmF9XXFll/jl
	 U0jV/xKF1wLa7owfIwTLVvBS57qcZm4wIlKnuMnQLJDhyFgFRbcbonIQIeFSexcXLqDe8
	 fCdQrFiE++IcnfKlt0TNzP+ynUhhpPo0U32XnjSXa9Ks7EHI4bfI4Iaxn0d42NpcsAjBt
	 M97IF8TFyq5JVw+msEepOz+JfWQ8fKe4iQhD8lxLVVbOylkfKvUtYJJvxjljPYE2fu5o1
	 /LSXOX3Z6340WzMEC7uDs3w5RsZ0jRXe9OtBbSdi7u9TU26iuHN56edJdhC3jf4bTCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ia3Rh7Di;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58943606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 00:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ia3Rh7Di
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43B51F00936;
	Thu, 17 Dec 2026 00:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467091;
	bh=IkcuP0tymyyXvNelS7TO8LJKmzkvBc6hGWoH75BHsRo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ia3Rh7DifQBcc3zBBsjvJbSqVDm4XdKDcTjc8mw3I0OthYNtAW5o+scj741m77GEw
	 fXDKRNnDMqM8ObHQLg0Ti7Gaup3OE+ar/qV1MGhG2FUBkGfGWZnIcbrZfc6bOodlP8
	 tyocxIqyuinFun+QNyyfn2Q52yRm1YxG4I6DvMvqeggGGxWKVIMSh/WOlBpCBpQhUz
	 w4sMtRpQZjP9gV8DFZusRPmy0o1s7zlDu44BRYLmfZ7SZW+W8n/qNCqdvYo9IwRnW4
	 rqADbDMyHxwz55QXWKzFxzXhS+kl5S5hZYSFMgpNSC7mVaPjF/EqcjFjevIeN9rIZ5
	 NVhM0F6cpjA+g==
Date: Thu, 17 Dec 2026 01:24:48 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page tcflow.3
Message-ID: <ayMrv4uv_FC8XdiH@devuan>
References: <ax5GDvzIzDv95cZO@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="voxrmhttlu7whr5r"
Content-Disposition: inline
In-Reply-To: <ax5GDvzIzDv95cZO@meinfjell.helgefjelltest.de>


--voxrmhttlu7whr5r
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page tcflow.3
Message-ID: <ayMrv4uv_FC8XdiH@devuan>
References: <ax5GDvzIzDv95cZO@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <ax5GDvzIzDv95cZO@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-12-13 07:15:26+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Man page: tcflow.3
> Issue:    suspect =E2=86=92 suspend
>=20
> tcflow - suspect transmission or reception of data

Thanks!  I've applied a fix.


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--voxrmhttlu7whr5r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjK9AACgkQ64mZXMKQ
wqlN3Q//c1nRAzvtZUlo8cYgmvO1j66oGmLNogJttOElTNv162iSOxEuvbcYKe+G
NgqyZTysiVDkyo8L9jDzmredkslDOUjFWURJiC07QL94xuBGomwC6h59ZSR6aWys
LSBvWF68nD+4NGlJjDaVKN3bvufonqmXA+O3bbgskHBoxMW2yw507GBEHBfbOmal
K7IiVsOBLW33pnp00MD+gXPwIpIffTPl2FVw8lW4uI9ItPq26tUtdmMMBBV4pCbM
ZLHqOjzYnL7qSPYimKmZpXprUW5jxA5UbpPYN7zot7ZyuqDiL/FEz5uH0Ojo6v8I
QswnBImVdaEZU47hfQKzmCMksxZ1fNk1DAeWR96DGQhDBnmA/j0HcIoFhESmj73B
R33WHAfUBuxu/JQn0MhJ2zT3Kr6tCAVETYHj5XKJEWxEwHGmm1IoKxW9Q9C8ECxP
1l5RDZzjk3+wySwtQnP43baT5GfS3XeOv64Bp/a2VOdXA7LgB6MDSz9lpTj4Nw8v
ujqUkYYq/+iSQIPQeoFwHvTdSgDqZ8GmOng+gOiIY/kVsp7EIFH5H5BlhnO3QL61
/00b0KwWQ/0GRw8oEM8FBCulM6AUTDK2bunE0wzwbtpSYDQYt10S5uL55CEuD8RT
Kv92nUgSompkAeuTrzftZSy1AoTjC8rT8X+Bmi7S11Ge1Usy5dI=
=QLuJ
-----END PGP SIGNATURE-----

--voxrmhttlu7whr5r--
