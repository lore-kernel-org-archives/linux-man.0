Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759515;
	b=IKdmAvMLJSLzniemjsth8yFGOIgxHKWCvm2BaGw0VX8JsMBQKWVbc6wshAY0tCHRTQ+x
	 /bGRlW//IzWnmIWl+BxQ/ub5SGYgrGUMPY2RzVI2XUpxE6zEl/Y7IiF0+jPRIlx+Zz8UA
	 PvMOA3Qi8xhluu0oGz0An5n3btAlUBJbm1hMXc8FmeZpVyk0UUjKKO/Jof7uJjaLMqs63
	 dBFsPTU8H7mD7iRJMOTQDeKYZbxhRacebAAMQiYFLRFTIMQloFu4cU7yR5L7EOGXhHtDb
	 r6US433w3jkUvhfgqbd6ur2v9mLK8LsFBoIAqSopSJX+p8djV0mN0XIIfCV2/R+IMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759515;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=agEpS57KymbdscChNIUa2fBEKagwTSl7qjhTh7rZNQQ=;
	b=iwi+7WDM1M3Ntbv+gE6MTTyfs41sJEnUc8kWlcC7SctiI1NsXS4kT27TQChjD3xlNso/
	 Szc4X5OTfmVRkF1IpgtkvNagAhKqGZdAsyEcw5Mi2dq5Z6qTSABN0rhMUy9U0axk7UZ7N
	 bnN9v4JbBPqy3OgGN3f4LOXzWa1q3r81fE8s+ejAia6TG9t1jVJoJPyVQbb8M37NPhiQO
	 2IKpMp4+Ek7V4nLUMtCDuBTTU4hrhZqqj2XKYWS4rJYPTqYCPMEeYksmtIxFZ9vTQ+yfL
	 P9A0c76HpuUawhRf2asl8MDbnFpok+8Q9HUzx6ofyqaKUDnMIwuTcqFuw6ykrqlHoIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3BR+nGv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09899606A31D
	for <linux-man@vger.kernel.org>; Tue,  8 Dec 2026 19:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3BR+nGv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D627D1F0092B;
	Tue,  8 Dec 2026 19:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759514;
	bh=agEpS57KymbdscChNIUa2fBEKagwTSl7qjhTh7rZNQQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H3BR+nGvx0AYGxHqZFZU4xozuayEELQAYnEhqu883p6XUz1P8WLz3TQ84CO9S+QAM
	 bXzMBBgocszDOtwQhCROBedROGOT2GbB+dtUFB6K7W5gJ3FVnDTW7LUZVcu6uR4M+W
	 wAsaUei65lRCKN+ccTa/P7X+/0kuXbXvPkLOXS+Oda654FAjt8tOhcjzEcaHNk3Kun
	 IOM47WGGs8M1KeHT4YbHS3XmQVQN4qO1mNK1SHeKeumIR0SPmivvcMcSo3ApHO21YQ
	 KcbMQPYI0ALyag8ru6Ze99DjgbFkoVjw1bElD70ltNcbVdeHpsX51akilQD4PXT1hG
	 U7PHuYn8nP5qQ==
Date: Tue, 8 Dec 2026 20:51:51 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: groff@gnu.org, linux-man@vger.kernel.org
Subject: Re: MR.sed rides again (was: groff 1.25.0 released)
Message-ID: <axhfRfgYNZFgMwPe@devuan>
References: <20261108200022.5xbnilb3ut4qef6w@illithid>
 <avDd1g8KQ9tzkUzF@debian>
 <20261208115633.hbub2hdbk4fmyqic@illithid>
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
	protocol="application/pgp-signature"; boundary="p6brqyenpozazugq"
Content-Disposition: inline
In-Reply-To: <20261208115633.hbub2hdbk4fmyqic@illithid>


--p6brqyenpozazugq
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: groff@gnu.org, linux-man@vger.kernel.org
Subject: Re: MR.sed rides again (was: groff 1.25.0 released)
Message-ID: <axhfRfgYNZFgMwPe@devuan>
References: <20261108200022.5xbnilb3ut4qef6w@illithid>
 <avDd1g8KQ9tzkUzF@debian>
 <20261208115633.hbub2hdbk4fmyqic@illithid>
MIME-Version: 1.0
In-Reply-To: <20261208115633.hbub2hdbk4fmyqic@illithid>

Hi Branden,

> Date: 2026-12-08 05:56:33-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> Hi Alex,
>=20
> At 2026-11-08T22:15:36+0100, Alejandro Colomar wrote:
> > > Date: 2026-11-08 14:00:22-0600
> > > From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
> > >
> > > We are pleased to announce the availability of groff 1.25.0.
> > [...]
> > >=20
> > > Acknowledgements
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >=20
> > > We'd like to thank the following people for helping ensure the
> > > quality of this release.
> > >=20
> > > Alex Colomar
> >=20
> > :-)
> >=20
> > Would you mind having a look at Mr. Sed and his friends?
> > (Unless/after you have any regression reports.)
>=20
> Please review the attached file and advise how you'd like the changes
> further communicated.  The script-driven ones are (mostly) too large to
> handle through vger, as we've seen.

You can send a normal patch set with the preparation commits --which are
small--, and then we can see what to do after that.  (I guess you can
send the script and commit message for the large patch and I can
re-create it.)

>=20
> > BTW, I have some old patches for you, and I'd need you to bump gnulib
> > to be able to work on them.  Would you mind bumping it?
>=20
> I plan to bump it shortly after 1 January (when they tag a new stable
> branch)--will that be too late?  :)

That's fine.  Especially, given how much time has passed already, this
is just a rounding error.  :)


Have a lovely night!
Alex

>=20
> Regards,
> Branden

> $ git log --reverse -p origin..0a27b3dd9 | cat
> commit 34d56948d3484a1aa0e58da38b10340228522356
> Author: G. Branden Robinson <g.branden.robinson@gmail.com>
> Date:   Tue Dec 8 04:25:26 2026 -0600
>=20
>     man/*: Prepare for migration to MR macro (1/2).
>    =20
>     Drop prefixed hyphenation control escape sequences from man page cross
>     references; the `MR` macro ensures that man page names are not
>     automatically hyphenated.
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
>  T}     2.6     T{
>  Name of
> -.BR \%sched_getaffinity (2)
> +.BR sched_getaffinity (2)
>  on SPARC and SPARC64
>  T}
>  \f[B]sched_get_priority_max\f[](2)     2.0
> @@ -708,7 +708,7 @@ .SS System call list
>  .BR sched_set_affinity (2)
>  T}     2.6     T{
>  Name of
> -.BR \%sched_setaffinity (2)
> +.BR sched_setaffinity (2)
>  on SPARC and SPARC64
>  T}
>  \f[B]sched_setaffinity\f[](2)  2.6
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
>=20
> commit 0a27b3dd913bc6d7a5165e2465dd0d1f9be78db1
> Author: G. Branden Robinson <g.branden.robinson@gmail.com>
> Date:   Tue Dec 8 05:11:19 2026 -0600
>=20
>     man/*: Prepare for migration to MR macro (2/2).
>    =20
>     Normalize whitespace between `BR` macro arguments.
>    =20
>     This fixes several instances of incorrect boldfacing of the man secti=
on
>     (or "chapter", contrast the within-page sectioning of the `SH` macro).
>=20
> diff --git a/man/man2/madvise.2 b/man/man2/madvise.2
> index 478b068e7..6f503e9d2 100644
> --- a/man/man2/madvise.2
> +++ b/man/man2/madvise.2
> @@ -619,7 +619,7 @@ .SS Linux-specific advice values
>  or
>  .BR VM_IO ,
>  or secret memory regions created using
> -.BR memfd_secret(2) .
> +.BR memfd_secret (2) .
>  .IP
>  Note that with
>  .BR MADV_POPULATE_READ ,
> @@ -668,7 +668,7 @@ .SS Linux-specific advice values
>  or
>  .BR VM_IO ,
>  or secret memory regions created using
> -.BR memfd_secret(2) .
> +.BR memfd_secret (2) .
>  .IP
>  Note that with
>  .BR MADV_POPULATE_WRITE ,
> @@ -903,7 +903,7 @@ .SH ERRORS
>  or
>  .BR VM_PFNMAP ,
>  or secret memory regions created using
> -.BR memfd_secret(2) .
> +.BR memfd_secret (2) .
>  .TP
>  .B EINVAL
>  .I advice
> diff --git a/man/man2/memfd_create.2 b/man/man2/memfd_create.2
> index 304db507b..bf8675f43 100644
> --- a/man/man2/memfd_create.2
> +++ b/man/man2/memfd_create.2
> @@ -231,7 +231,7 @@ .SH NOTES
>  In particular, it can be used as an alternative to creating files in
>  .I tmp
>  or as an alternative to using the
> -.BR  open (2)
> +.BR open (2)
>  .B O_TMPFILE
>  in cases where there is no intention to actually link the
>  resulting file into the filesystem.
> diff --git a/man/man2const/FS_IOC_SETFLAGS.2const b/man/man2const/FS_IOC_=
SETFLAGS.2const
> index 605ebd880..671bebae3 100644
> --- a/man/man2const/FS_IOC_SETFLAGS.2const
> +++ b/man/man2const/FS_IOC_SETFLAGS.2const
> @@ -73,7 +73,7 @@ .SH DESCRIPTION
>  .BR FS_DIRSYNC_FL " \[aq]D\[aq] (since Linux 2.6.0)"
>  Write directory changes synchronously to disk.
>  This flag provides semantics equivalent to the
> -.BR mount  (2)
> +.BR mount (2)
>  .B MS_DIRSYNC
>  option, but on a per-directory basis.
>  This flag can be applied only to directories.
> $ cat go.sh
> sh migrate-01.sh
> git add man
> git commit -m 'man/*: Migrate to MR (1/6).'
> sh migrate-02.sh
> git add man
> git commit -m 'man/*: Migrate to MR (2/6).'
> sh migrate-03.sh
> git add man
> git commit -m 'man/*: Migrate to MR (3/6).'
> sh migrate-04.sh
> git add man
> git commit -m 'man/*: Migrate to MR (4/6).'
> sh migrate-05.sh
> git add man
> git commit -m 'man/*: Migrate to MR (5/6).'
> sh migrate-06.sh
> git add man
> git commit -m 'man/*: Migrate to MR (6/6).'
> $ bash go.sh
> [...snip...]
> $ git log --reverse HEAD~6..HEAD | cat
> commit e4df0f81417c641b8253e9a584e6b9d25a49a9d1
> Author: G. Branden Robinson <g.branden.robinson@gmail.com>
> Date:   Tue Dec 8 05:37:32 2026 -0600
>=20
>     man/*: Migrate to MR (1/6).
>    =20
>     This change performed with the following script.
>    =20
>       #!/bin/sh
>    =20
>       # xref lacks suffix, page lacks tables
>    =20
>       render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"
>       pages=3D$(git grep -EL '^\.(TS|so)' man/man* \
>           | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
>       $render $pages > before.txt
>       pre=3D$(cksum < before.txt)
>       sed -Ei 's/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:graph:]]+) \(([[:digi=
t:]][[:alnum:]]*)\)$/\1.MR \2 \3/' $pages
>       $render $pages > after.txt
>       post=3D$(cksum < after.txt)
>    =20
>       if [ "$pre" !=3D "$post" ]
>       then
>           echo page content changed: >&2
>           diff -u before.txt after.txt
>           exit 1
>       fi
>    =20
>       rm before.txt after.txt
>=20
> commit 8b6d9bc71f5c01a3a7fc03ebb77306a0bec9633c
> Author: G. Branden Robinson <g.branden.robinson@gmail.com>
> Date:   Tue Dec 8 05:37:43 2026 -0600
>=20
>     man/*: Migrate to MR (2/6).
>    =20
>     This change performed with the following script.
>    =20
>       #!/bin/sh
>    =20
>       # xref has suffix, page lacks tables
>    =20
>       render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"
>       pages=3D$(git grep -EL '^\.(TS|so)' man/man* \
>           | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
>       $render $pages > before.txt
>       pre=3D$(cksum < before.txt)
>       sed -Ei 's/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:graph:]]+) \(([[:digi=
t:]][[:alnum:]]*)\)(.*)$/\1.MR \2 \3 \4/' $pages
>       $render $pages > after.txt
>       post=3D$(cksum < after.txt)
>    =20
>       if [ "$pre" !=3D "$post" ]
>       then
>           echo page content changed: >&2
>           diff -u before.txt after.txt
>           exit 1
>       fi
>    =20
>       rm before.txt after.txt
>=20
> commit cbb758b56060f6472c92237a9a6c6d19e4d38413
> Author: G. Branden Robinson <g.branden.robinson@gmail.com>
> Date:   Tue Dec 8 05:38:02 2026 -0600
>=20
>     man/*: Migrate to MR (3/6).
>    =20
>     This change performed with the following script.
>    =20
>       #!/bin/sh
>    =20
>       # no xref suffixes, page has tables, migrate outside of tbl regions
>    =20
>       render=3D"nroff -t -d AD=3Dl -r HY=3D0 -man -P -cbou"
>       pages=3D$(git grep -EL '^\.so' man/man* \
>           | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
>       $render $pages > before.txt
>       pre=3D$(cksum < before.txt)
>       sed -Ei '/^\.TS/,/^\.TE/b;s/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:grap=
h:]]+) \(([[:digit:]][[:alnum:]]*)\)$/\1.MR \2 \3/' $pages
>       $render $pages > after.txt
>       post=3D$(cksum < after.txt)
>    =20
>       if [ "$pre" !=3D "$post" ]
>       then
>           echo page content changed: >&2
>           diff -u before.txt after.txt
>           exit 1
>       fi
>    =20
>       rm before.txt after.txt
>=20
> commit e44fca61f003f6f71b066e28405c7c2cabb272c1
> Author: G. Branden Robinson <g.branden.robinson@gmail.com>
> Date:   Tue Dec 8 05:38:23 2026 -0600
>=20
>     man/*: Migrate to MR (4/6).
>    =20
>     This change performed with the following script.
>    =20
>       #!/bin/sh
>    =20
>       # xrefs have suffixes, page has tables, migrate outside of tbl regi=
ons
>    =20
>       render=3D"nroff -t -d AD=3Dl -r HY=3D0 -man -P -cbou"
>       pages=3D$(git grep -EL '^\.so' man/man* \
>           | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
>       $render $pages > before.txt
>       pre=3D$(cksum < before.txt)
>       sed -Ei '/^\.TS/,/^\.TE/b;s/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:grap=
h:]]+) \(([[:digit:]][[:alnum:]]*)\)(.*)$/\1.MR \2 \3 \4/' $pages
>       $render $pages > after.txt
>       post=3D$(cksum < after.txt)
>    =20
>       if [ "$pre" !=3D "$post" ]
>       then
>           echo page content changed: >&2
>           diff -u before.txt after.txt
>           exit 1
>       fi
>    =20
>       rm before.txt after.txt
>=20
> commit 06a1d60d103967af01459c0c4577f3a630cb40e6
> Author: G. Branden Robinson <g.branden.robinson@gmail.com>
> Date:   Tue Dec 8 05:38:43 2026 -0600
>=20
>     man/*: Migrate to MR (5/6).
>    =20
>     This change performed with the following script.
>    =20
>       #!/bin/sh
>    =20
>       # no xref suffixes, page has tables, migrate text blocks inside tbl
>       # regions
>    =20
>       render=3D"nroff -t -d AD=3Dl -r HY=3D0 -man -P -cbou"
>       pages=3D$(git grep -EL '^\.so' man/man* \
>           | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
>       $render $pages > before.txt
>       pre=3D$(cksum < before.txt)
>       sed -Ei '/^\.TS/,/^\.TE/!b;/T\{$/{:loop;n;s/^(\.\\["&] ?)?\.BR ([[:=
alpha:]_][[:graph:]]+) \(([[:digit:]][[:alnum:]]*)\)$/\1.MR \2 \3/;/^T\}/!b=
 loop;/T\{$/b loop}' $pages
>       $render $pages > after.txt
>       post=3D$(cksum < after.txt)
>    =20
>       if [ "$pre" !=3D "$post" ]
>       then
>           echo page content changed: >&2
>           diff -u before.txt after.txt
>           exit 1
>       fi
>    =20
>       rm before.txt after.txt
>=20
> commit 9154131aa7da2b6543a6e44487b2047b19ec34eb
> Author: G. Branden Robinson <g.branden.robinson@gmail.com>
> Date:   Tue Dec 8 05:39:03 2026 -0600
>=20
>     man/*: Migrate to MR (6/6).
>    =20
>     This change performed with the following script.
>    =20
>       #!/bin/sh
>    =20
>       # xrefs have suffixes, page has tables, migrate text blocks inside =
tbl
>       # regions
>    =20
>       render=3D"nroff -t -d AD=3Dl -r HY=3D0 -man -P -cbou"
>       pages=3D$(git grep -EL '^\.so' man/man* \
>           | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
>       $render $pages > before.txt
>       pre=3D$(cksum < before.txt)
>       sed -Ei '/^\.TS/,/^\.TE/!b;/T\{$/{:loop;n;s/^(\.\\["&] ?)?\.BR ([[:=
alpha:]_][[:graph:]]+) \(([[:digit:]][[:alnum:]]*)\)(.*)$/\1.MR \2 \3 \4/;/=
^T\}/!b loop;/T\{$/b loop}' $pages
>       $render $pages > after.txt
>       post=3D$(cksum < after.txt)
>    =20
>       if [ "$pre" !=3D "$post" ]
>       then
>           echo page content changed: >&2
>           diff -u before.txt after.txt
>           exit 1
>       fi
>    =20
>       rm before.txt after.txt
> $ cat find-stragglers.sh
> #!/bin/sh
>=20
> pages=3D$(git grep -EL '^\.so' man/man* \
>     | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
> grep -En '^\.BR [[:alpha:]_][[:graph:]]+ *\([[:digit:]][[:alnum:]]*\)' $p=
ages
> $ bash find-stragglers.sh || echo NO STRAGGLERS
> NO STRAGGLERS




--=20
<https://www.alejandro-colomar.es>

--p6brqyenpozazugq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsYX9AACgkQ64mZXMKQ
wqlINBAAmqUndCfso2XwExgBmXcspx3w/9vKvGaNx8j8VshpBQnn9nGPF7WyHeLr
/fH7h0yKjnt7cD51fXL+LKTUCht+LQ5D/San4jbCcpRb1y8nXjz76kGFsTDB5c0/
Eq/xzsYFoOcu29v3Ohqfs4XOk1GrRqI2svPZTuhUnzB149wrQknsnU+x5ozNWuh6
1T/1orQ6ofG+VsJydxYxuAFHiHTFFyzGKgCvxiuspq+X11jXqCZOoGbnFY/9c/Yl
3XYm/knO5wkcXtVBdr2+P+1fgtGtEdPkf7pM60NGv8Jt3fWpcSA3AoI0AbDnTcob
Vazb6EHI/cgVCpGn5rkbAZTvDmij0AhQUfgTDijR3HKrHErvY4sxuEZfuhjnhViN
nrUdMU+BXxYpu6AkPH1ZErwHYoXDcIa7ubWVY561CKTCtIpzeN4ceoX1wNF3zcML
H27Da0doYu2hddkb4iq4Ua+GdzQvVEmhT+HxINPJicrPjrEeyBD+uTnXoIcLi+Cm
6up7pT13pi5sBvn4dE6p7bD92O9QCKAwQTnw5dnzHbhwvPIax9Z73DjVX2tDdk5i
aKs44v2jPjCXfC6FDq2m838K4h2fsSdeDOz7i/AiWg4zLstkk8SHnv6PRT2Wt7Bx
dT7VhM5hIxwZ07X2ZDbyWGyi737Zr4UaZIDJCJvZMO75UEE9JJE=
=UTCd
-----END PGP SIGNATURE-----

--p6brqyenpozazugq--
