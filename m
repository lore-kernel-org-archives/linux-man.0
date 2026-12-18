Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600853;
	b=yxwn+I90cz9IyaHTXWg0mplsPWszzRSOyvBDyAGJorEJU4s2ibncT2c5uBZ7zeGQAHhi
	 zW6AF/1upL56gUCT+GuaW1X25LbKsfZLUyLaGoYURSdro7YkpH0ZuWR88dwlfVCFlcubD
	 EaveZTSImjdvwThf+Jycmu965wbU/G6SmsNT58IYf3lmsMXUe3WBKmfVwqli/saDUjtc9
	 ULXkElGRUPusnB2l53NrFOyD1P0CRxPdA8cmyJaVblQ4ldtD7SFwsRKBGDoKbhGP5sdRJ
	 /ccahS5PPy5DBChnDPSzEkmOzSv+O2CrfsMmfqCqOVKz3L9wUh714VSGdWvLTTSzQyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600853;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=os2c4DbHq+kvI+hZ9B1hBoA9Gahut5JZin7y+Vza3rg=;
	b=sjVpeWcW6RB3xJuhIN4rAkD9LD5lauhwaSqMQNrhS1tTdiZf61re0NKiuJlzjvY9F3+S
	 RsbHLgcqoFrkEmc7AThoKIIsyZypBdJ1+ODazhl8o+vaKX4P2lYE+sFk9GT8YKZnn3P0P
	 j63wOT23El/G6oCUnq/K+eWBcA0a/9wcB2Lv4vlCwOfOML3HhZ7QHZtsiM24MXmAqyaQp
	 3b/i23bSArHvPV4OOVRUNjah4W8tH6L848/U0DroG1myie8HuNEvR68S18JeX4T2idZhM
	 Dmn4hjdgkzkMK59hA0I9+5HvjYSgU1np58FyjB+dj6oJMaSMvQKPxR9LyYxBjKz3Pow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YP5EvQk9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA824606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 13:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YP5EvQk9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E27E1F000DB;
	Fri, 18 Dec 2026 13:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600853;
	bh=os2c4DbHq+kvI+hZ9B1hBoA9Gahut5JZin7y+Vza3rg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YP5EvQk9U8yKzNz5+IlKuask3l8f3h5hSxwqJGP51gSL5khbcCMJD+fhQS5UhTOWY
	 tP9L6MFulv7GuHIyLAr6LvWMneWIbt2zyCFdUqhZPTADNMs4bskqOjaj/CPGsgOZSP
	 0ilOqEwoGffKrIwQ90dEYnRNrNvRQvilikHFz+h5YgOXSZ7CwJF/DqznLqZ12kmd+Q
	 B+BUgOQKuW0AxdoxbdFt560NwN+tt3IgSMHWEPb67VKMm6GTf1qAuwm4Ocs8CZMz0/
	 5iNl95yYrOxDRch8SNhX4RH3D8dHieuSEkYdD8zsZr/1BYb2hwjk4iH1m6E+wnQEm2
	 rS32ijArqxGMQ==
Date: Fri, 18 Dec 2026 14:34:10 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org
Subject: Re: [PATCH v3] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <ayU2PyPdxV5Do4DA@devuan>
References: <20261218125725.3xxcofuwlov5lzdr@illithid>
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
	protocol="application/pgp-signature"; boundary="y6src7lkqcwzlepl"
Content-Disposition: inline
In-Reply-To: <20261218125725.3xxcofuwlov5lzdr@illithid>


--y6src7lkqcwzlepl
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org
Subject: Re: [PATCH v3] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <ayU2PyPdxV5Do4DA@devuan>
References: <20261218125725.3xxcofuwlov5lzdr@illithid>
MIME-Version: 1.0
In-Reply-To: <20261218125725.3xxcofuwlov5lzdr@illithid>

Hi Branden,

> Date: 2026-12-18 06:57:25-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> Drop prefixed hyphenation control escape sequences from man page cross
> references; the `MR` macro ensures that man page names are not
> automatically hyphenated.
>=20
> This change temporarily exposes the man page names to automatic
> hyphenation.
>=20
> Changes in v3:
> * Rebase on current 'man-pages' master branch.
> * Drop patch 2/2 as Alex has already applied it to the master branch.
>=20
> Changes in v2:
>=20
> * Explain, in commit logs, temporary minor formatting regressions.  The
>   migration itself will resolve these.
>=20
> Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>

Thanks!  I've applied and pushed the patch.


Cheers,
Alex

> ---
>  man/man1/git-bisect-rebase.1      | 12 ++++++------
>  man/man2/syscalls.2               |  4 ++--
>  man/man3/pthread_setcancelstate.3 |  2 +-
>  man/man3/sigpause.3               |  2 +-
>  man/man3/static_assert.3          |  4 ++--
>  man/man3head/printf.h.3head       |  8 ++++----
>  man/man5/ld.so.conf.5             |  2 +-
>  man/man5/tunables.conf.5          |  4 ++--
>  8 files changed, 19 insertions(+), 19 deletions(-)
>=20
> diff --git a/man/man1/git-bisect-rebase.1 b/man/man1/git-bisect-rebase.1
> index 5580b6416..a4cd22a32 100644
> --- a/man/man1/git-bisect-rebase.1
> +++ b/man/man1/git-bisect-rebase.1
> @@ -16,7 +16,7 @@ .SH SYNOPSIS
>  .RI [ \-\-abort | \-\-continue | \-\-quit ]
>  .YS
>  .SH DESCRIPTION
> -.BR \%git\-bisect\-rebase (1)
> +.BR git\-bisect\-rebase (1)
>  rebases
>  .I branch
>  on top of
> @@ -27,17 +27,17 @@ .SH DESCRIPTION
>  which introduces a conflict.
>  .P
>  It uses
> -.BR \%git\-bisect (1)
> +.BR git\-bisect (1)
>  to find the conflicts efficiently,
>  and
> -.BR \%git\-rebase (1)
> +.BR git\-rebase (1)
>  to perform the rebase operations.
>  .SH PARAMETERS
>  .I \%upstream
>  and
>  .I branch
>  are interpreted as if by
> -.BR \%git-rebase (1).
> +.BR git-rebase (1).
>  .SH OPTIONS
>  .SS Mode options
>  .TP
> @@ -55,7 +55,7 @@ .SS Mode options
>  but HEAD is not reset.
>  .SS git\-bisect(1) options
>  The following options are interpreted as if by
> -.BR \%git\-bisect (1).
> +.BR git\-bisect (1).
>  .TP
>  .B \-\-first\-parent
>  .SS git-rebase(1) options
> @@ -69,7 +69,7 @@ .SS git-rebase(1) options
>  .IR branch .
>  .P
>  The following options are interpreted as if by
> -.BR \%git\-rebase (1).
> +.BR git\-rebase (1).
>  .TP
>  .BR \-\-rebase\-merges [=3D\f[I]arg\f[]]
>  .TQ
> diff --git a/man/man2/syscalls.2 b/man/man2/syscalls.2
> index cea26b5ad..620c3e905 100644
> --- a/man/man2/syscalls.2
> +++ b/man/man2/syscalls.2
> @@ -694,7 +694,7 @@ .SS System call list
>  .BR sched_get_affinity (2)
>  T}	2.6	T{
>  Name of
> -.BR \%sched_getaffinity (2)
> +.BR sched_getaffinity (2)
>  on SPARC and SPARC64
>  T}
>  \f[B]sched_get_priority_max\f[](2)	2.0
> @@ -708,7 +708,7 @@ .SS System call list
>  .BR sched_set_affinity (2)
>  T}	2.6	T{
>  Name of
> -.BR \%sched_setaffinity (2)
> +.BR sched_setaffinity (2)
>  on SPARC and SPARC64
>  T}
>  \f[B]sched_setaffinity\f[](2)	2.6
> diff --git a/man/man3/pthread_setcancelstate.3 b/man/man3/pthread_setcanc=
elstate.3
> index c5f6841c2..e8cd9a93b 100644
> --- a/man/man3/pthread_setcancelstate.3
> +++ b/man/man3/pthread_setcancelstate.3
> @@ -130,7 +130,7 @@ .SH HISTORY
>  POSIX.1-2001.
>  .SH NOTES
>  For details of what happens when a thread is canceled, see
> -.BR \%pthread_cancel (3).
> +.BR pthread_cancel (3).
>  .P
>  Briefly disabling cancelability is useful
>  if a thread performs some critical action
> diff --git a/man/man3/sigpause.3 b/man/man3/sigpause.3
> index ee1370772..bf85ed3d0 100644
> --- a/man/man3/sigpause.3
> +++ b/man/man3/sigpause.3
> @@ -111,7 +111,7 @@ .SH HISTORY
>  .\" __xpg_sigpause: UNIX 95, spec 1170, SVID, SVr4, XPG
>  The unfortunate situation with two incompatible functions with the
>  same name was solved by the
> -.BR \%sigsuspend (2)
> +.BR sigsuspend (2)
>  function, that takes a
>  .I "sigset_t\ *"
>  argument (instead of an
> diff --git a/man/man3/static_assert.3 b/man/man3/static_assert.3
> index 795e567e3..279051c13 100644
> --- a/man/man3/static_assert.3
> +++ b/man/man3/static_assert.3
> @@ -19,7 +19,7 @@ .SH SYNOPSIS
>  .fi
>  .SH DESCRIPTION
>  This macro is similar to
> -.BR \%assert (3),
> +.BR assert (3),
>  but it works at compile time,
>  generating a compilation error (with an optional message)
>  when the input is false (i.e., compares equal to zero).
> @@ -32,7 +32,7 @@ .SH DESCRIPTION
>  Since C23, this argument is optional.
>  .P
>  There's a keyword,
> -.BR \%_Static_assert (),
> +.BR _Static_assert (),
>  that behaves identically,
>  and can be used without including
>  .IR <assert.h> .
> diff --git a/man/man3head/printf.h.3head b/man/man3head/printf.h.3head
> index 006227b80..4652ef362 100644
> --- a/man/man3head/printf.h.3head
> +++ b/man/man3head/printf.h.3head
> @@ -227,15 +227,15 @@ .SH ERRORS
>  .SH STANDARDS
>  GNU.
>  .SH HISTORY
> -.BR \%register_printf_function (3)
> +.BR register_printf_function (3)
>  is an older function similar to
> -.BR \%register_printf_specifier (),
> +.BR register_printf_specifier (),
>  and is now deprecated.
>  That function can't handle user-defined types.
>  .P
> -.BR \%register_printf_specifier ()
> +.BR register_printf_specifier ()
>  supersedes
> -.BR \%register_printf_function (3).
> +.BR register_printf_function (3).
>  .SH EXAMPLES
>  The following example program registers the 'b' and 'B' specifiers
>  to print integers in binary format,
> diff --git a/man/man5/ld.so.conf.5 b/man/man5/ld.so.conf.5
> index a94e82747..d2d34a982 100644
> --- a/man/man5/ld.so.conf.5
> +++ b/man/man5/ld.so.conf.5
> @@ -11,7 +11,7 @@ .SH DESCRIPTION
>  in which to search for libraries.
>  .P
>  The file is parsed by
> -.BR \%ldconfig (8)
> +.BR ldconfig (8)
>  and the results stored in
>  .IR /etc/ld.so.cache .
>  .SS Directives
> diff --git a/man/man5/tunables.conf.5 b/man/man5/tunables.conf.5
> index 53bc99c58..8940e3c05 100644
> --- a/man/man5/tunables.conf.5
> +++ b/man/man5/tunables.conf.5
> @@ -11,7 +11,7 @@ .SH DESCRIPTION
>  to alter the runtime library behavior to match their workload.
>  .P
>  The file is parsed by
> -.BR \%ldconfig (8)
> +.BR ldconfig (8)
>  and the results stored in
>  .IR /etc/ld.so.cache .
>  The resulting data is read when the program starts execution.
> @@ -41,7 +41,7 @@ .SS Directives
>  The syntax allows lines to start with the keyword
>  .B include
>  followed by a
> -.BR \%glob (7)
> +.BR glob (7)
>  pattern.
>  Files matching that pattern will be processed
>  as if their contents were included at that point.
> --=20
> 2.39.5



--=20
<https://www.alejandro-colomar.es>

--y6src7lkqcwzlepl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslNlIACgkQ64mZXMKQ
wqkcNg/9Hnt/EiK1DT1vdNutuHwokwzNeudCUpNRG3hM2bGSki+9foaXTKKyP+Tl
XA9OPZZAYOO3NgZfaG1idyOXtmLVQ+u5+/pD6Fbscn38OeIQ0HMnic+EPSX6WwMs
fzI3ythHxjhNHpeGbdp2Td2Lk/Qp7mM1jFW0XVqLq/Zj9bkiK2W/0jM44aLRDITQ
1pTtrWUyR98mw+7fwS4xxFpHJTIl90/VEnaNkXM/DQvyp5JeyHcUUDLQJAUUXWxQ
EWWFiJajPUXpMKvJgkvpDxBohb4t7t+h+00ywU0R7AO1NRS71b+qOzKMfgt9nldo
/QbShMDtARxemOFyfhXV9eu9I7svxzE6lIgJ4+JZqQt998MEhjuIyy+1Xb35KYRQ
ddjJtarDFu4rAKlzuNcdggZJSL1x4+HlyJjNcxKep9LwlogcCAgvPOD8ZoRWWfY5
dsU7GeU7loBgwAbDckN+qG2O3XcNuaHHZoLNQxNguQLvuW0UBRLHJw9zBt9XCnc+
BbyMhq8Q7jezVOMp18v8X80AdtsUUl4Zq62YkPOBfbttaDeUJxjgR0U6shAdYlQg
d6KXvMZxSuvUBQJXa1n/S8XUTwJJGNdtYc9gECWEw7wrg6WGtuuILSPpZJtrw/QI
ZC+023TxKL70geAoWLFsjrQqiBPFFEUGmGf82LFUfbjBZde2nfA=
=zLCf
-----END PGP SIGNATURE-----

--y6src7lkqcwzlepl--
