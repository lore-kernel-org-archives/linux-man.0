Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730998;
	b=E+309ajHWHBYHub+1lHLrfHoWOyKZs+8y/wlgp31wN3YnRXB9qS6l9YMtVs8q69D2Kyi
	 MycICHWsTVwUsmTSImHkKuZidor/4Cd4Hw9iwpXLTxlm1gDdfyQEaBiBBndNvt8dafS6u
	 qZATpc5+D6m20YTInAWtfLqrB0UeDWRKf000lMj6XM4CcWX+AIrF43Q8oOd2HGNoq9K6h
	 OkaurHYUUJ8LIXte4zL8IDLxU50Mt9UV/aUNBnz0x6p093SZ9oJ8I5thPkyqT9KZ4gXga
	 iaVBKY7O9A1Y5YZWkoOfESMux1fW7qyGie1HccqXarNPzNou8lydgjLesotdLKUt6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=O1jWANOIkN4kNWW2bwBqHRqJ/WP254rx46+MgoCErlM=;
	b=lhRj9pZb1RHQua3F5GhwgIaRSh+cfjhYuWNM1ma4Z6fbylOzKgpMc/V66wrtlFLAsqWQ
	 fRD+Qn2GdDtsn5dA8upvS0tNY20vvh+1NrLZSsx0jqaGNiRE+Xm3IbdHVZ/zKY2e66ylB
	 SkPQtyIxHM/4hXKdZe036ZgvJ3u2rQdnHKqjLgPUV2RFiOjhklJjfK+2AshjYmvEWhoHk
	 dimmqXlhss6mBk8CouZr+euMJ+z8UHVlbuOdlU2OLBaW6ADv93GAlREkDp0BKN5a0gSnP
	 rwgatD9YRSRdOfdKEqtwfOZJQR9hASJ0/ovICNBmfLABL+5fblwXOuz0FAqrHoa4Twg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhZngP5E;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC70F606A31D
	for <linux-man@vger.kernel.org>; Tue,  8 Dec 2026 11:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC70F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhZngP5E
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b51871c5c4so5981737b3.1
        for <linux-man@vger.kernel.org>; Tue, 08 Dec 2026 03:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730997; x=1797335797; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1jWANOIkN4kNWW2bwBqHRqJ/WP254rx46+MgoCErlM=;
        b=EhZngP5E9phbLs3I2tTQkXkJuvVtpo/30/M3FdVs0mqij3p/99OgYNAije9wetIxtV
         k7bSZDJN8F8+98gI1IQeRENAF29c5Vmv0Q5jhB9NuLLvNvBPoyYExCZN39Z9D5dqlhj6
         RtzP3MrhEy/ouGtHLYa1sqUKNV4xrFNHYMOivH0bQb5Spqp+1t7HF4NrvBcagBPqxp6C
         cpH6o/8b1BVCqMfOF82XBGJCVXNRcyQUjnT+KlRJi8ZeBh3hG3hoDZm5CX0iqzZHSUR3
         dFfARda44+j0WgwBkO5Jm6QvDz/rU78KhQm020p0Kvs7C96aqEDYbeYDb0ivgOnUTVLp
         xNng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730997; x=1797335797;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1jWANOIkN4kNWW2bwBqHRqJ/WP254rx46+MgoCErlM=;
        b=rIqw3RnW7Ld+jxIKdtvb75lDUhWFXnu3iblKF3mqk6R5IxJnO1uoJuFaEw9a9hQDu9
         kpZuyu8hqj0g0DtGBX/m3Naw8Tg1aNJsXneCyTDkz8F/aAsPAw14ifSjhddWxXp/oE2c
         +jZI0d4/P1Pno1GXzvQ9IsxmOGqzhcf06fNa+qXyX8ygpaf7cEd9aWtQIOYrTOTiBo6w
         AvcAeY/erpqoSaia+kZ60Xttic2Oj6eyoLWbl9/UEkV2C+xnTq4STwhgTZvtfuSZDqO+
         TPnthglcbgVw5IfpnfnTqSxjWs0HdZ+QE/MRa6MDpYuhp+Ih/gfhuuXySwpEiXmkCmLB
         8bBA==
X-Forwarded-Encrypted: i=1; AL+hErHCh4KMvisQkAU69JNh42bRSY4nMwPmJaAtNCdR2Qw7fOl9oSdCF8tEkSepzhiiZF7Ti9NZhspBBDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uErKXz38FyU1ANndj8EoVoHVAhn3lWNRsICJR88bdPWDp/U2JCE
	oqpTIdmKB/MLFx6OJ9rh0YkcsyXIFsGVAw2LECBHTCr5yyprvd4JRc/S
X-Gm-Gg: AZFdTZclVjachO4GHPyya+09MDwfTWtKA8f7qAv6rIwAf+8FJacMCD9HYu/vtQaAq0B
	9Sn75W4xozk6JsQQ5RJW9O9aLxR3s5dFJhKR/ru6rmtBZR9WMiGlQfbDvhz2q3zxaB9YzcYUHui
	sQqpAnZC+LERbRoeoA4URnXn+i79qeYqSmij15uokxYf5A2aPcXVDAUwF18CXRHwMjyfCXhSrUV
	/q+ugcn63qg4QbGhMZjc1UxyArmU8xJVWzSh2kTcqdkmURAmkinlp7lKxG6NhKdhnQ3EzqANew9
	y86Yzccl25ONSYgnkRtmMpS7KFW7VLxNnkXCj/CtOx+WsQftYNw9vcsfENhvqs2UDHVcCJU0xfw
	oQAr+/2JwY8RqmJZTpTFPH1MwRfEgh/sd2g8K6EJPAtPOwctE5z93m1y02HLoReRwPtUuRTXyag
	UnlRRM1XmKab540a6wYkm7q4hQYu+Vm4xZJGSNS4Dhudr1aVm/tG/LYy1ZEX/CH8qkLEKfz78B7
	3Qkg8pptL/kkEIAGB6Mdb5LKZSLx9O1Aq5yqbZ9B4jpxAhqjMburEeqtO80pljMPRarXTJ22yoU
	yhRxvsmODfZ9djE7
X-Received: by 2002:a05:690e:1c1e:b0:67d:bf51:700f with SMTP id 956f58d0204a3-68018399516mr1434709d50.23.1796730996466;
        Tue, 08 Dec 2026 03:56:36 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm5811618d50.19.2026.12.08.03.56.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:56:35 -0800 (PST)
Date: Tue, 8 Dec 2026 05:56:33 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: groff@gnu.org, linux-man@vger.kernel.org
Subject: MR.sed rides again (was: groff 1.25.0 released)
Message-ID: <20261208115633.hbub2hdbk4fmyqic@illithid>
References: <20261108200022.5xbnilb3ut4qef6w@illithid>
 <avDd1g8KQ9tzkUzF@debian>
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
	protocol="application/pgp-signature"; boundary="bzmal6p7fd37kyx4"
Content-Disposition: inline
In-Reply-To: <avDd1g8KQ9tzkUzF@debian>


--bzmal6p7fd37kyx4
Content-Type: multipart/mixed; protected-headers=v1;
	boundary="7fk6qb7wrigdm5ol"
Content-Disposition: inline
Subject: MR.sed rides again (was: groff 1.25.0 released)
MIME-Version: 1.0


--7fk6qb7wrigdm5ol
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Alex,

At 2026-11-08T22:15:36+0100, Alejandro Colomar wrote:
> > Date: 2026-11-08 14:00:22-0600
> > From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
> >
> > We are pleased to announce the availability of groff 1.25.0.
> [...]
> >=20
> > Acknowledgements
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > We'd like to thank the following people for helping ensure the
> > quality of this release.
> >=20
> > Alex Colomar
>=20
> :-)
>=20
> Would you mind having a look at Mr. Sed and his friends?
> (Unless/after you have any regression reports.)

Please review the attached file and advise how you'd like the changes
further communicated.  The script-driven ones are (mostly) too large to
handle through vger, as we've seen.

> BTW, I have some old patches for you, and I'd need you to bump gnulib
> to be able to work on them.  Would you mind bumping it?

I plan to bump it shortly after 1 January (when they tag a new stable
branch)--will that be too late?  :)

Regards,
Branden

--7fk6qb7wrigdm5ol
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="mr-sed-log.txt"
Content-Transfer-Encoding: quoted-printable

$ git log --reverse -p origin..0a27b3dd9 | cat
commit 34d56948d3484a1aa0e58da38b10340228522356
Author: G. Branden Robinson <g.branden.robinson@gmail.com>
Date:   Tue Dec 8 04:25:26 2026 -0600

    man/*: Prepare for migration to MR macro (1/2).
   =20
    Drop prefixed hyphenation control escape sequences from man page cross
    references; the `MR` macro ensures that man page names are not
    automatically hyphenated.

diff --git a/man/man1/git-bisect-rebase.1 b/man/man1/git-bisect-rebase.1
index 5ecf8fb37..95a0e400a 100644
--- a/man/man1/git-bisect-rebase.1
+++ b/man/man1/git-bisect-rebase.1
@@ -15,7 +15,7 @@ .SH SYNOPSIS
 .RI [ \-\-abort | \-\-continue | \-\-quit ]
 .YS
 .SH DESCRIPTION
-.BR \%git\-bisect\-rebase (1)
+.BR git\-bisect\-rebase (1)
 rebases
 .I branch
 on top of
@@ -26,17 +26,17 @@ .SH DESCRIPTION
 which introduces a conflict.
 .P
 It uses
-.BR \%git\-bisect (1)
+.BR git\-bisect (1)
 to find the conflicts efficiently,
 and
-.BR \%git\-rebase (1)
+.BR git\-rebase (1)
 to perform the rebase operations.
 .SH PARAMETERS
 .I \%upstream
 and
 .I branch
 are interpreted as if by
-.BR \%git-rebase (1).
+.BR git-rebase (1).
 .SH OPTIONS
 .SS Mode options
 .TP
@@ -54,12 +54,12 @@ .SS Mode options
 but HEAD is not reset.
 .SS git\-bisect(1) options
 The following options are interpreted as if by
-.BR \%git\-bisect (1).
+.BR git\-bisect (1).
 .TP
 .B \-\-first\-parent
 .SS git-rebase(1) options
 The following options are interpreted as if by
-.BR \%git\-rebase (1).
+.BR git\-rebase (1).
 .TP
 .BR \-\-rebase\-merges [=3D\f[I]arg\f[]]
 .TQ
diff --git a/man/man2/syscalls.2 b/man/man2/syscalls.2
index cea26b5ad..620c3e905 100644
--- a/man/man2/syscalls.2
+++ b/man/man2/syscalls.2
@@ -694,7 +694,7 @@ .SS System call list
 .BR sched_get_affinity (2)
 T}     2.6     T{
 Name of
-.BR \%sched_getaffinity (2)
+.BR sched_getaffinity (2)
 on SPARC and SPARC64
 T}
 \f[B]sched_get_priority_max\f[](2)     2.0
@@ -708,7 +708,7 @@ .SS System call list
 .BR sched_set_affinity (2)
 T}     2.6     T{
 Name of
-.BR \%sched_setaffinity (2)
+.BR sched_setaffinity (2)
 on SPARC and SPARC64
 T}
 \f[B]sched_setaffinity\f[](2)  2.6
diff --git a/man/man3/pthread_setcancelstate.3 b/man/man3/pthread_setcancel=
state.3
index 47f999d3c..446886cfa 100644
--- a/man/man3/pthread_setcancelstate.3
+++ b/man/man3/pthread_setcancelstate.3
@@ -130,7 +130,7 @@ .SH HISTORY
 POSIX.1-2001.
 .SH NOTES
 For details of what happens when a thread is canceled, see
-.BR \%pthread_cancel (3).
+.BR pthread_cancel (3).
 .P
 Briefly disabling cancelability is useful
 if a thread performs some critical action
diff --git a/man/man3/sigpause.3 b/man/man3/sigpause.3
index ee1370772..bf85ed3d0 100644
--- a/man/man3/sigpause.3
+++ b/man/man3/sigpause.3
@@ -111,7 +111,7 @@ .SH HISTORY
 .\" __xpg_sigpause: UNIX 95, spec 1170, SVID, SVr4, XPG
 The unfortunate situation with two incompatible functions with the
 same name was solved by the
-.BR \%sigsuspend (2)
+.BR sigsuspend (2)
 function, that takes a
 .I "sigset_t\ *"
 argument (instead of an
diff --git a/man/man3/static_assert.3 b/man/man3/static_assert.3
index 795e567e3..279051c13 100644
--- a/man/man3/static_assert.3
+++ b/man/man3/static_assert.3
@@ -19,7 +19,7 @@ .SH SYNOPSIS
 .fi
 .SH DESCRIPTION
 This macro is similar to
-.BR \%assert (3),
+.BR assert (3),
 but it works at compile time,
 generating a compilation error (with an optional message)
 when the input is false (i.e., compares equal to zero).
@@ -32,7 +32,7 @@ .SH DESCRIPTION
 Since C23, this argument is optional.
 .P
 There's a keyword,
-.BR \%_Static_assert (),
+.BR _Static_assert (),
 that behaves identically,
 and can be used without including
 .IR <assert.h> .
diff --git a/man/man3head/printf.h.3head b/man/man3head/printf.h.3head
index 06c6a478a..a1b73d7c5 100644
--- a/man/man3head/printf.h.3head
+++ b/man/man3head/printf.h.3head
@@ -224,15 +224,15 @@ .SH ERRORS
 .SH STANDARDS
 GNU.
 .SH HISTORY
-.BR \%register_printf_function (3)
+.BR register_printf_function (3)
 is an older function similar to
-.BR \%register_printf_specifier (),
+.BR register_printf_specifier (),
 and is now deprecated.
 That function can't handle user-defined types.
 .P
-.BR \%register_printf_specifier ()
+.BR register_printf_specifier ()
 supersedes
-.BR \%register_printf_function (3).
+.BR register_printf_function (3).
 .SH EXAMPLES
 The following example program registers the 'b' and 'B' specifiers
 to print integers in binary format,
diff --git a/man/man5/ld.so.conf.5 b/man/man5/ld.so.conf.5
index a94e82747..d2d34a982 100644
--- a/man/man5/ld.so.conf.5
+++ b/man/man5/ld.so.conf.5
@@ -11,7 +11,7 @@ .SH DESCRIPTION
 in which to search for libraries.
 .P
 The file is parsed by
-.BR \%ldconfig (8)
+.BR ldconfig (8)
 and the results stored in
 .IR /etc/ld.so.cache .
 .SS Directives
diff --git a/man/man5/tunables.conf.5 b/man/man5/tunables.conf.5
index 53bc99c58..8940e3c05 100644
--- a/man/man5/tunables.conf.5
+++ b/man/man5/tunables.conf.5
@@ -11,7 +11,7 @@ .SH DESCRIPTION
 to alter the runtime library behavior to match their workload.
 .P
 The file is parsed by
-.BR \%ldconfig (8)
+.BR ldconfig (8)
 and the results stored in
 .IR /etc/ld.so.cache .
 The resulting data is read when the program starts execution.
@@ -41,7 +41,7 @@ .SS Directives
 The syntax allows lines to start with the keyword
 .B include
 followed by a
-.BR \%glob (7)
+.BR glob (7)
 pattern.
 Files matching that pattern will be processed
 as if their contents were included at that point.

commit 0a27b3dd913bc6d7a5165e2465dd0d1f9be78db1
Author: G. Branden Robinson <g.branden.robinson@gmail.com>
Date:   Tue Dec 8 05:11:19 2026 -0600

    man/*: Prepare for migration to MR macro (2/2).
   =20
    Normalize whitespace between `BR` macro arguments.
   =20
    This fixes several instances of incorrect boldfacing of the man section
    (or "chapter", contrast the within-page sectioning of the `SH` macro).

diff --git a/man/man2/madvise.2 b/man/man2/madvise.2
index 478b068e7..6f503e9d2 100644
--- a/man/man2/madvise.2
+++ b/man/man2/madvise.2
@@ -619,7 +619,7 @@ .SS Linux-specific advice values
 or
 .BR VM_IO ,
 or secret memory regions created using
-.BR memfd_secret(2) .
+.BR memfd_secret (2) .
 .IP
 Note that with
 .BR MADV_POPULATE_READ ,
@@ -668,7 +668,7 @@ .SS Linux-specific advice values
 or
 .BR VM_IO ,
 or secret memory regions created using
-.BR memfd_secret(2) .
+.BR memfd_secret (2) .
 .IP
 Note that with
 .BR MADV_POPULATE_WRITE ,
@@ -903,7 +903,7 @@ .SH ERRORS
 or
 .BR VM_PFNMAP ,
 or secret memory regions created using
-.BR memfd_secret(2) .
+.BR memfd_secret (2) .
 .TP
 .B EINVAL
 .I advice
diff --git a/man/man2/memfd_create.2 b/man/man2/memfd_create.2
index 304db507b..bf8675f43 100644
--- a/man/man2/memfd_create.2
+++ b/man/man2/memfd_create.2
@@ -231,7 +231,7 @@ .SH NOTES
 In particular, it can be used as an alternative to creating files in
 .I tmp
 or as an alternative to using the
-.BR  open (2)
+.BR open (2)
 .B O_TMPFILE
 in cases where there is no intention to actually link the
 resulting file into the filesystem.
diff --git a/man/man2const/FS_IOC_SETFLAGS.2const b/man/man2const/FS_IOC_SE=
TFLAGS.2const
index 605ebd880..671bebae3 100644
--- a/man/man2const/FS_IOC_SETFLAGS.2const
+++ b/man/man2const/FS_IOC_SETFLAGS.2const
@@ -73,7 +73,7 @@ .SH DESCRIPTION
 .BR FS_DIRSYNC_FL " \[aq]D\[aq] (since Linux 2.6.0)"
 Write directory changes synchronously to disk.
 This flag provides semantics equivalent to the
-.BR mount  (2)
+.BR mount (2)
 .B MS_DIRSYNC
 option, but on a per-directory basis.
 This flag can be applied only to directories.
$ cat go.sh
sh migrate-01.sh
git add man
git commit -m 'man/*: Migrate to MR (1/6).'
sh migrate-02.sh
git add man
git commit -m 'man/*: Migrate to MR (2/6).'
sh migrate-03.sh
git add man
git commit -m 'man/*: Migrate to MR (3/6).'
sh migrate-04.sh
git add man
git commit -m 'man/*: Migrate to MR (4/6).'
sh migrate-05.sh
git add man
git commit -m 'man/*: Migrate to MR (5/6).'
sh migrate-06.sh
git add man
git commit -m 'man/*: Migrate to MR (6/6).'
$ bash go.sh
[...snip...]
$ git log --reverse HEAD~6..HEAD | cat
commit e4df0f81417c641b8253e9a584e6b9d25a49a9d1
Author: G. Branden Robinson <g.branden.robinson@gmail.com>
Date:   Tue Dec 8 05:37:32 2026 -0600

    man/*: Migrate to MR (1/6).
   =20
    This change performed with the following script.
   =20
      #!/bin/sh
   =20
      # xref lacks suffix, page lacks tables
   =20
      render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"
      pages=3D$(git grep -EL '^\.(TS|so)' man/man* \
          | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
      $render $pages > before.txt
      pre=3D$(cksum < before.txt)
      sed -Ei 's/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:graph:]]+) \(([[:digit:=
]][[:alnum:]]*)\)$/\1.MR \2 \3/' $pages
      $render $pages > after.txt
      post=3D$(cksum < after.txt)
   =20
      if [ "$pre" !=3D "$post" ]
      then
          echo page content changed: >&2
          diff -u before.txt after.txt
          exit 1
      fi
   =20
      rm before.txt after.txt

commit 8b6d9bc71f5c01a3a7fc03ebb77306a0bec9633c
Author: G. Branden Robinson <g.branden.robinson@gmail.com>
Date:   Tue Dec 8 05:37:43 2026 -0600

    man/*: Migrate to MR (2/6).
   =20
    This change performed with the following script.
   =20
      #!/bin/sh
   =20
      # xref has suffix, page lacks tables
   =20
      render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"
      pages=3D$(git grep -EL '^\.(TS|so)' man/man* \
          | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
      $render $pages > before.txt
      pre=3D$(cksum < before.txt)
      sed -Ei 's/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:graph:]]+) \(([[:digit:=
]][[:alnum:]]*)\)(.*)$/\1.MR \2 \3 \4/' $pages
      $render $pages > after.txt
      post=3D$(cksum < after.txt)
   =20
      if [ "$pre" !=3D "$post" ]
      then
          echo page content changed: >&2
          diff -u before.txt after.txt
          exit 1
      fi
   =20
      rm before.txt after.txt

commit cbb758b56060f6472c92237a9a6c6d19e4d38413
Author: G. Branden Robinson <g.branden.robinson@gmail.com>
Date:   Tue Dec 8 05:38:02 2026 -0600

    man/*: Migrate to MR (3/6).
   =20
    This change performed with the following script.
   =20
      #!/bin/sh
   =20
      # no xref suffixes, page has tables, migrate outside of tbl regions
   =20
      render=3D"nroff -t -d AD=3Dl -r HY=3D0 -man -P -cbou"
      pages=3D$(git grep -EL '^\.so' man/man* \
          | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
      $render $pages > before.txt
      pre=3D$(cksum < before.txt)
      sed -Ei '/^\.TS/,/^\.TE/b;s/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:graph:=
]]+) \(([[:digit:]][[:alnum:]]*)\)$/\1.MR \2 \3/' $pages
      $render $pages > after.txt
      post=3D$(cksum < after.txt)
   =20
      if [ "$pre" !=3D "$post" ]
      then
          echo page content changed: >&2
          diff -u before.txt after.txt
          exit 1
      fi
   =20
      rm before.txt after.txt

commit e44fca61f003f6f71b066e28405c7c2cabb272c1
Author: G. Branden Robinson <g.branden.robinson@gmail.com>
Date:   Tue Dec 8 05:38:23 2026 -0600

    man/*: Migrate to MR (4/6).
   =20
    This change performed with the following script.
   =20
      #!/bin/sh
   =20
      # xrefs have suffixes, page has tables, migrate outside of tbl regions
   =20
      render=3D"nroff -t -d AD=3Dl -r HY=3D0 -man -P -cbou"
      pages=3D$(git grep -EL '^\.so' man/man* \
          | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
      $render $pages > before.txt
      pre=3D$(cksum < before.txt)
      sed -Ei '/^\.TS/,/^\.TE/b;s/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:graph:=
]]+) \(([[:digit:]][[:alnum:]]*)\)(.*)$/\1.MR \2 \3 \4/' $pages
      $render $pages > after.txt
      post=3D$(cksum < after.txt)
   =20
      if [ "$pre" !=3D "$post" ]
      then
          echo page content changed: >&2
          diff -u before.txt after.txt
          exit 1
      fi
   =20
      rm before.txt after.txt

commit 06a1d60d103967af01459c0c4577f3a630cb40e6
Author: G. Branden Robinson <g.branden.robinson@gmail.com>
Date:   Tue Dec 8 05:38:43 2026 -0600

    man/*: Migrate to MR (5/6).
   =20
    This change performed with the following script.
   =20
      #!/bin/sh
   =20
      # no xref suffixes, page has tables, migrate text blocks inside tbl
      # regions
   =20
      render=3D"nroff -t -d AD=3Dl -r HY=3D0 -man -P -cbou"
      pages=3D$(git grep -EL '^\.so' man/man* \
          | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
      $render $pages > before.txt
      pre=3D$(cksum < before.txt)
      sed -Ei '/^\.TS/,/^\.TE/!b;/T\{$/{:loop;n;s/^(\.\\["&] ?)?\.BR ([[:al=
pha:]_][[:graph:]]+) \(([[:digit:]][[:alnum:]]*)\)$/\1.MR \2 \3/;/^T\}/!b l=
oop;/T\{$/b loop}' $pages
      $render $pages > after.txt
      post=3D$(cksum < after.txt)
   =20
      if [ "$pre" !=3D "$post" ]
      then
          echo page content changed: >&2
          diff -u before.txt after.txt
          exit 1
      fi
   =20
      rm before.txt after.txt

commit 9154131aa7da2b6543a6e44487b2047b19ec34eb
Author: G. Branden Robinson <g.branden.robinson@gmail.com>
Date:   Tue Dec 8 05:39:03 2026 -0600

    man/*: Migrate to MR (6/6).
   =20
    This change performed with the following script.
   =20
      #!/bin/sh
   =20
      # xrefs have suffixes, page has tables, migrate text blocks inside tbl
      # regions
   =20
      render=3D"nroff -t -d AD=3Dl -r HY=3D0 -man -P -cbou"
      pages=3D$(git grep -EL '^\.so' man/man* \
          | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
      $render $pages > before.txt
      pre=3D$(cksum < before.txt)
      sed -Ei '/^\.TS/,/^\.TE/!b;/T\{$/{:loop;n;s/^(\.\\["&] ?)?\.BR ([[:al=
pha:]_][[:graph:]]+) \(([[:digit:]][[:alnum:]]*)\)(.*)$/\1.MR \2 \3 \4/;/^T=
\}/!b loop;/T\{$/b loop}' $pages
      $render $pages > after.txt
      post=3D$(cksum < after.txt)
   =20
      if [ "$pre" !=3D "$post" ]
      then
          echo page content changed: >&2
          diff -u before.txt after.txt
          exit 1
      fi
   =20
      rm before.txt after.txt
$ cat find-stragglers.sh
#!/bin/sh

pages=3D$(git grep -EL '^\.so' man/man* \
    | grep -Ev '(tzfile|tzselect|zdump|zic|time2posix|bpf-helpers)')
grep -En '^\.BR [[:alpha:]_][[:graph:]]+ *\([[:digit:]][[:alnum:]]*\)' $pag=
es
$ bash find-stragglers.sh || echo NO STRAGGLERS
NO STRAGGLERS

--7fk6qb7wrigdm5ol--

--bzmal6p7fd37kyx4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsX8GoACgkQ0Z6cfXEm
bc4NIA/+KmmYT/VHdvin8oOvw/uI2zYCaqNo9yU1c4SlzPX7N1bbXG9qXp5Tgoz1
XPlX/fX4B9qAdvVoB5dAMz4rPRljTjP16K11lMJjK3nLtICfFkzIUd3/0IDh0hW+
fGZFXyDzF4Z0K6w+AcRNa9fWMUpIKzFZqspzJkrUM19N06EKDoeFh+FL/orfq3Hv
etKXsTVr11eHq0euOl4uFYkkGE3IM23pmYYbSEC0Vr5bNOKFlC3aYUu8O02T6+XA
D0ThTbhRdekhzbTuOLcp5+Pk+SeDOYhA2QJOrRIGndzoo4z7o0ZI3uvpg77r3SHT
uQ9UvPrC0gq0UtebbPQy33acofBHThtQBtDrVT97BmrG1FZkNJE0qMjuSED+fyqq
RiPSFwWR/EFZC5U/02mTS6V3GEenJAFxpC/Dg2FZNPLfSp+mOrmPkBIY58loTr+C
sflbWdQKFlh+DRtUOrffm6L7kAzXsk4dshQLzEsGgCsAJp5kV6rc8E5eeF7DVri3
p63RqB7whAslHO/tyZH2U1wyPYBxDZo+1rlmsxbrYJXBtKKlkqktjnoc1heQehWE
aiTCeIbES+kqz+HtXanOf7nUvxjmRlo4YKCNQe6llgPO9ZxF7qRNMO0VjkPl/IPQ
ruSYCbOC1NFM6M7BSlQGNPsKqIePtDKA0mYWqgvSa4ZU8jSHUl4=
=dSO9
-----END PGP SIGNATURE-----

--bzmal6p7fd37kyx4--
