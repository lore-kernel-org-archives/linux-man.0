Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627434;
	b=mi+fkxAfTG6nc4Wd7Ld7weL6Q/zVLKuYMi3vZlD6t6Xzw4HMIQCK3Oqh7ZuadmiXWx/S
	 eoyiLcoVOWXLeKizUU06G9QVZOwuK3H7D6uO8NCzocPUUrAUXnLMw8mr/p/pcBknXDeGw
	 klIZMTAJ2yytI6JX/4qqQTXhIGAu6i/GBh0NdsLsOizc6sssQ3DpOVym3LYRz4YI/Qyec
	 NByQZb6KCX3Cj5LGTxzyyDWNwFaOQmxuT66aCkQAW5r5EqOhXQiFfEGHTIKfok9uybgq5
	 jC5FBD0bQDzqpXsrxYBXysPQW/y/rWfAQy3Fy3TYAyLqvB+Bi1X2qzvXntdyftOkcpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627434;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xLGaJtL7KGeUQVCPIzHLW9GTq5TseUKaeM5ZvgWmKVs=;
	b=kiXhpan1oOgO/UVcQFENA+MXpvNjk8pzFKCrXXE+KYKGN0AG/RSqz9qQNkVqFVQnNHMP
	 tKmiYebETR/urOSpN8oKcwF71cDhGn5xFmvHMaWv7wm4Qdzm+wR1PB2/XOYFZd+lfGrfh
	 t5JXQrEbVzD9Dw1MUc2+4eYJqklMNjS/8Tw5tiDgIS+eocRilbAN64oGiFn0z7s81/3UQ
	 98sM60eaFylDZhpoCBC1c2RNs04rjtoWtbauPMeewTnmAaLmDe4M0NY2JOHDHHDZ9TfID
	 9ylWCHE6Kr0qdGOmwrc1gyBJgbQmftEulVAMnb+n+wkC6dXU4afiqWyQAMcx0z5X/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUHDQR1a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0B4606A32F
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 20:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUHDQR1a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8F51F000DA;
	Fri, 18 Dec 2026 20:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627433;
	bh=xLGaJtL7KGeUQVCPIzHLW9GTq5TseUKaeM5ZvgWmKVs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UUHDQR1aqz2NA/afv19WOgHqg+oOY6nLmoNNRiIOp7OS/RuqN/W3eebqFQFpl7O2y
	 41stnxq5jB9Qqf2J940hZyRBiQryeRUPti9FpgTbhTiEdTQQV9FsqH4nfkghJdoief
	 q6unMxl8T4dRAwA60vaOFEcgGOGnfBza+ysjUrD9UrAwoqc9YNuO1nOiaZ4tncWcPK
	 /BVeDkWuQvcyQgD5pDE8caXTBCSb7ygfdpVR8WxTsinhZO9TvKfPppTaNqOD/vqu5L
	 cHK0wI9hpVYJlbca10Z3gQkFud/MoYBoBUrejeBZPMwhDSHip16sIWnmfuRPIuKHS7
	 WyqAxfxD+Fvrg==
Date: Fri, 18 Dec 2026 21:57:10 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: "MR.sed" migration kit
Message-ID: <ayWbxdwVCtnYixUE@devuan>
References: <20261218131443.nff3x3xsu4hjmvrq@illithid>
 <ayU0Z6EHwNgOxOq7@devuan>
 <20261218141935.pf4dloz5a6utd5pj@illithid>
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
	protocol="application/pgp-signature"; boundary="rxgo3epeyy3paqj2"
Content-Disposition: inline
In-Reply-To: <20261218141935.pf4dloz5a6utd5pj@illithid>


--rxgo3epeyy3paqj2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: "MR.sed" migration kit
Message-ID: <ayWbxdwVCtnYixUE@devuan>
References: <20261218131443.nff3x3xsu4hjmvrq@illithid>
 <ayU0Z6EHwNgOxOq7@devuan>
 <20261218141935.pf4dloz5a6utd5pj@illithid>
MIME-Version: 1.0
In-Reply-To: <20261218141935.pf4dloz5a6utd5pj@illithid>

Hi Branden,

> Date: 2026-12-18 08:19:35-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> Hi Alex,
>=20
> At 2026-12-18T14:33:43+0100, Alejandro Colomar wrote:
> > I have some doubts about the scripts.  For example, let's look at the
> > first one:
> >=20
> > 	#!/bin/sh
> >=20
> > 	# xref lacks suffix, page lacks tables
> >=20
> > 	render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"
> > 	pages=3D$(git grep -EL '^\.(TS|so)' man/man* \
> >=20
> > Why include .so pages?  They should be unaffected, right?
>=20
> I'm not _including_ them, but _excluding_ them (from transformation).

Ouch; I misread!  :)

BTW, what is .TS?  At first, I thought I had read .TH, which is why
I thought you were including .so pages in the same category as .TH
pages.

	alx@devuan:~$ man groff_man | grep '\.TS'
	alx@devuan:~$ man groff_mdoc 2>/dev/null | grep '\.TS'
	alx@devuan:~$=20

[...]

> > 	$render $pages > before.txt
> > 	pre=3D$(cksum < before.txt)
> > 	sed -Ei 's/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:graph:]]+) \(([[:digit:]=
][[:alnum:]]*)\)$/\1.MR \2 \3/' $pages
> > 	$render $pages > after.txt
> > 	post=3D$(cksum < after.txt)
> >=20
> > 	if [ "$pre" !=3D "$post" ]
> >=20
> > You could try diffman-git(1).
>=20
> Being the groff maintainer, my instinct is to eat from my own bowl of
> dog food...

:-)

> > render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"
>=20
> ...thus.
>=20
> > $ MAN_KEEP_FORMATTING=3D. MANROFFOPT=3D'-d AD=3Dl -r HY=3D0' diffman-gi=
t;
> > should do something like this, I think.
> > It would simplify the scripts very much.
>=20
> Not all _that_ much.  They'd then need to update the $PATH to find these
> custom tools.

I was hoping you'd have it in your system.  I guess you're still on
Debian stable, which doesn't have it yet, but you can install it with
'make -R install-bin', which will put it under ${DESTDIR}${exec_prefix},
which is /usr/local/bin/ by default.

After that, it should run just fine.

>=20
> $ find -name 'diffman-git'
> ./src/bin/diffman-git
> $ ./src/bin/diffman-git
> ./src/bin/diffman-git: line 86: sortman: command not found

sortman(1) will also be installed by 'make -R install-bin'.

>=20
> > 	then
> > 	    echo page content changed: >&2
> > 	    diff -u before.txt after.txt
> > 	    exit 1
> > 	fi
> >=20
> > 	rm before.txt after.txt
>=20
> Since the scripts seem to now work, here's something simpler than both.
>=20
> cmp "$pre" "$post" || exit 1

diff(1) also returns a similar exit status:

	$ MANWIDTH=3D64 man diff | grep Exit
	     standard input.  Exit status is 0 if inputs are the  same,

cmp(1) seems meant to compare binary files, so I'd use diff(1) directly.

> > > I aimed for minimal cleverness in the scripting; the sed(1) scripts
> > > that do the work are (occasionally) clever enough on their own.
> > > They're simpler overall, I think, than the ones I submitted to you
> > > back in 2023 or 2024 or whenever it was.  It finally occurred to me
> > > that I could eliminate the use of labels and reduce the use of brace
> > > enclosures by doing some matches to filter out lines not of
> > > interest, branching to the end of the sed script when matching them.
> > > (That's what sed's "b" command does when not given a label
> > > argument.)
>=20
> Correction: I ended up with labels anyway in scripts 5 and 6.  Those
> were the hardest to craft.
>=20
> How about I send you a revised archive with the following changes:
>=20
> 1.  Change go.sh to use the `cmp` method of difference detection.

I'd prefer diff(1).

> 2.  Change go.sh to pass an `--author` option to `git`.
>=20
> Is there more that you'd like to see?

I'd like to see a change using diffman-git(1), assuming it to be
installed in the system.  But I won't insist too much.  :)


Have a lovely night!
Alex

>=20
> Regards,
> Branden



--=20
<https://www.alejandro-colomar.es>

--rxgo3epeyy3paqj2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslniAACgkQ64mZXMKQ
wqk67RAAtaUrueKHcRgBKxEDkCN3lRP8RrX4lGRCOD4DeojFe3NsXVCN8uEuPpm4
dRCZuBd66zfxyCtRk7VEsry5htpNN2xlHYlUYnen9vfPgX6T3DS+Ve7kmTennk6j
9RFaQoLZVTjYbC+3TTs0PKuuqs35zUIAEgj/qNKrb4ubW9zyv2s3KFcPr+8nUQ3I
kQCwymsn/FdeNWQhLsJeB7kIKt5VHRQBwP7JkF5o/+RpUQupI/aGRY+sLs88Gevd
zxRyiO/6WRWMZJ3Q1TTto8P8dhDDgZRLfPs+WxKVsO9QCNjXXgYUBoCHdlERdw+q
1DF/FDwIsX/0YnL6q8yLhEkcbabuymMt4JD3iqvi8xWl/CZ4eHEosIfnfOv6B1Pk
AycTpF7BnpWFrrfdIbkhEZcUa0/n92bAPNoOn19h+Jdq43oO+PtNYFDBlr75onkP
9PyXrr4VtewgOOGIjC8OBNvDih3q2z1WJNAoNESDTEiF5Jk97pQjRvkINTcjI/b7
z48FXRLxogr6Hxf1nsdhNPPeP41QgloV6MsBejCUuuDMYOJf48R2ufc4nB4bp+WN
aYQxuQuLSlPDzL5xAq+ZP1YZgSVFHTPjlKJD4tL8C7LfrHXbkC7pdXQXbS7KPtbN
7BXfR4plwMXrbsOEKeAklngi66n+kZnq7Op7YJP0dY8YZ7z2ebw=
=VyFQ
-----END PGP SIGNATURE-----

--rxgo3epeyy3paqj2--
