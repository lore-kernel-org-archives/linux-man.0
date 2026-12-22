Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965907;
	b=oSV4H90dmXiRjYnQk4PmlkZf1fp3mRPW/xqUPjJ/pcutOOhQaD2zEfUPkLUdGKNxZbHb
	 0CQNQYHKcDQsz0zg9mpVGTCKu+RJCjdXcATocBuHd9WfGKT4/EtHAbs6gDWGuSHdAoVBD
	 dotsMn2YQFd4lIVDzk7YW4omb0XlW/OwRaPX2gsBrwIyJU95wJJAPENbLHBmaUDhYXhBH
	 tOE8w0ZEN/OwndwL6n38Mj8j/CatBeZcVFP0Lnwm6/Ye3elZ6dckx8VCxzHxDcHNdASJj
	 nF1L8r4oJqSDl4CQErJiRrwd/1ImHaL5djuiK8EM0B+Ew2ukHF28yoqfJOSJ1LNbBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ScsFI2uAYUQQJhZgmE10O2K40YD5HVu24dyJ2aqMplo=;
	b=UtAtKgAGfNrXgzzxvcBzHQYCKKs/t+K6MFdFUzwb9l5zM97+aCZMfirc7ZNFqtzqP9IW
	 /aWbhVkT44fMLlR8O3Dt07ZMF9sglLVyYEHv67svhtdxnStN0ok3PDUnMOQXTG5C9a/CO
	 wDbseEW+SyZH1aTOyB1uVubhLNXQzG9mEPuy87Vy6hy57ePajBgoIOAwZps41WRgsBscH
	 hOH/uqQ8w1eBWKA6O2U+JYzO9MMbG5A8430kM8THhCVZEfjBTc3ozTN4IsRDLdn2M3XTc
	 k9EpVrGcBkxjNuKqLVrQGmH4XEna/TTBlvAvFImB2XVYd/h7QU3qAblkpwWa3A31oGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsWbod6C;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8B6606A31A
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 18:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsWbod6C
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b9149a795dso10965437b3.0
        for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 10:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965906; x=1798570706; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ScsFI2uAYUQQJhZgmE10O2K40YD5HVu24dyJ2aqMplo=;
        b=TsWbod6Cl5pawcP3l+MB7pmX8i0uwL2/lWBZmjQ7UMCfHsLszH4WbYoLCZW0MJ7iCt
         L3FDATJh3Gr9wYSpY0V4bGx3vEA5CGWt05TTsYS71OAw40uL9LW70sWZ7LNlo+y4UV9H
         qCSG/uTRbtoaldkTSoAJGv6v4zPAlqLV84W7vBSm/7gm/qpTp3MO6X/BTHZXPMxxOxjB
         orfyEmti4rly8vqqiLUmAARVno06Zg7ViGpYGzdgqiFZcoONGdsKi5+Cz6/lV5/xLe55
         8R7+7HHYzLPsqr3WYFiF1ZPatTOmqVctJEkuzBAoWTUnXrW86N21JTTDoeWp9HilkcSP
         0WCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965906; x=1798570706;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ScsFI2uAYUQQJhZgmE10O2K40YD5HVu24dyJ2aqMplo=;
        b=bqZwbaZc0annUGveI+/iKPpIgnPpBQygWfaKRu9AR3kZ3LvhBwo5MD35f9/ONYDSHD
         v6juR/uDJIf7XhjRWz9vrpgGfSqMbUZPwQotwy/T2kB4/inE7m0XXnahffzr+yxVSrvQ
         3D4jEQ10GtW0kGIpwmzINs627iIe58ZnOpGgbLqfiNIf7rpkdFH7a3z8+yBwzapMzkkd
         0fWxOqiFBphl72PCYXrOnQCWbruRT7qhIVLQiRg8GqrukCcNqpvkyoGP4ryw8ti8DAGI
         BkHWHtBeDQL+bfLrMAikMGYH6Mf72FY0knsesmMvIOTkiZZ0hGxV7ysFsVE2RF/v0caa
         IUdg==
X-Forwarded-Encrypted: i=1; AL+hErGGJ3BNDrt8Cp5PJm6VmSflg7gJWboOCBTEFtKN2pfW+3vSiTiBDXgibKEeHVd0fE6atxvEymBzAik=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9IlGxdeRsHsQOZk/DvKj3Y/5HJgsjtWYl06zGH55DrH7r4KKL
	9YVTNY8W0J6xjJUoCFTS15hnwmSJlTnh50vwdWu21K/nymD2Dg+V1Xm1
X-Gm-Gg: AZFdTZcbJNeEhw+WXc6wMytLf3GSHdi5t18dQEgzkVmu89DASPir/Nr0f9Wq1dPKVHf
	5ITD+P0RobEdK4FiUv4KlSmq/71J9DvtFrKWOfUusmmaD1fiCh0oorUzxz+gwRT/onjqa+7jKF0
	0bj1YYC3k6xOKDT34eMpBDcknLofspHJD/ylrkkPF7WiBSflk3BLovmhbFHzTy3uA7nfv2Br4qh
	hFm0MkFCZkcPvd+8OeR5mHY5IvTxdDLBTNeYPy0paGENpH3e+rowoxf+zBULRLK9Y5R3I8NZ1uj
	Y67SCHOK/6Vl18tm2KOD+/M/m8CdqvbzMeN7jWGXQ9vPmLN9TJ/tnLcQVFMZQGNmzSgoB4uD0c2
	eqg4KbtP2N+Oi4or0cCZHGDETrqLVU+VFs1kmL88Iz3Uisdq/Kx+EnsMe0HeuC9Uv/LkIl69T0G
	tTmwb2spzYs4sBKV41A6CIrDl1D+AdiTi2VVh9kdvU+z2CmsuM9c/5pGN3by0z3S0ReRJZsrDpn
	fA18FhuzRhp3/6ArtIdKzK0safvZWIu3yjafp28No3ChOQdBIuIoiVbR0sXgBEDWvR4zi7F59PQ
	uQUGMhPtFJw+fEZINjPgih8Z8Ty8Ean+aCSykVs=
X-Received: by 2002:a05:690c:998d:b0:8b4:c1ef:79d2 with SMTP id 00721157ae682-8b919342529mr11193027b3.40.1797965905605;
        Tue, 22 Dec 2026 10:58:25 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm52397107b3.19.2026.12.22.10.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:58:24 -0800 (PST)
Date: Tue, 22 Dec 2026 12:58:23 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org,
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org,
	groff@gnu.org
Subject: code literals, parameters and command-line styling in man(7) (was:
 Issue in man page feature_test_macros.7)
Message-ID: <20261222185823.7zbqzfk7flzaxrik@illithid>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
 <aybEKUoDhzo_2Pj5@devuan>
 <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>
 <aym_NHBwmskZw_A6@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="3ukpeohw2dubujaw"
Content-Disposition: inline
In-Reply-To: <aym_NHBwmskZw_A6@devuan>


--3ukpeohw2dubujaw
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: code literals, parameters and command-line styling in man(7) (was:
 Issue in man page feature_test_macros.7)
MIME-Version: 1.0

[looping in groff list since I address a "maintainerly" decision I made
regarding recommended man page typesetting practices and a break with
pre-1990 Unix man page tradition]

Hi Alex,

At 2026-12-22T01:10:05+0100, Alejandro Colomar wrote:
> > Date: 2026-12-20 05:00:03+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Hello Alex,
> > Am Sat, Dec 19, 2026 at 06:52:08PM +0100 schrieb Alejandro Colomar:
> > > > Date: 2026-11-28 14:17:21+0000
> > > > From: Helge Kreutzmann <debian@helgefjell.de>
> > > >
> > > > Without further ado, the following was found:
> > > >=20
> > > > Issue:    I<-D_POSIX_C_SOURCE=3D1> =E2=86=92 B<-D_POSIX_C_SOURCE=3D=
1>
> > > >=20
> > > > "Equivalent to I<-D_POSIX_C_SOURCE=3D1>."
> > >=20
> > > Snippets of code are formatted in italics.  This is correct.
> >=20
> > I'm not a programmer, but this is very confusing, because usually
> > this is a call on the command line, where you would print it bold.
>=20
> This is another borderline case.  We could consider it code, or we
> could use bold, for denoting that a user should pass that literally.

If it's a multi-word inline (contrast: "displayed" with EX/EE) literal,
I would use bold _and quote it_.

groff_man_style(7):
     =E2=80=A2  When and how should I use quotation marks?

        As noted above in subsection =E2=80=9CFont style macros=E2=80=9D, a=
pply
        quotation marks to =E2=80=9Cbrief specimens of literal text, such as
        article titles, inline examples, mentions of individual
        characters or short strings, and (sub)section headings in man
        pages=E2=80=9D.  A multi=E2=80=90word literal, such as a Unix comma=
nd with
        arguments, when set inline (as opposed to displayed between EX
        and EE), should be quoted to ensure that its boundaries are
        clear even when the material is stripped of font styling by, for
        example, copy=E2=80=90and=E2=80=90paste operations.  groff, Heirloo=
m Doctools
        troff, neatroff, and mandoc support all of the special
        characters \[oq], \[cq], \[lq], \[rq], \[aq], and \[dq]
        described in subsection =E2=80=9CPortability=E2=80=9D above.

> This could fall into 'command-line options in running text'.  Branden,
> do you have an opinion about this case?

Yes, shown above.

Historically in Unix man(7) pages--meaning from 1979 to about 1990--
inlined "flags" like `-b`, `-l` and so forth were set in italics with
high consistency.  That is one tradition I could not bring myself to
restore, because command-line tools of the 1990s and later not only came
to accept a lot more options, but to develop these beyond "flags",
instead making them accept full-fledged parameters ("option arguments")
taking all kinds of numeric and textual values.  (This discussion leaves
aside the advent of GNU "long options" entirely.)

It therefore became necessary in man pages to use, and to
typographically mark, "metasyntactic variables" representing those
parameters.  That in turn meant that using italics both for the "option
name" (usually with its dash prefix) and for its parameter elided the
distinction between literal and parameterized input.  That makes a man
page confusing to read, and confusion is bad.

A "helpful" supply of momentum toward this reform came from a
technological accident.  During the 1990s, it was something of an
achievement to get the X Window System running on your Linux or *BSD
system, so users of PCs spent a lot of time at the (virtual) console.
That meant being restricted to two text styles, roman and bold.  True
slanted or italic text was of course not available, but often forgotten
these days is that its substitute, underlining, generally wasn't either,
due to a limitation of IBM CGA hardware that video chip manufacturers
dutifully carried forward into EGA and VGA (and succeeding) "text
modes".[1]

This is, as far as I can tell, why the Linux man-pages and many other
Linux-oriented projects besides, came to adopt a house style of using
bold for every damn thing under the sun in their man pages.  And when
they used "italics" in man pages, the result was neither slanted nor
underlined text, but just another color on the screen...a color that
people routinely customized--I suspect because whoever innovated the
feature paid no consideration to people with red/green color vision
limitations--and thus little semantic value attached to the typeface
selections in man pages.  Text was simply rendered in the "ordinary"
color, or some other color, and occasionally a third.  What did it all
mean?  Who knew?  Who cared?  Did it look cool or shocking?  There you
go.  That was your metric of success.  (And still is, in many places.)

I don't have as much insight into what the *BSDs of the day did, but I
suspect the foregoing issue was less of a problem because mdoc(7) was
the mandatory Jonestown Tea of all man page composition in that
community, and that macro language provided macros that "semantically"
tagged most content, so page authors didn't think as much about what
typefaces were available, which in this case was largely a blessing.
The maintainer of whatever module of the system supplied the mdoc macro
implementation would assign font style defaults to the various macros
via the package's little-noticed customization interface (or carry over
what they inherited from 4.4BSD), and users and mdoc(7) authors alike
either ate what was fed to them, or customized their local systems to
their taste.

This customizable "stylesheet" for mdoc(7) documents was a laudable
feature of the macro package, and has motivated me and earlier groff
developers to add strings and registers to groff man(7) permitting
similar customization.  See sections "Options" and "Authors" of
groff_man(7).

Regards,
Branden

[1] https://en.wikipedia.org/wiki/VGA_text_mode#Underline

--3ukpeohw2dubujaw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsqyEgACgkQ0Z6cfXEm
bc46xg/+Pa/1j0hcz9DxP/HEnfJ1MzBWKLvK+LX/2yvKfLQnIIPI6LbvJ2CtJh+R
o8M7sOdJg58P5b9TzrCz+G/16mmfWzOaaltPY+hM5DgXTPPgllzb/lohdY0ZN/Bw
ZlHVbGPfyRUlrPCANSaI+l4galigq7sslgr0XnH0Ng3kO0tC648ePb88WxAiSMBW
wHPaclJN+lk7eHpIIWyInEJupnhlvJInI2NPXRMt9w01UPaMZsIbpOMHI7acIopN
aj0ravt7Amt/sM2qXE7EAA5YKcQhl+tzOm8a5KlLVwwa2P91KFyH6/wLX5vmVkud
2TVvBavIBsUKQXlbzkUcyLs0paJNomusIATUz+8k/Scf+6mwtXM+HtMI1szicXym
LHbsljw6BXRe/aP8Nx4oaYjeoMiq20txgiWwP8nf0rmwBeaZGZ82JvVi9le8Sl6k
r7ExB179Q2FbUG2diu14lHtVyKFZraF9dK0KaKE8BIwXlfz394dJ6bgtEkcykzRA
f9ON5nYyuo9PuCcAvugI7Fb1KShlRmEF/vjfF7z66xEN+6ILvOigr33ly2jQuNjW
3A32mDcVkFajjPfoBy6LOim0S/SmnSwe/ou7Xo5evRWzNxiq+WSfSndeR4EFR7a8
KynvCM9rnMFPohJ9ypzrSncC5AFU6QV9gG7fsLxtqePKDESNW3M=
=UdF5
-----END PGP SIGNATURE-----

--3ukpeohw2dubujaw--
