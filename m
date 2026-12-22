Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963206;
	b=G19e76iHARYmJ5mvPMYvsOfu0HHZ67Zm0WPWmQo/UF2xuu4JmnY4zXOaKe80Jk1eAqoA
	 x7yeJp9zlLE+U2mUSJuRogzzIHMC7ceM3k1vbYtQaYT0Ps7ofUmfqdSeZ8525/tjJgptA
	 46iitRvc4B53V+dCU45aK8iUMMAL/sW2RyY6xAg0RmnS8cRAeRU/huhDop6ROdvVXY+mn
	 O88mSKXj21s2omfP/DO188G7pRA0+APIyoeBub5EFPlIhqNMfJUAagW5wQ4roJTUcJ/+g
	 gHi3sVA5/BBBdy7pjKxI5gbBOYy4w+rqSAof6E480w3fxNcxe0hpgQW5NmuszHyBTZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963206;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P2w5h+P8rdI6pT4qNaLiYi2s6+1QYoIIY2lCfuEejhc=;
	b=XhI9DGUKldDGNwkOiQ9eXQVrBolgRulQSvOK4/5xedpBw4KhS9o5lclyjZHIQ2fmZB4G
	 KfixK+/YQhtMMy7zwBp4UCueh0HcwndWqeoJovYcjgBVj2ZsEDamChv6p2rTqPYXG+6kg
	 ebkUOBvlDone8XrmcOLfRhl20/uuYmbEMt+o6g5NXF/C341jqCi/+87EcPTXZOnWbmoVE
	 DCALN9YLHNGR9kbzFsTX5XMsa+UG9zTajK8S+PIjMjxBWCkCtpeKuYB1GPRZ3ogCy8X51
	 AA4ncxwLkDGA+noOvBM7NOJJxz2d4DF3KAXX3wNcrjQnBKtkrtn5udrDEyjtlvgfjnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XN2ve1Kl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C0E606A31A
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 18:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XN2ve1Kl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D93B21F000D9;
	Tue, 22 Dec 2026 18:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963205;
	bh=P2w5h+P8rdI6pT4qNaLiYi2s6+1QYoIIY2lCfuEejhc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XN2ve1KlFwg8gfOH+N8UvC/090rJ1xNBwRahSRX9vZSje8z+zhRHMaR4j95KbGCor
	 AkC6dZflgOgSGFEqfGjI/egDgY+gmGqBO02sAis4/MIElCvhHFXEAp22ua8XWmSeeD
	 PUjvKvYSgUYM1+sqjGjstCdIU/pN8l3qwnoIcc1k9dsp9zAHnQuwqIiEYLDegs4sD7
	 zG1pQyhz0jgdsokqVnciAZh+EXEn8I1k3Zo+88CDUZ8LiLXfYW2p5tp1BcdXCqDQT9
	 5JFKf4dxcgcCsR5WBSyGYryFxDKNzh/pznAaFm0UOqjx0rihEwGRZqIF6KOS+pnf3L
	 Ou+PVw0l+LgTA==
Date: Tue, 22 Dec 2026 19:13:22 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org, Ingo Schwarze <schwarze@openbsd.org>, 
	groff@gnu.org
Subject: Re: [linux-man] man[23]/: SYNOPSIS: Use SY/YS
Message-ID: <ayq6JQLjSPa7Oj5V@devuan>
References: <ayhp_nBbdYQrUuWd@devuan>
 <20261222173318.y5ht67exye4ocn3i@illithid>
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
	protocol="application/pgp-signature"; boundary="abydsvuzn6jh2td5"
Content-Disposition: inline
In-Reply-To: <20261222173318.y5ht67exye4ocn3i@illithid>


--abydsvuzn6jh2td5
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org, Ingo Schwarze <schwarze@openbsd.org>, 
	groff@gnu.org
Subject: Re: [linux-man] man[23]/: SYNOPSIS: Use SY/YS
Message-ID: <ayq6JQLjSPa7Oj5V@devuan>
References: <ayhp_nBbdYQrUuWd@devuan>
 <20261222173318.y5ht67exye4ocn3i@illithid>
MIME-Version: 1.0
In-Reply-To: <20261222173318.y5ht67exye4ocn3i@illithid>

Hi Branden,

> Date: 2026-12-22 11:33:18-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> Hi Alex,
>=20
> At 2026-12-21T00:59:53+0100, Alejandro Colomar wrote:
> > I've finally migrated to using SY/YS in the SYNOPSIS.
>=20
> Congratulations and thank you!

Thank you too!  :)

[...]
>    For others, where before you would write...
>=20
>    .SY mv
>    .I source
>    .I destination
>    .YS
>    .
>    .SY mv
>    .I source
>    \&.\|.\|.\&
>    .I destination-directory
>    .YS
>=20
>    ...you would now write the following.
>=20
>    .SY mv
>    .I source
>    .I destination
>    .YS
>    .
>    .P
>    .SY mv
>    .I source
>    \&.\|.\|.\&

Since '...' is associated with 'source', I prefer using a non-breaking
space between them:

	.IR source \~.\|.\|.\&

That results in better breaking points, IMO.  A '...' at the start of
a line feels weird to me.

>    .I destination-directory
>    .YS
>=20
>    (That is, simply add a paragraphing macro.)
>=20
>     And where before you would write...
>=20
>    .SY mv
>    .B \-h
>    .
>    .SY mv
>    .B \-\-help
>    .YS
>=20
>     ...you would now write the following.
>=20
>    .SY mv
>    .B \-h
>    .YS
>    .
>    .SY mv
>    .B \-\-help
>    .YS
>=20
>    (That is, simply add `YS` after the first synopsis item.)
>=20
>    Likely the biggest benefit of these changes is that it is now much
>    easier to format C function prototypes with these macros.  Here's how
>    we would synopsize a somewhat complex standard C library function.
>=20
>    .B "#include <stdio.h>"
>    .P
>    .B void *\c
>    .SY bsearch (
>    .BI const\~void\~*\~ key ,
>    .BI const\~void\~*\~ base ,
>    .BI size_t\~ nmemb ,
>    .BI int\~(* compar )\c
>    .B (const\~void\~*, const\~void\~*));
>    .YS

Similarly here, 'int (*compar)' and '(const void *,const void *)' are
part of the same declarator, and it would feel weird to have the line
split between the )(.

Using typeof(), we can get a better break point:

	.SY void\~*bsearch (
	size_t\~n,
	size_t\~size;
	.br
	.BI const\~void\~ key [ size ],
	.BI const\~void\~ base [ size \~*\~ n ],
	.br
	.BI size_t\~ n ,
	.BI size_t\~ size ,
	.br
	.BI typeof(int\~(const\~void\~[ size ],\~const\~void\~[ size ]))
	.br
	.BI \~\~\~\~* compar );

This puts the whole type in one line, and the parameter name (and its
pointer star, as traditional in certain styles) in the next one.
This is how it is formatted:

     void *bsearch(size_t n, size_t size;
                   const void key[size], const void base[size * n],
                   size_t n, size_t size,
                   typeof(int (const void [size], const void [size]))
                       *compar);

BTW, typeof() also makes it more obvious that compar is a pointer
parameter.  And the type of the pointee is what you see inside typeof(),
which is of course a function type.  It takes a few more bytes in the
screen, but I find it great for normalizing (reducing the complexity of)
certain complex declarators.

> The foregoing example is fastidious with the use of nonbreaking spaces
> `\~` between words, which make it a little noisier than it would
> otherwise be.  It's not _necessary_ to use nonbreaking spaces.  One
> could do the following instead.
>=20
>    .B "#include <stdio.h>"
>    .P
>    .B void *\c
>    .SY bsearch (
>    .BI "const void *"  key ,
>    .BI "const void *"  base ,
>    .BI "size_t "  nmemb ,
>    .BI "int (*" compar )\c
>    .B (const void *, const void *));
>    .YS
>=20
> The only drawback is a cosmetic one, in that depending on the line
> length of the output device (such as the terminal window width), the
> lines might break at spaces other than those following commas.

Indeed, I find that bad.  But I also find it bad in pages in chapter 1,
as mentioned above for the mv(1) example.

And I actually like the use of nonbreaking spaces, as it avoids the need
for quoting, and better shows in the source code the arguments to the
man(7) macro.  With the implementation using \~, every space is
alternating the formatting, which I find good for readability.  I assume
programmers will quickly realize that \~ simply represents a space in
the output.


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--abydsvuzn6jh2td5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsqvbwACgkQ64mZXMKQ
wqk2Hg/6A22SNRRVK8PLJgZ4HK6y2PhTXTwIN1JjBI58BzwEvBz1ERr8httmCtxy
d389xBKRBeTk99o+auGbgG+arpHH6Ztd1BE28/HAKHu+XXWXHc4EELtt1oLriyKN
z+m/e7IOj58Vu5RzATUD5CXcdIOtTKKsC+kkrvAoUoFytIhVM3scFmCZjvFg+WrF
efip6zvvuf2+30/fMT6oZuiAonKiHLaBTpXsK6ichNSvgqD4DYLZsQwzqE2Tf46G
trHTl5/S3rsDlLiIyGb5dGbReqg/Eh+PpfuYBPEu4XHWW0Lzb+8eGcPG+SQuaSx/
Zw+XFoWY6ybV8S7InJ3XShJauSYgZvxQoYCZrajsup9kfeQHza6XzyZ6d8RLgMQG
cxU0Dd/9NhBZ5ab7z5tCpGc6KqZzQuRnZ+vjIPCnse6SQFNK3Co6k2E34E0hBMB8
2xMvxuwbxcG4TuPeR4ULFVQeq781ezRog+cgMnTkPN6ZlNbHxAydm/4tREirFBEd
JitiWAAxdH08T81jn7876jKQxQkN4c89EwT6zgra+fqa/IvpL9WfQJ71cxOYW46x
j5Zor3lhCRjfTEt0njOjEMgapk62BsNGc4cZr3Fdtd5t0Ys5cbN2JOEMx+G7Juyc
vMoMKJ/hvF1g3uT8CPYe1DwpEoaypRiCXD7VF60ZJy4hAYqkj6Q=
=RKJ+
-----END PGP SIGNATURE-----

--abydsvuzn6jh2td5--
