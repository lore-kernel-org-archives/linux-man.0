Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600828;
	b=gHpfD2c5m+ov2IA62rzh2pRNecvHqKTDgu7AOFr7LzuUPGkKDJ3ry159IRTTz5pdK6h0
	 LF4iGzQf7ovIiyeU7JM2t40hvnxVgakpzIrMWSD0vfAJrMcwo1ksMnKCd7r8gWyfU0TVA
	 haZZRNjiEjdKkycmlz6rptvg/LeZfGex0kShTPhu2JytTYBngPjHJt/rq2s1Q8i0LV715
	 iIJUOiH8tZxsmYNE5YgnHQS/cbhDr5Wkb4ixoP1uZA8vC4tRXeESYxDhvQGhZxXUEQZj5
	 YJFLcKQ76UUedzY2e7S4RkLreTB10G/YWeLkOjH1mLRDnbmhriiKOOh6ZrLAL+aUBOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600828;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tDmquXNb2yuercveuk72OqhHj5WhnFCSjySWZlE6Wxg=;
	b=Np51+mxfCD9e/pXGlSxmb0y0iEyY9c/TKabRwGnd9m1i1tf1oD5tc9iHSTEqn9F0QSLn
	 gY21Pilo/2yClM3uhFwy1auqEmV5rZJ9YsOxRdLMqF5mA22bWx+v+OLsoDU8hE7iXap7N
	 TGmAmfdJScPpmFCJiHooFFf88UdpAzcIm6TLD1iJBQhKUoU9SwBsT7NexnQbvd4wHCjzE
	 myQBD6ylV3eEQyQax1qnfSwiwespa3PtreaAtYkvog6ZJzKwvVR2bZiXphKxVuykiytcR
	 sD9/TF+qkQI/TcwQldfuiM3LbeVVPXRCaP4kPSnOQlOJMjSAaaK5FmOjNH0s+Eu6Sew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrfPwCRO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77E8606A331
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 13:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrfPwCRO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD73E1F000DB;
	Fri, 18 Dec 2026 13:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600827;
	bh=tDmquXNb2yuercveuk72OqhHj5WhnFCSjySWZlE6Wxg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JrfPwCROf/q6flJ8NSFd7rFnxu02l4vr8CP4wZrfAmHvj4LJVbMo50plazGphVlh5
	 yuM7rD+TKpzxlyXE+HOCdZnqFusoL5WoAwBO4m6745tjeW9L2757x02Zx7WkTANrZg
	 2boU3WP+o8HWRHOoFwom+snB9uIJKPmQTDdNW0ohEcZqXtTuFnCYme36H8SDI9fdXM
	 1ZmU/v1WpcQgGiV05PxxKl+3PanRkeqxMa/4VUNh3mj+DAf49zSG3GOUnTVdPuMkLV
	 xdxw8onUFfYO9FHMh7Mg0EC1foEpfQtV+WOLLOSA7oEGv3eHCbEtsVzda5vQRGiVs4
	 p6ON2+TP+0pbA==
Date: Fri, 18 Dec 2026 14:33:43 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: "MR.sed" migration kit
Message-ID: <ayU0Z6EHwNgOxOq7@devuan>
References: <20261218131443.nff3x3xsu4hjmvrq@illithid>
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
	protocol="application/pgp-signature"; boundary="7tg7mnjgx63gsvh3"
Content-Disposition: inline
In-Reply-To: <20261218131443.nff3x3xsu4hjmvrq@illithid>


--7tg7mnjgx63gsvh3
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: "MR.sed" migration kit
Message-ID: <ayU0Z6EHwNgOxOq7@devuan>
References: <20261218131443.nff3x3xsu4hjmvrq@illithid>
MIME-Version: 1.0
In-Reply-To: <20261218131443.nff3x3xsu4hjmvrq@illithid>

Hi Branden,

> Date: 2026-12-18 07:14:43-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> Hi Alex,
>=20
> Once the preliminary patches are merged successfully, the sed-driven
> automated migration of all man page references in the Linux man-pages
> corpus is ready to go.  Because the changes are far too large to submit
> via email (thanks to vger's filter), and because such a thing is best
> automated anyway, I'm attaching a tar archive of the scripts I've used
> many times on my private branch of man-pages's master branch to test the
> procedure.

Thanks!

I have some doubts about the scripts.  For example, let's look at the
first one:

	#!/bin/sh

	# xref lacks suffix, page lacks tables

	render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"
	pages=3D$(git grep -EL '^\.(TS|so)' man/man* \

Why include .so pages?  They should be unaffected, right?

	    | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
	$render $pages > before.txt
	pre=3D$(cksum < before.txt)
	sed -Ei 's/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:graph:]]+) \(([[:digit:]][[:=
alnum:]]*)\)$/\1.MR \2 \3/' $pages
	$render $pages > after.txt
	post=3D$(cksum < after.txt)

	if [ "$pre" !=3D "$post" ]

You could try diffman-git(1).
$ MAN_KEEP_FORMATTING=3D. MANROFFOPT=3D'-d AD=3Dl -r HY=3D0' diffman-git;
should do something like this, I think.
It would simplify the scripts very much.

	then
	    echo page content changed: >&2
	    diff -u before.txt after.txt
	    exit 1
	fi

	rm before.txt after.txt

> I aimed for minimal cleverness in the scripting; the sed(1) scripts that
> do the work are (occasionally) clever enough on their own.  They're
> simpler overall, I think, than the ones I submitted to you back in 2023
> or 2024 or whenever it was.  It finally occurred to me that I could
> eliminate the use of labels and reduce the use of brace enclosures by
> doing some matches to filter out lines not of interest, branching to
> the end of the sed script when matching them.  (That's what sed's "b"
> command does when not given a label argument.)
>=20
> Given the size of the Linux man-pages corpus, I think there's a chance
> that the resulting PDF will be one of the most thickly internally
> hyperlinked, _human-maintained_ PDFs in the world.

:-)

>=20
> Let me know if I can be of assistance.
>=20
> Regards,
> Branden


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--7tg7mnjgx63gsvh3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslNjAACgkQ64mZXMKQ
wqlclQ//Q4SbMDvIX8FJrC/M7z8ZkV8kdefGRY+1nMdLGPM7ZUjRzXXMQqqefHi+
VjNvu+0zQrz7/+G4YvlVEop06NP3x9wXecc4HKJ50/Gqw4mRiU4iJgUlSqdxOw9a
kN4YQOe/e1SQWmJmLujR4tt8oXXqLTdVLNdOUnjwhmqWLPxiGGIC6tlfFOgKec79
XWSr4CUmWytrKROBMA3tdmcbUXFGgjjzUrjElhHPTsHh3FhzMBDnUrEbnQiM/r7d
77RyOQydUhOna3nwNi6vrPm6/Rj0yqcr6RDCPMTkqlrYz6tUwyIhNWiMIsdAF1cT
5gzuR1G6t6328lkmh+y68Z536TdARglFQNlBLL/pNhLFcqmwgq1FMATLZiuSJUPC
s40hctOFdtevGu/yC5dMEzqAx+f+s8VCY7B8kxLoRtAS9W3/tw34GQZ4UyBEWqhz
XbegrDhN38xbu28paCKmfEGsYMjCrgLg8esPBJ2Xvo8Rf3c6eAJKBaG0n9LVkkF2
Df+t78vTFz1nj8RRLq6u3Brk24mmzdiYDmMajW+WbXM+PRRP+9JLdkjm7TDwdlyK
EHxIPic2MGY08WVyGR9pP/70RJJNCG+Ip4HX/L/tmqD4FFzKQU8NQtTylpimh59/
Hr7+KGIUQbJZoiNQA1hAN5y29/On7ZjF+lBKGj7OR13eDo9VwOA=
=T73C
-----END PGP SIGNATURE-----

--7tg7mnjgx63gsvh3--
