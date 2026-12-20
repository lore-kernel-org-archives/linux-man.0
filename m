Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743108;
	b=G+N7WYxIrhHZeOomj9m43KRzMryK26ssYVunrYnmhgNPnuQMjYW/jCFQi/W+FXZYibMq
	 drA/EP0AGUXkWJOw/95qjLDqO8WhrWO/1FSzHJEI9VNA4HCIMuzy7l2PYo95nq0LpzPKU
	 mw+Sb0wbyq6bLAP8KfYUoOr4oNlVsn3Bwmznq/wuhHCVrYFU+XBKhAWqn1Y0VbnwuXBpp
	 tqRvnlBPQKo9M8H5jjJg0TXBW6OJj7kZanBb1NFl0vYHpsaFNaOgoG2DgMq2Mf/IO2xWo
	 4AoUT4GsM1nzvk8AjeU6JQqCmMpOPizGMMfxORbaqdZ79btphh9wRehJFyxZtt/FxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743108;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Mime-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Public-Key-URL:
	 X-homepage;
	bh=avyGDu25xnKx0aB+K6kuU959rJNjLKZOgn8jKg9y/QE=;
	b=y+YV6jh1PHUZP3lIjq04l0loNyA40EcJW3slu3DdIuz8Ft3FQhehDZ3jtDvijGR4hzfI
	 ivqL3w1zlwDD7sdgA7qZ+X+yDAbSJfPKkpaGW2zHTjW/XCaDjOfM6mvenm9K61in2o6Ux
	 6sZx7fFjObWk9U67FtClMqbmHJr7x2KV8flGWZCKjfCjHVSo/bUqu29lyIH/fq0iVuTXk
	 QNBpswydcCXfkCgk2urmI0xaht3oRwU2Fnb8QiA0dgO9Y1M6tkUTAJEyvUSxnBwrvkiSr
	 2f0auCv5neUewQ4zp6nPgLnO7vxGgDqb02MN23vlkDJsyUXoaJzqCZnY6j5iwmIyorw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=JNs7fPdw;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25570606A31A
	for <linux-man@vger.kernel.org>; Sun, 20 Dec 2026 05:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25570606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=JNs7fPdw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1797743106;
	bh=avyGDu25xnKx0aB+K6kuU959rJNjLKZOgn8jKg9y/QE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JNs7fPdwhcACUhCyLDh+yhye565YEQMR7c1G04W+l02skDOjid4hScy6T4uXdBrOP
	 rsjopkFyQwWRZVX9dkwK2q6lJyqStjYgTAkAq3LVoWLr0USR/UNuROVCkXY4pd2OmX
	 eWwkusafuPgKk9J+4FkcvrQivR2gI/V63XW2ODU9dnedUYT2GOJwXH7g4X4/GF+Q/4
	 K8VakztR21r37NiUoHyspgM77npnCJONiuLwZV8npRWTc1D3QXc0D5hMbl3mNCE+jI
	 SPTol3iikHaOmZLxN7O/ecNFDXIAXYocntI2nKkIvYmxrIpxJDhcZw1xqLSnaYXa4x
	 jnrPh5D4RIQYQ==
Original-Subject: Re: Issue in man page fmod.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002005B.000000006B276201.00254142; Sun, 20 Dec 2026 05:05:05 +0000
Date: Sun, 20 Dec 2026 05:05:05 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Subject: Re: Issue in man page fmod.3
Message-ID: <aydiAQ3cZzrfaFPu@meinfjell.helgefjelltest.de>
References: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>
 <aybnVAKC9nCspu12@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256; protocol="application/pgp-signature"; boundary="=_meinfjell-2441538-1797743105-0001-2"
Content-Disposition: inline
In-Reply-To: <aybnVAKC9nCspu12@devuan>
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

This is a MIME-formatted message.  If you see this text it means that your
E-mail software does not support MIME-formatted messages.

--=_meinfjell-2441538-1797743105-0001-2
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Alex,
Am Sat, Dec 19, 2026 at 09:22:04PM +0100 schrieb Alejandro Colomar:
> > Date: 2026-11-28 14:17:21+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    I<x\\ -\\ n*y> =E2=86=92 I<x>\\ -\\ I<n>*I<y>
> >=20
> > "On success, these functions return the value I<x\\ -\\ n*y>, for some "
> > "integer I<n>, such that the returned value has the same sign as I<x> a=
nd a "
> > "magnitude less than the magnitude of I<y>."
>=20
> Inlined code goes fully in italics.

I'm not a programmer, but I used to work in science. Calling this
"code" seems very borderline, i.e. this is a formular (two variables
and an operator, no assginement, no ";" or similar, not even a full
line). Otherwise, everything is code and we can forget about markup=20
alltogether.=20

Greetings

           Helge
--=20
      Dr. Helge Kreutzmann                     debian@helgefjell.de
           Dipl.-Phys.                   http://www.helgefjell.de/debian.php
        64bit GNU powered                     gpg signed mail preferred

--=_meinfjell-2441538-1797743105-0001-2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEbZZfteMW0gNUynuwQbqlJmgq5nAFAmsnYgEACgkQQbqlJmgq
5nCmyw//TVDGLjslQ1j4QXkSGHr4G9UqD0xq3xeD0a+RblZbIysneU4UEcx1mTyb
4kkw377FBxSkhSqIY4Ul/vE3IPpuyOj1e56ROrUEmjwCTldPvzYKsUBBwiQrY6Uy
HNyOE1wnLdzycJH731XI/C5Te5Z+La2J/W61XLJZ47cNmHso5fSrYiUy/lbbIPjv
7guRlT8NPM4dsAuId1QOAcoRblh6/D0/pDx+wk9oml0lBhwD009q7UIuHY7t1xaa
AScsqVQlJZzluBqbVov0jjTGIfbVP4llBNvq/9zZrH/aiVx6e6Nh897ckP7nVNAx
WCkrfzMCUOOfAuXsLRlKkRbaH2e8OtuZXFDx+rxJkAueTFL4p4jIvN2PUSoOhKvO
5MGly57ThIGEncDudrYK7+91ERRhciiGYWTWsUPkT7gXDlAEJ7/6fWqTN0aJWCNI
vWgdv/usRFd0VUKsuprPGZKQT2Rd+lpX9LmHomC3hbQneuJ7owJlIrexdtkmrbLn
ns+BxnTRoGxo8XHisSqKMCyZPFS3Q0tzJ9K+E6Z9OOh1CgBsX+oHU11/VlxaUaK7
lR3EL6r6udtfC60EAxvNsdAQiuCP45KcNX9KLRFpfYQTaGmouAyrdn1msVLw41/x
L+Gje0s4SgzpgxBmjXeblI5K5L/qcS7mzAnAZxcuS8EAQFZMg+8=
=XJwb
-----END PGP SIGNATURE-----

--=_meinfjell-2441538-1797743105-0001-2--
