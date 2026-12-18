Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632620;
	b=gFPZ+xNqQpwPsvsbQ5KEAPSaJJbYkmZ9+L36pLy+e4wPZhjnrsBclpEBdZTMD4qBU1he
	 Ln3IH8T2JGXExMHxdouDrJxXqAZvf97p8A8tS3wGMybYZr0jtRYBLhIwPynCagHjAKLiF
	 KEhl0MCVTEB+S9MvIZeF+7QKSqfAtE3vA2HRtIhv+Q1UmpvnTcN0UnbtNfLVzfKgeEgE3
	 ALty3vZC/a3B1xP2a8yYV/gyI4pQr3cTjiAqR1qW/4AGKouBAe7mECUHVrynC7jAsyc99
	 2ez8sVg8giqvmnXqSeYLPJl4/RuDQ45ijPOCBvXuzHcBXg3NWNdaBu1lMcWDPvLtQRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gmtEHa1SMOrScUK3bJ8Pu/1GlqLL6SvNaSSajb2HxRU=;
	b=aIIrs00Jjr4LQ4mL5p2xEwPmVF98Ck6HavlGtoh2FHyie++4XfgiXSKp04n/WWwghFEQ
	 gtW6aRugFyAIYY5JU28TNAnrBSsOKBueYvFFZXxXY7AwhRQ93iglDGZ5U5KS9hGsdjnWt
	 J98p4v3dKkpzW65qKnCrusBwOkQGyGpX9QjTRWNFu9pasfO55uuZvCtSroPVUXnf3ncc5
	 g5aPwewqzsoltAtaHvZDdItwjsh+SCOY52Ix7sX8yKAGRfIVUcnHeN7SYhMe7bo2QfYU/
	 qfIb1JWrubSYIG204qh8TDvQsNxXkGrojKkVjCvHHwtLB8yqZK5RwCDbkVDP40D8jwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DefggpMB;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D0A606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 22:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D0A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DefggpMB
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da564d9f2so2159992d50.1
        for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 14:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632618; x=1798237418; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gmtEHa1SMOrScUK3bJ8Pu/1GlqLL6SvNaSSajb2HxRU=;
        b=DefggpMB6JK/NvxKBM3EmPNVufAu5JqAJsKkysiJ8gr1Yeu7PbgYQj9YPjENj6TGxg
         NfY158MGXcZri5Sbpi9puIei4LLKNJ6+xyW7zna8miJ8jIPXS571oBh61BM7HqcWky4w
         nffDNwBEMDWkR/ESMrJpxVfr18fZRccvaxzKCSRO/nrDL8yTK3Y2AwwXYgaoPSA0pgCd
         63P3CDDe1IkHyy+kJX6lnfJm219nxvxhqreaUOMB+OG8RSYwciRm5yTAiHN1VVDCXK7e
         NnCVXhgkNhgcF/BAPRr9BdqWLPVSzIxuYNuY4OAm7hFyFUF3M3dkgF6SK5XzdWs/4l/L
         GDFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632618; x=1798237418;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gmtEHa1SMOrScUK3bJ8Pu/1GlqLL6SvNaSSajb2HxRU=;
        b=Ncylgm5Ij2eSp5zOUk8kJvZiUYK0dox2TLfgWGmGv4/YMRRxMOdtHtBYuOc08y/nvc
         jUgrUgnr+EzvL5yLYYOaabJYJVkUurHJ8FcHlMyMYjTj3dh7ke9QOccm/tJcX4ARFKlq
         L10iitQ+JS02SRl0KCJfaUKtiX1ZtbQ7gBcMY7Tus9BmYdwVfYeVglCSgKY8ooq50WFh
         3b5J87yOhy2NA2JJlAR2Ct9nMBKbUMmKrSmnGEzXk3Nb/bYztgpKKHJ7oD4mHPA+1hK7
         tw8/ipTardc4/pFFGLp0aTpevUtL79SEb7gl3Z74y6QDINlsEosH3VvUElDl/lcW1THH
         vDwQ==
X-Gm-Message-State: AB4q+uGUi8lCPqeNL5FMDEQNI44tK4GTuILJ0FcLkqtOU02EDkG620e1
	D4ZJx7DhQSmMtzZEfBXeXAC3RjEK0RxitjTlstRXDJ1lBoX/oUnIouA2
X-Gm-Gg: AZFdTZcv4+vQ8cyrIPEQlmQPU+EnZIVHbYbbRRpT/8Br4wskggzOS7TyHG7vGGUKNfH
	ZuNXHXcT46uwaQavzZ2LLW0xVv6A+wN0UCOOIx43i/MIdIgxZZOGSdiDokliT/Pfs17kKZBv6kX
	amcKJb6xjCvwJMRp0/PUdVj+4hZc83q1N6af2G8HUf1bx3pvkcNqk8o+tHo1RCmUrGjrpVnTaDg
	T55393+oYO8ZN6kqq0FzLaj88jgOnaxE+NjG5Q6MrihoqRSU9iweENiWAWB5MSBPvNc49kJcfES
	JiHP0VhGdUoygWcB7ouEH2jQg6SxEW+waMp7RllOBSQ15viS0WUQHnJDyS5NjJqrVbe4uwnbGIQ
	IepS7GIZ7j2EpoExNbBUygyBMZ6TYflUVo6aIz0pC3L3B17a3wXoWIDh+jiUS6LeNAkdpvfnt4o
	tmJmPUzt1B4ocZYHGQdPxQcvvR7UiLZ0nfs8aRGf0xdkV8+lXZk3ZiaEaNLwbO6s9foz7WcH3xH
	emYBGinSP0NRd0Er9fctrVVwnguaNSZG+IvQsWUVYnmXtgJ3ImP/WtXwlf+WJtt4loK3I8s5tYs
	wC5Z07QmJvCvqCSuKLZoLSLJK1zY/HDqyca/Sb28w4EqCQDG+VhaiesNCkNX
X-Received: by 2002:a05:690e:1209:b0:67d:b6d4:435 with SMTP id 956f58d0204a3-680bd5d47a1mr2723039d50.60.1797632618276;
        Fri, 18 Dec 2026 14:23:38 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680b3dd6392sm3370064d50.9.2026.12.18.14.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:23:37 -0800 (PST)
Date: Fri, 18 Dec 2026 16:23:36 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: Re: "MR.sed" migration kit
Message-ID: <20261218222336.a5wpwnsz7bng6fe5@illithid>
References: <20261218131443.nff3x3xsu4hjmvrq@illithid>
 <ayU0Z6EHwNgOxOq7@devuan>
 <20261218141935.pf4dloz5a6utd5pj@illithid>
 <ayWbxdwVCtnYixUE@devuan>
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
	protocol="application/pgp-signature"; boundary="d4kblqgh7paum5ds"
Content-Disposition: inline
In-Reply-To: <ayWbxdwVCtnYixUE@devuan>


--d4kblqgh7paum5ds
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: "MR.sed" migration kit
MIME-Version: 1.0

Hi Alex,

At 2026-12-18T21:57:10+0100, Alejandro Colomar wrote:
> > Date: 2026-12-18 08:19:35-0600
> > From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
> > At 2026-12-18T14:33:43+0100, Alejandro Colomar wrote:
> > > I have some doubts about the scripts.  For example, let's look at
> > > the first one:
> > >=20
> > > 	#!/bin/sh
> > >=20
> > > 	# xref lacks suffix, page lacks tables
> > >=20
> > > 	render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"
> > > 	pages=3D$(git grep -EL '^\.(TS|so)' man/man* \
> > >=20
> > > Why include .so pages?  They should be unaffected, right?
> >=20
> > I'm not _including_ them, but _excluding_ them (from transformation).
>=20
> Ouch; I misread!  :)
>=20
> BTW, what is .TS?

It starts a tbl(1) table.

We sometimes don't think of `TS`, `T&`, and `TE` as man(7) macros, but
they are; they just happen to _also_ be specially recognized and
interpreted by a preprocessor, which knows nothing of *roff macros and
recognizes these tokens only in a limited way.

I see that I hint in this direction in the tbl man page but I don't
quite come right out and say it.

tbl(1):
     Rows of table entries can be interleaved with groff control lines;
     these do not count as table data.  On such lines the default
     control character (.) must be used (and not changed); the no=E2=80=90b=
reak
     control character is not recognized.  To start the first table
     entry in a row with a dot, precede it with the roff dummy character
     \&.

This rule about the default control character applies just as much to
the `.TS`, `.T&`, and `.TE` lines as well.  groff's pic, eqn, and tbl
preprocessors use simple finite-state machines to perform this
recognition of the character sequences that bracket their "regions".

Anyway, macro packages generally should define macros for these tokens.
Often this is done to break the line, format the table as a display, or
configure the drawing position afterward for a caption.

> At first, I thought I had read .TH, which is why
> I thought you were including .so pages in the same category as .TH
> pages.
>=20
> 	alx@devuan:~$ man groff_man | grep '\.TS'
> 	alx@devuan:~$ man groff_mdoc 2>/dev/null | grep '\.TS'
> 	alx@devuan:~$=20

Right.  They're not documented in these packages' man pages, because
traditionally I think *roff people have thought of these as "belonging"
to the preprocessors themselves.  For example, you don't see them
mentioned in Seventh Edition Unix's man(7),[1] and indeed it didn't
define macros for them.[2]  It appears from my private archive of Unix
vendor shame that neither System V nor BSD man(7) ever did so, but Sun
Microsystems did.  James Clark copied other aspects of SunOS 4 man(7),
but not that.  Werner Lemberg added `TS` and `TE` (but not `T&`) macros
to groff man(7) in November 2001.[3]

Anyway, the point is that these are macros that accept arguments and
undergo interpolation when called.

I've been a little shy about adding a "Preprocessor support" section to
man(7) and mdoc(7) because I anticipate arguments with Ingo Schwarze
over what can legitimately be expected in man page documents.  tbl(1)
tables can easily get too complicated for mandoc(1) (one reason I
suspect he discourages their use), he embraces eqn(1) only when
formatting HTML (I think), doesn't support pic(1) at all (and doesn't
want to), and has discouraged me from "officially" supporting refer(1),
which mdoc(7) has no use for as the Berkeley CSRG already dragged its
functionality in-house.

And, to be fair, without some means of permitting packages shipping man
pages that use bibliographic references to supplement a system's
"global" database of same, supporting refer(1) properly is going to be
difficult.  I haven't regarded solving this as a high priority because
you know what hard-charging engineers are like: getting them to write
documentation at all is hard--getting them to do it in anything more
sophisticated than Markdown is harder.  Getting them to _cite their
sources_ is likely a bridge too far.  They just know stuff, mmkay?
That's what they're paid for.  Hiring managers seek "vibe engineers".

Plausible deniability is the key to limited liability.

groff_mdoc(7):
   References and Citations
     The following macros make a modest attempt to handle references.
     At best, the macros make it convenient to manually drop in a subset
     of refer(1) style references.

           .Rs     Reference start (does not take arguments).  In a
                   section titled =E2=80=9CSee also=E2=80=9D, it causes a b=
reak and
                   begins collection of reference information until the
                   reference end macro is read.
           .Re     Reference end (does not take arguments).  The
                   reference is printed.
           .%A     Reference author name; one name per invocation.
           .%B     Book title.
           .%C     City/place.
           .%D     Date.
           .%I     Issuer/publisher name.
           .%J     Journal name.
           .%N     Issue number.
           .%O     Optional information.
           .%P     Page number.
           .%Q     Corporate or foreign author.
           .%R     Report name.
           .%T     Title of article.
           .%U     Optional hypertext reference.
           .%V     Volume.

> > > $ MAN_KEEP_FORMATTING=3D. MANROFFOPT=3D'-d AD=3Dl -r HY=3D0' diffman-=
git;
> > > should do something like this, I think.  It would simplify the
> > > scripts very much.
> >=20
> > Not all _that_ much.  They'd then need to update the $PATH to find
> > these custom tools.
>=20
> I was hoping you'd have it in your system.  I guess you're still on
> Debian stable,

Yup.

> > cmp "$pre" "$post" || exit 1

This was a botch anyway.  I meant:

test "$pre" =3D "$post" || exit 1

> cmp(1) seems meant to compare binary files, so I'd use diff(1)
> directly.

Doesn't even matter if I compare the outputs of cksum(1).  :)

> > 1.  Change go.sh to use the `cmp` method of difference detection.
>=20
> I'd prefer diff(1).

How about neither?  :)  Once my patches are correct, there's no diff to
inspect.  And I don't expect you to accept them until they are.

> I'd like to see a change using diffman-git(1), assuming it to be
> installed in the system.  But I won't insist too much.  :)

I did notice a major oversight in my first batch: I didn't handle the
`RB` macros.  I've resurrected my "find stragglers" script and have
grown the script sequence to 10 sed(1) invocations.  There would have
been 12, but two are no-ops--they migrate patterns that do not occur in
the current Linux man-pages corpus.

Here's the comment block from my next cut of "go.sh"...in fact here's
the whole script.

# Migrate the Linux man-pages to groff 1.23 man(7)'s `MR` macro.

# Here is the "state space" of man page references as the suite of sed
# scripts run by the "migrate" scripts model it.
#
# num	macro	suffix?	tables?	location
# 1	BR	n	n	n/a
# 2	RB	n	n	n/a
# 3	BR	y	n	n/a
# 4	RB	y	n	n/a
# 5	BR	n	y	outside of table region
# 6	RB	n	y	outside of table region
# 7	BR	y	y	outside of table region
# 8	RB	y	y	outside of table region
# 9	BR	n	y	inside table region
# 10	RB	n	y	inside table region
# 11	BR	y	y	inside table region
# 12	RB	y	y	inside table region
#
# Because the Linux man-pages do not exhibit configurations 10 or 12, we
# omit attempts to migrate them.

total=3D10

for n in $(seq -w $total)
do
    sh migrate-$n.sh || exit 1
    git add man || exit 2
    git commit \
      --author=3D"G. Branden Robinson <g.branden.robinson@gmail.com>" \
      -m "man/*: Migrate to groff 1.23 man's MR macro ($n/$total)"
done

sh find-man-page-ref-stragglers.sh

# vim:set autoindent shiftwidth=3D4 textwidth=3D72:

I've thrown the foregoing at Linux man-pages master (as of commit
b0c8985c2, 18 December) several times today and it seems fine.

As of step 5 of 10, some unrelated warnings start showing up, which is
why you haven't heard from me.

tbl:man/man3/matherr.3:204: warning: ignoring excess table entry at row 5, =
column 6: "\" retval is 0.0/0.0"
tbl:man/man3/matherr.3:205: warning: ignoring excess table entry at row 6, =
column 6: "\" retval is 0.0/0.0"
tbl:man/man3/matherr.3:206: warning: ignoring excess table entry at row 7, =
column 6: "\" retval is x/0.0"
tbl:man/man3/matherr.3:241: warning: ignoring excess table entry at row 42,=
 column 6: "\" different from log()"
tbl:man/man3/matherr.3:242: warning: ignoring excess table entry at row 43,=
 column 6: "\" different from log()"
tbl:man/man3/matherr.3:249: warning: ignoring excess table entry at row 50,=
 column 6: "\" +0 and -0"
tbl:man/man3/matherr.3:257: warning: ignoring excess table entry at row 58,=
 column 6: "\" retval is 0.0/0.0"
man/man4/console_codes.4:750: warning: table wider than line length minus i=
ndentation
troff:man/man7/ascii.7:18: warning: cannot select font 'CW' [-w font]

I'm not worried about these--they are all unrelated issues that are not
caused by the MR changes (as far as I can tell) and need to be
fixed--but I am puzzled why I don't see them at _every_ step.  I haven't
figured that out yet, and noticed an off-by-one bug in input line
reporting of tbl(1) diagnostics, so I've been off chasing that this
afternoon.

If this works out I reckon I'll throw the whole bundle of scripts up as
a GitHub Gist or something like that.  The 12 cases should handle almost
any man page in the world.

Naturally I support only GNU sed because it's the only sed
implementation that is maintained with anything but total
indifference.[4]

Regards,
Branden

[1] https://www.tuhs.org/cgi-bin/utree.pl?file=3DV7/usr/man/man7/man.7
[2] https://www.tuhs.org/cgi-bin/utree.pl?file=3DV7/usr/lib/tmac/tmac.an
[3] commit 724c64f8be1eea31e3d6d1e032d108ca32d59c7a
[4] https://lists.gnu.org/archive/html/groff-commit/2023-02/msg00085.html
    https://lists.gnu.org/archive/html/groff-commit/2023-02/msg00087.html
    https://lists.gnu.org/archive/html/groff-commit/2023-02/msg00120.html

--d4kblqgh7paum5ds
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmslsloACgkQ0Z6cfXEm
bc7OOw//U2CLmYV7eZxq4JkzeHdiyYeuBKOp84L6+avsPGHdk4Ua/EYntZPup8vl
fBNcQUtW6KboDnDVf6/6x4/jf5NaicJ5BrfxXtaUtR0vGkDDsySzYBiEuu7KoFRs
ZVTIwNZcvwnA7mzcQR410AUeN9Z2psvr/lfof5pGhsa9urxKNubNRJ3z8o/BqttT
HOgGiDOAh7AxhnZzlFfvPqlJXSXztSK0fp6Ts3C0oL5rCcitL/pmNvEDKD1tjjn5
Ahl3f/nH6jUU+Uodag5TI2wa+ck8czLAVzRJeWLaGQMf/2X8cquRq2UnazxyCLaH
uetDnRPiRCOuuRC+1Pdx0MyOVoGfmB1shGgtuytDIJGfmApf8nYs1QqE6QDERgvC
KL7TcWorjNXlbJWSjsTFboK5nVTqrdxYCBVn11bEMRX9+OyK1GQ1P3awgf6Bc4JU
1h5YW9OcyApCToKvfdbJX5aOmewhcbhi6KzGOUzyXmct20QbScQAUZV0lApC/Qqb
4BX0wU+G3vxGCnZMHT1seRLaXMlUp0XbgFM4Cjfyj8rq9xpJ88aSaFi74ZiWn6y3
aZWUImp3LsmX2YZ7DvRSj4+5R2UHZIFuqZm1YnjNCLLHjibk6Zujwv/UrqGOyie/
3WrSQyACCnEGxwja7CkR8r0q9NcJrGh0wrN+4sdNYtGGm2ghMDk=
=m2y6
-----END PGP SIGNATURE-----

--d4kblqgh7paum5ds--
