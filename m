Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634077;
	b=rmFCMvS4LROy0H3f0YL/HWzkZjqHt0Ivk0isU+xcLNGOJVXm4fXtLivJMxTaaZC7oiql
	 blHxg1qwy/eReCiVJ6zk0UmGu9icc+mUqqRpR7uvseVGXxZGeqCzZbsMMGZaKFh34aTKn
	 KDvQL0+RN/CJbuawk9Vby5AeGrFcXY5/Du26X4oXtSdLCrEt44MhDv+Ex5bmQPxFvKf7h
	 Oa/HclosMW33Of5EHeC3vkBZ14kexSccGKfqIjLBX3pQsQulWqL9GQW1AL7K9PNalgHKB
	 +2ixl1iTWz3a0iUGCg5Zb5fPXMCtq/PlIw7C9aNI7kjAhruiK61NJFP8vzjjoPNloqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634077;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eD3NH/BhpUfEGiiwmKXS8gUv2W9EbAOtxNWzo0zQLH8=;
	b=yuRJYD0l1KqZOheR1A0beEjAjC7tbepi9+GzJbwL3Kt97lE/iU+GSXpiqkW936IlK43o
	 N+Ym4Kvwi6j04Q/8FLk38l2nkGttE72vO8jpQr6y++yY3IigyBogLJk+1u+4b2pEc0gp7
	 p7nsmILcvw7Z2Vj3yzcBuN5ZnYGtMF6aDizOTzEQAUi0NxHjdw0JXo1Q4EceWp2322/Jt
	 3myGjeEr2/BHqonPhu8HDpgYCOF657W1TsnCvDffPLbMm00c0VIAm3yTeq6bysTAFCEOK
	 m39DS7Cx6nZv2YoDg7Xo/Ey7pklA4dQMoMl+J3UII2yRtQKYMvbmI0cbDSvKoBDmkZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZ2Lv9Wc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54351606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 22:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZ2Lv9Wc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411A81F000E4;
	Fri, 18 Dec 2026 22:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797634076;
	bh=eD3NH/BhpUfEGiiwmKXS8gUv2W9EbAOtxNWzo0zQLH8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aZ2Lv9WcYN5PXT9Z54dr3EgxWIM3GTQbWq3ScSxiF+YLP+rQvHp5QMls54LETxzgc
	 sBgAYXhpQUcE9Gci/RL+Z8hWhFR2V+x5yyihVNqUyAgTtn8cLC4KZS5Lfc+Uodu4pc
	 aSgOobg+wSAnUzgfeVrMxO/ttZ5d2XkSjz/GWbi3srylDEbpCbu7I7WdIRaWM+THPt
	 4GnxR/sIAcc2zdeOfExiUmGhxORtB3vLecLXnn4FtUHwFBLqbh4JBF6NP+iSTqUhDe
	 uCfTXzz8U0EagDO2N+09KiKg/H9+0QPi9YxwzPIBajUtND43sIyf3tMNgGO8nQhitb
	 VV6j9kPh9zCRA==
Date: Fri, 18 Dec 2026 23:47:53 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: "MR.sed" migration kit
Message-ID: <ayW24xq8dLdXGN7o@devuan>
References: <20261218131443.nff3x3xsu4hjmvrq@illithid>
 <ayU0Z6EHwNgOxOq7@devuan>
 <20261218141935.pf4dloz5a6utd5pj@illithid>
 <ayWbxdwVCtnYixUE@devuan>
 <20261218222336.a5wpwnsz7bng6fe5@illithid>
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
	protocol="application/pgp-signature"; boundary="zjlgrnz5ozmwy3cu"
Content-Disposition: inline
In-Reply-To: <20261218222336.a5wpwnsz7bng6fe5@illithid>


--zjlgrnz5ozmwy3cu
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: "MR.sed" migration kit
Message-ID: <ayW24xq8dLdXGN7o@devuan>
References: <20261218131443.nff3x3xsu4hjmvrq@illithid>
 <ayU0Z6EHwNgOxOq7@devuan>
 <20261218141935.pf4dloz5a6utd5pj@illithid>
 <ayWbxdwVCtnYixUE@devuan>
 <20261218222336.a5wpwnsz7bng6fe5@illithid>
MIME-Version: 1.0
In-Reply-To: <20261218222336.a5wpwnsz7bng6fe5@illithid>

Hi Branden,

> Date: 2026-12-18 16:23:36-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
[...]
> > BTW, what is .TS?
>=20
> It starts a tbl(1) table.

Ouch!  I know, but somehow forgot.  :)

[...]
> > > > $ MAN_KEEP_FORMATTING=3D. MANROFFOPT=3D'-d AD=3Dl -r HY=3D0' diffma=
n-git;
> > > > should do something like this, I think.  It would simplify the
> > > > scripts very much.
> > >=20
> > > Not all _that_ much.  They'd then need to update the $PATH to find
> > > these custom tools.
> >=20
> > I was hoping you'd have it in your system.  I guess you're still on
> > Debian stable,
>=20
> Yup.

I'd still like you to eventually give diffman-git(1) a try.  I find it
very helpful, and think you'd find it too.

> > > cmp "$pre" "$post" || exit 1
>=20
> This was a botch anyway.  I meant:
>=20
> test "$pre" =3D "$post" || exit 1

Ahhh; makes sense.

[...]
> > I'd like to see a change using diffman-git(1), assuming it to be
> > installed in the system.  But I won't insist too much.  :)
>=20
> I did notice a major oversight in my first batch: I didn't handle the
> `RB` macros.  I've resurrected my "find stragglers" script and have
> grown the script sequence to 10 sed(1) invocations.  There would have
> been 12, but two are no-ops--they migrate patterns that do not occur in
> the current Linux man-pages corpus.

Nice!

> Here's the comment block from my next cut of "go.sh"...in fact here's
> the whole script.
>=20
> # Migrate the Linux man-pages to groff 1.23 man(7)'s `MR` macro.
>=20
> # Here is the "state space" of man page references as the suite of sed
> # scripts run by the "migrate" scripts model it.
> #
> # num	macro	suffix?	tables?	location
> # 1	BR	n	n	n/a
> # 2	RB	n	n	n/a
> # 3	BR	y	n	n/a
> # 4	RB	y	n	n/a
> # 5	BR	n	y	outside of table region
> # 6	RB	n	y	outside of table region
> # 7	BR	y	y	outside of table region
> # 8	RB	y	y	outside of table region
> # 9	BR	n	y	inside table region
> # 10	RB	n	y	inside table region
> # 11	BR	y	y	inside table region
> # 12	RB	y	y	inside table region
> #
> # Because the Linux man-pages do not exhibit configurations 10 or 12, we
> # omit attempts to migrate them.
>=20
> total=3D10
>=20
> for n in $(seq -w $total)
> do
>     sh migrate-$n.sh || exit 1
>     git add man || exit 2
>     git commit \
>       --author=3D"G. Branden Robinson <g.branden.robinson@gmail.com>" \
>       -m "man/*: Migrate to groff 1.23 man's MR macro ($n/$total)"
> done
>=20
> sh find-man-page-ref-stragglers.sh
>=20
> # vim:set autoindent shiftwidth=3D4 textwidth=3D72:
>=20
> I've thrown the foregoing at Linux man-pages master (as of commit
> b0c8985c2, 18 December) several times today and it seems fine.
>=20
> As of step 5 of 10, some unrelated warnings start showing up, which is
> why you haven't heard from me.
>=20
> tbl:man/man3/matherr.3:204: warning: ignoring excess table entry at row 5=
, column 6: "\" retval is 0.0/0.0"
> tbl:man/man3/matherr.3:205: warning: ignoring excess table entry at row 6=
, column 6: "\" retval is 0.0/0.0"
> tbl:man/man3/matherr.3:206: warning: ignoring excess table entry at row 7=
, column 6: "\" retval is x/0.0"
> tbl:man/man3/matherr.3:241: warning: ignoring excess table entry at row 4=
2, column 6: "\" different from log()"
> tbl:man/man3/matherr.3:242: warning: ignoring excess table entry at row 4=
3, column 6: "\" different from log()"
> tbl:man/man3/matherr.3:249: warning: ignoring excess table entry at row 5=
0, column 6: "\" +0 and -0"
> tbl:man/man3/matherr.3:257: warning: ignoring excess table entry at row 5=
8, column 6: "\" retval is 0.0/0.0"
> man/man4/console_codes.4:750: warning: table wider than line length minus=
 indentation
> troff:man/man7/ascii.7:18: warning: cannot select font 'CW' [-w font]
>=20
> I'm not worried about these--they are all unrelated issues that are not
> caused by the MR changes (as far as I can tell) and need to be
> fixed--but I am puzzled why I don't see them at _every_ step.  I haven't
> figured that out yet, and noticed an off-by-one bug in input line
> reporting of tbl(1) diagnostics, so I've been off chasing that this
> afternoon.

I'd appreciate some patches for those eventually.  :)

> If this works out I reckon I'll throw the whole bundle of scripts up as
> a GitHub Gist or something like that.  The 12 cases should handle almost
> any man page in the world.

I like the tarball.  :)

> Naturally I support only GNU sed because it's the only sed
> implementation that is maintained with anything but total
> indifference.[4]

Yup, GNU sed(1) is fine.


Have a lovely night!
Alex

> Regards,
> Branden
>=20
> [1] https://www.tuhs.org/cgi-bin/utree.pl?file=3DV7/usr/man/man7/man.7
> [2] https://www.tuhs.org/cgi-bin/utree.pl?file=3DV7/usr/lib/tmac/tmac.an
> [3] commit 724c64f8be1eea31e3d6d1e032d108ca32d59c7a
> [4] https://lists.gnu.org/archive/html/groff-commit/2023-02/msg00085.html
>     https://lists.gnu.org/archive/html/groff-commit/2023-02/msg00087.html
>     https://lists.gnu.org/archive/html/groff-commit/2023-02/msg00120.html



--=20
<https://www.alejandro-colomar.es>

--zjlgrnz5ozmwy3cu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsluBIACgkQ64mZXMKQ
wqlfJg//QFrtzpv45ppLf8+wVUuKD01Z6gvFj/8hsYEHtk26TxUntO47E3iJUsUZ
i7VnnNWPJwsNpoZ0QSjtglnXrXmqTvhLesU3NYyxp+H2meOR53vEiyHhC4asALym
LXHnvOV/1JT+3XHMNjR78Y9NEttYqA4gkbEXK6z1T3aDnako/q2zYTqM57WN8Y7H
A/H8rV9Q4kZPCRhlkSokcCCRpk5Q6Mv2G7MVD4IT05TS4xFz4BCp1ZEiCE2tIQUt
WOtHTkF4EZ0rkHiCBGbd5Yego6JrOTWeKH+UpADeUKuo8QVWAIUGm4RYd+xMEO/6
ndPsQFiD2Y6Zr5dQmgrYIVENbWmxeb0WOXyXZ0w/yFPXmVDKXs/iqd1jQGp22dJ8
J6G6ow2lVKoNOdNfYg7vrSDbRD7pAMOhllGyIN62tG6Q4W4oIV1VIPgSjbwIXN6j
eZtyW5m1k9cOdUegFinpP57u3REb0d3voRUjUxx3S1LpOrjNGygOgYm4eEd0mlZ6
ljDsnSVdTg1WQ/Jlg4KU6R0+oQQaY0FFBF+dcXeT1cVuzeLLiH9UrqMT7PwEDmAr
IrtBwnw0zbPHnFa98Bd8sa91wRhcLSUNV63Aye1f6KmQh2oG3qcNFJU6a+UUcHzE
0l+ZJSQj3Imhg6cDqgNFzvExAQEvNM4RqcZljr7Vd1MN25mSz/4=
=I14A
-----END PGP SIGNATURE-----

--zjlgrnz5ozmwy3cu--
