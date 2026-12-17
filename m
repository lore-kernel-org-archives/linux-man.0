Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514899;
	b=4tAxUb+qmSwyuQq8kyueuFxknEwKI2nE0LZ4xeiLcGR7pOLsls0NfD00OMfOspuwDzpr
	 KnAbv0udp31OmfBmPBUwB+pqc9JF2y+RuTj+uqm5TD0s84UCD8oKvbYUnyK8fSxRTqJ4v
	 dTMtfxU3judSKS7kIlaqt28q/lfnNiAXE6VZOO4LKvKpR+HVf2BkrcOrJa+fMVYvWM1Q4
	 G3YqR2auPx/0+Arz2wdOi3HfTpOUrg/IMjstt+NE6v7a/91VNTBvl44+kCOT+1iGuJFqI
	 q0RhMRWq+AlyosNIVDl7PEa26XQy9JdJQnaT8HT94PplXOjBPA4IkrdUVz3mxF7kUuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5ViUIglYy94UM/X2lXThNO9iheJeS0YAQI+MbyNgepI=;
	b=GmI7kMf0jX4h2kye+9fWQQHF2PKGuloSLIygz2W97eSRp+39UCmwgnAg7B714dHvi2qK
	 0WUEiGriEqxbhwGQzLVyvx5/Z5CX6k5dyVKoB8Kiw9lufIqfcLxFfcfHfKIZ6yblH145a
	 Rg9b9UfHW32ERALO7eZXVKDVFnxH0h6xUmbU7tLjASdCxitrIax3jh4Qrd/hb/ijeuWil
	 11kvQL9yO23Tvsy+6fwFhgwzo62azFeepzmwDdBWQL6bvjxa4sSr4E0K2j0N6oMj0qMRz
	 z79jmkbLnuL9u9YqaCKSQGIPwu05nzsKQczn6a97IP4AOjY/gtgk2yqPpu4IIhefXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEOtUgxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C417606A32D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 13:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEOtUgxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAA7B1F01564;
	Thu, 17 Dec 2026 13:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514898;
	bh=5ViUIglYy94UM/X2lXThNO9iheJeS0YAQI+MbyNgepI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EEOtUgxcsOzCvFr51O8Fn/JTqTe3yqvy+HNgy0oX1owx9XNhaHtFfDGxJVovnS2xW
	 w1Vq3os5LQlQDF/Q503R3zTL+k8XEGpkAOQJxw+afOLWch93LSEaFsSsc6qMm6X1Qr
	 +/A+u15Y0Ko+IMBU6HM/V9AlZYl/QTKdUaSOIf0SQn0xLekx6zcvE7lY8ST6zF+2xF
	 9/f1FP5WulJxcmU4xUGoqwx1ggGuUwhQNOMApV8J3ke6t4M24Tve1wfZA3bEZqvGX/
	 h+vHhvBhZ99uH5tsFKzsOSjjGsXVmo7jRThsChGLSsC3iPXwSlGa9EHN6e1MKXgWRi
	 YGVr+FaWGtOGA==
Date: Thu, 17 Dec 2026 14:41:35 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org
Subject: Re: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <ayPmMBWJ3oxe_iub@devuan>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131330.xmvgbfnxvqvr5h46@illithid>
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
	protocol="application/pgp-signature"; boundary="ljjba2sbwo5f3ykd"
Content-Disposition: inline
In-Reply-To: <20261217131330.xmvgbfnxvqvr5h46@illithid>


--ljjba2sbwo5f3ykd
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org
Subject: Re: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <ayPmMBWJ3oxe_iub@devuan>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131330.xmvgbfnxvqvr5h46@illithid>
MIME-Version: 1.0
In-Reply-To: <20261217131330.xmvgbfnxvqvr5h46@illithid>

Hi Branden,

> Date: 2026-12-17 07:13:30-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> Drop prefixed hyphenation control escape sequences from man page cross
> references; the `MR` macro ensures that man page names are not
> automatically hyphenated.
>=20
> Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>

How about removing the \% after the migration to MR?  Or does MR not
work well if \% is used?  Doing it afterwards would make sure that the
pages read well at any point in history.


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
> index 5ecf8fb37..95a0e400a 100644
> --- a/man/man1/git-bisect-rebase.1
> +++ b/man/man1/git-bisect-rebase.1
> @@ -15,7 +15,7 @@ .SH SYNOPSIS
>  .RI [ \-\-abort | \-\-continue | \-\-quit ]
>  .YS
>  .SH DESCRIPTION
> -.BR \%git\-bisect\-rebase (1)
> +.BR git\-bisect\-rebase (1)
>  rebases
>  .I branch
>  on top of
> @@ -26,17 +26,17 @@ .SH DESCRIPTION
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
> @@ -54,12 +54,12 @@ .SS Mode options
>  but HEAD is not reset.
>  .SS git\-bisect(1) options
>  The following options are interpreted as if by
> -.BR \%git\-bisect (1).
> +.BR git\-bisect (1).
>  .TP
>  .B \-\-first\-parent
>  .SS git-rebase(1) options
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
> index 47f999d3c..446886cfa 100644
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
> index 06c6a478a..a1b73d7c5 100644
> --- a/man/man3head/printf.h.3head
> +++ b/man/man3head/printf.h.3head
> @@ -224,15 +224,15 @@ .SH ERRORS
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
>=20



--=20
<https://www.alejandro-colomar.es>

--ljjba2sbwo5f3ykd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsj5okACgkQ64mZXMKQ
wqleHhAAoeWLRyo4VzvvN8a4aASIxZs6KUpiI98Evjamsn7vnAFhVrGurHYuE6B4
4iQcbIgNV6kqb2cf2A2iLEhqcAboU/yN6/XmAschCXu96rjsnBynhjW9RBnfIlCu
AT7YALcCp1MdYgAfifRgsbng6M4C9uH/aCPwnE1lWX54vDMn2ubceQUnHTw64JNE
JTO3+UcqfaxRqntmnJ6xf/5boZVWoBzQuU0UFkNlN0zooKFQ47mU+Y5VorogW/vJ
OPiZ2ThoeqjX8GG0CcmFQy999DMiJsTAt9djVpx5uVGz82QPs9MIrteB37OVOah6
eAp+QgAqz6myBPx8TsMaW5M6Ze9S1uwhQjAFHF2rfItFuXlyskUBOwsIkXcisv/A
+vVzwRhAio7htHFwq7hPbpMUSj94RWHk6G87iN0bidKldzmBgVUEd2SvKRCSwE2g
bOKxAgP5y9nwQm8MPrG7NnnQC3tvrqzXQmYsSistVtV1Bd4FyblGnsZyNFBbTRq3
1U/24tYWMC5rqIY4Kbg0Gz5vvO8qxkvyYH8PHDiq4vBDm6uRXaYqrlV80KIETQgN
dlCwdmP98wB2fGY4zS5pE9N6RytDm8fWqfizx70NK+PZVTrauGxb3/ebvHQ5Vgtw
JAdKiOXMzCD6K/Y8gJZFEHL2MQfN0Nl03q8JpeTPopbBXEKQCYg=
=t7y7
-----END PGP SIGNATURE-----

--ljjba2sbwo5f3ykd--
