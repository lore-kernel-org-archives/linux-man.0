Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973996;
	b=HREkWJNytd5vnLjw13U0zFCj2X2f1C2mOyoufMPNPETLKa64kFGz2mdEaDb0hhiVYv98
	 nsd9E+8oDTA0ne1Zmkcv7ph+4/WNya968P4ndDmeu4Z/nCEY6IHSJ5GHuWz4SegYuIkIX
	 68ZAIUwNDM98cjXI5XFyeSxKHxhSOqOx5H4xARfoQeu5McitZVgyW7gYmE8wnbom7XFIG
	 2oNnHnaNgm7l74BAfeHBx8OjN1c/uIXeoRwxwUCz/G0TxF3pisBHGUlRPacJnn/7G8R2u
	 0E/KWSWW7O9worQZ5l/R72RI0Rp/rJr7txlU1QdFzN/MoJvVc91Kp18EVEUrnZjtKHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973996;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qPN4lHOXl2VvhCjl1pd4UkXOf1rJabQFFv9w5CEnwkA=;
	b=Djax2B2Wow8phJonpq7vBs+xhRBL6AB08wqjAj8O4IeE8RkYc1kKSGAuCvc4WbzL9rad
	 KWiAfiz8wqS+Hykt5YwjsWjQgxSrwZd23yxU+lbcgSDGoRUYPI6OdsGASlV/nEHWAYE1I
	 Hy7u6MtRE0PWMXdxgaV5iodPWasSsheS0WgMae9GFVRhTJ/IhErzXVLIFgnb3qS+SGzdV
	 aIbUIEY954Fy43QbSS0tQzP2TBash9evHAiSyBnV8vEgQBjZYDSuz6s/mrvCL1ZuQaQTe
	 181bTi4yLC6/FBoCykS6FTiNxWFMsyHeYQCEJeX6DdgEg6K+Wu06TRQAhmYxNUpI4zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XANhX/Ur";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804BF606A31A
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 21:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XANhX/Ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4039E1F000D9;
	Tue, 22 Dec 2026 21:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973996;
	bh=qPN4lHOXl2VvhCjl1pd4UkXOf1rJabQFFv9w5CEnwkA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XANhX/Ur8CY6Y6R24+kqqMcRo8yevVBr4swA8xqKGlOVZJ6vVv5JmvAcXsveFg6Ef
	 uSY9uFITsov+fzhnqi9jGwhchQ3lp7TNMVkeBOfX+gOCbdvCO+2tTpQkz6mq0uvKkG
	 Ce6qGzWFIlyoatzYlKdWulzqhqyJToaRwHDHAaPSrMHsGh8e5XLSU2spRIi7PX9GTY
	 Jagxtbvqtn4Ys62auv/dRqIsG3BE097SYOiIkXVuoKzhEKVJ3NLwTHPAq2wJRY+D0z
	 VtJGEIUmLlpyUzGphAUCRev2lNHRTlJ6Pd9aC6F8UaU7bmVJcNyB69ge+TT+E5vEUz
	 Ioc18J8o9kjOg==
Date: Tue, 22 Dec 2026 22:13:11 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org, 
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org, groff@gnu.org
Subject: Re: code literals, parameters and command-line styling in man(7)
 (was: Issue in man page feature_test_macros.7)
Message-ID: <ayrmQkxT2uSpQfgp@devuan>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
 <aybEKUoDhzo_2Pj5@devuan>
 <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>
 <aym_NHBwmskZw_A6@devuan>
 <20261222185823.7zbqzfk7flzaxrik@illithid>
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
	protocol="application/pgp-signature"; boundary="gm5fbzjljwzxfvwd"
Content-Disposition: inline
In-Reply-To: <20261222185823.7zbqzfk7flzaxrik@illithid>


--gm5fbzjljwzxfvwd
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org, 
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org, groff@gnu.org
Subject: Re: code literals, parameters and command-line styling in man(7)
 (was: Issue in man page feature_test_macros.7)
Message-ID: <ayrmQkxT2uSpQfgp@devuan>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
 <aybEKUoDhzo_2Pj5@devuan>
 <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>
 <aym_NHBwmskZw_A6@devuan>
 <20261222185823.7zbqzfk7flzaxrik@illithid>
MIME-Version: 1.0
In-Reply-To: <20261222185823.7zbqzfk7flzaxrik@illithid>

Hi Branden,

> Date: 2026-12-22 12:58:23-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> [looping in groff list since I address a "maintainerly" decision I made
> regarding recommended man page typesetting practices and a break with
> pre-1990 Unix man page tradition]
>=20
> Hi Alex,
>=20
> At 2026-12-22T01:10:05+0100, Alejandro Colomar wrote:
> > > Date: 2026-12-20 05:00:03+0000
> > > From: Helge Kreutzmann <debian@helgefjell.de>
> > >
> > > Hello Alex,
> > > Am Sat, Dec 19, 2026 at 06:52:08PM +0100 schrieb Alejandro Colomar:
> > > > > Date: 2026-11-28 14:17:21+0000
> > > > > From: Helge Kreutzmann <debian@helgefjell.de>
> > > > >
> > > > > Without further ado, the following was found:
> > > > >=20
> > > > > Issue:    I<-D_POSIX_C_SOURCE=3D1> =E2=86=92 B<-D_POSIX_C_SOURCE=
=3D1>
> > > > >=20
> > > > > "Equivalent to I<-D_POSIX_C_SOURCE=3D1>."
> > > >=20
> > > > Snippets of code are formatted in italics.  This is correct.
> > >=20
> > > I'm not a programmer, but this is very confusing, because usually
> > > this is a call on the command line, where you would print it bold.
> >=20
> > This is another borderline case.  We could consider it code, or we
> > could use bold, for denoting that a user should pass that literally.
>=20
> If it's a multi-word inline (contrast: "displayed" with EX/EE) literal,
> I would use bold _and quote it_.
>=20
> groff_man_style(7):
>      =E2=80=A2  When and how should I use quotation marks?
>=20
>         As noted above in subsection =E2=80=9CFont style macros=E2=80=9D,=
 apply
>         quotation marks to =E2=80=9Cbrief specimens of literal text, such=
 as
>         article titles, inline examples, mentions of individual
>         characters or short strings, and (sub)section headings in man
>         pages=E2=80=9D.  A multi=E2=80=90word literal, such as a Unix com=
mand with
>         arguments, when set inline (as opposed to displayed between EX
>         and EE), should be quoted to ensure that its boundaries are
>         clear even when the material is stripped of font styling by, for
>         example, copy=E2=80=90and=E2=80=90paste operations.  groff, Heirl=
oom Doctools
>         troff, neatroff, and mandoc support all of the special
>         characters \[oq], \[cq], \[lq], \[rq], \[aq], and \[dq]
>         described in subsection =E2=80=9CPortability=E2=80=9D above.
>=20
> > This could fall into 'command-line options in running text'.  Branden,
> > do you have an opinion about this case?
>=20
> Yes, shown above.

But I find this inconsistent with the difference between mention and
use, where uses all go fully in italics, and mentions have their special
formatting respected.

So, if I talk inline about the --onto=3Dnewbase of git-rebase(1), I'd
use '.BI --onto=3D newbase' as it's a mention, but if I say inline that
you should pass --onto=3Dorigin/master to do something, then I'm using it,
and thus I'd format it as '.I --onto=3Dorigin/master'.

If we consider --onto=3Dorigin/master to go in bold because it's all
literal, where do we draw the line between that and a full command being
considered as code and thus go in italics?  Is the difference the
command itself?  I find it more consistent to differentiate between
mention and use.


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--gm5fbzjljwzxfvwd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsq5+AACgkQ64mZXMKQ
wqn6Zg/9GGUn2/eo4eLFWRzyoJBwYDAh+6DgaMjTExEWKk5n5pQQdPfYssNRKZnC
vWd69FUhNx806wfc4gdDNBObJUb8us6bBVPQhpFqLuMpZFdC7Kr9YQa++o4eX3Km
UsFQDIJabOeKAR76t8l2ZFni6zCCtzcagOvLerR5HcrV1cDkxhHcZQTZJufR+9HN
WCkobpnWLK7z1frFwOJ8FUbo9nH05tl7imtCJGKFJWypRLu4LUeSkV/78D+rE/+M
sNSqGDH8pCbW0i7HXnnJBIZH0hA92cBb3qzATc9eR2cKI5pmHKvs86XUzASxdGjk
nnzMmhyBbQcR3mHq8JsfrdXmfqI2K9QnW/QT0QZ3Y9j9Dqb/5+uCapTkm+Plptpf
IB/12yxyrn//+NsMulFb1Uwis5LYjL9oKBihE5kVOxfihCy1T18F1fPckGFCyR+/
AHkvxdSRcgZ9/X8g7EQ0d/U//O7WaogHv9o4j/yBYZsQ/IMWHn/6k1+eCmVjdd+K
Ito7i4BUF6kYtzk2TM81dywE4nFCdBth6PKLfGMvkPl8pswxMdGuYwGBrQAd+0ZV
GKS5xHWPze4V4RDgIVJrwYft+hBbi7NMxVe89pyAZoUPrmgtQrMw4105PMPzT3fK
0EY0HI8r7I7OCf8dO3lYCYMkLo7xcGOy6dMuru/GQax6qzHqb+k=
=3tAi
-----END PGP SIGNATURE-----

--gm5fbzjljwzxfvwd--
