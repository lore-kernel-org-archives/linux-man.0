Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598654;
	b=jFVdC3DIBzz0mNI+Jp1UmjYYS8hNsjs2VTL4bk+MWWFC/s5QAhrWNpv1TyTieyGFKFx9
	 fOpo/KAtU4rsrVAvBHi9L76aAnkz6iiAHFBj2bKw2lljsrMpmZh3bUZg/KfnjBlus5p1O
	 OR3YCJMWvnvLa4GdVWNuXxxf0ZvRf9l6TM5KaHvg5kJqTbpZbtp0lAIxSu/xMMsEgFURf
	 JXYVXNHPCxup5XXQuexrIN+J1+xY/xNnLoyRnxP3POuT0i+TpoDlS54KboPM7YMgjSXII
	 e1TD9jKS8h9tpyzsx7uCcLs8ecUQ5FfS8jJ7XwFWSZGg03Wi67MWx9UxUAaZRryH3Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=6OMEj/qSFumFTgWkxDp2HZuj+4zY2l595r/3jkV9Foc=;
	b=iSqPdLSVl/TLj4DB8zlOlWEAz5vZCsfV/Vg7driI5il7hdel2F46LFne8YA8dzTDqg9j
	 pcLn4rqAKeVgzQ3qH3WpkqgLtBfreeDT0iUclmvXAAdox6DnOwAPoxkVf2M2XqU82R9d0
	 P7o3yg+WLqLmZzrfzbv6z+2G2t6Yv/OyeqEl/kLIF7wGYu4Ex5vHkHa9bYZXI1RPECvFG
	 Qr+znD/2cYnOBQrv3FUeRLytRyd4M6ZNwGHX6AE3TohzDF3OR2iOSWNdNRIq2hZerv9ZM
	 rqiFMBygcV4+BrRYmKNp8jzt0BiNMXdeyi7buh1cWkUr8Ke+eHse+x2D7vXXLmnmTbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcSDg0sr;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE23F606A686
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 12:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE23F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcSDg0sr
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7d5547177so18288587b3.0
        for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 04:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598649; x=1798203449; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6OMEj/qSFumFTgWkxDp2HZuj+4zY2l595r/3jkV9Foc=;
        b=BcSDg0srj5W7LTWEcCszlBBo+uo37tfclsJZhpPQhtAAU/UU0yeLsmPctn6Y8MGG29
         81OMf0Ww+MK6Zy7wO2c9k7upmx7ewQCqU/T4tUMO41z2rWajP9gVC3z9Z5m/f5o8uAsX
         YlutaBtCD7oWPB8z5TZw/9spijV/MpehXYjEDoMN6Xj7MWKPC448/RJk4qAeuYD8HMxj
         WKtM/xFPQsYhDWrcHgfqH7+7Y5trDS0elRFvKsf2XNrRcJ0ISrwoPaMNYZKM4Qh8dqvz
         DacqZT3ss7DHKd3t+qYJyMAPLqWgfF9rSrFmdNbzjR/G/3pmEyBJLSueGbGfvlUPjbed
         fbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598649; x=1798203449;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OMEj/qSFumFTgWkxDp2HZuj+4zY2l595r/3jkV9Foc=;
        b=0/B8F5fj95KYxjDNqxio/Ci0ki2tqRy98rAZEfXAixVEEw714BCOxtFMcvmS8pSJXv
         +aIqGRXCVSnokSGzLDGcNvHv1kBQtfe6TKrV5TNOJyCqIb+FDOCF14dB06NrOxzVC08D
         6IRax1FO2Oy2HEUSbVdCxQ9HRgbFsJXrsoArM3eWHxLppJIvFF/05MX2aX99mZf4UAF+
         P7Ee+YIhE5JGzgSs6brOnKQFQ5T/gL+gSITxYQ+VmTrX2nd7VLyp0mRjHny5Sj8wQTvb
         zc4QED2AePLlrkAy9k5UEUsZgOT0q/AWvTqwzAXNDiEvxvDVmgDCwd4O+fWqvOTLe2oH
         S/dQ==
X-Gm-Message-State: AB4q+uF/ECwUxZ4v7TcbXz0X7GgByAln4OzcTSMOkHtRn2Yfdg1Y3C9O
	VygXRmDlz+Gade/mUFPMIb12X2UYjTZE9T0+GsbKx6wGKFRTyvZl/gMluWC5/Q==
X-Gm-Gg: AZFdTZd/ke0l/yqV+zdzhd1z0/aEUu+rcDEEJ3Dx0nPTPB4qQGy6mlVTxDX/80rwAiS
	eHE6QXjMR0raoi7mfQJwEErYqOcU9zxrQsV9Qch4R59tJis/vFUb6pFMgLvgJ1Llh75sQZHrHRx
	A5J1Y9F87zvUqMP3osPYZgoRj8Hn1+IVtgjGofkxN5CRCJIdSfBfs80jSWz7smFHTHbTpttEIaM
	ftTcHQ7sz6g4TkllsBhiTXpieJ8Er8HnYRKoksKT4yYBA9HpK8r3BYSQDKVf3v/vIEc3QfQkrw5
	/G/yt+xFbF9tUamEaj6zf+yHypJSd8zhoenVLgB5at2y92tz/0+t/V0sJN0OoFb6MfVyk3749Na
	YzvHHvZl/Rl9qewWwG77lj8P3UPhnE+5bJFrZ67DIkLH6I4E/22SbqQv8eLm3IeScp8HdyjGErY
	PzhC6ms4kYDs1ObkQlViO5EhLLn9ZmPvj08HeCNTsg+gEG+CKt6Ege/mnE8W1pqA3khtOwu6ncA
	u4TlHXneuKt9CftTBTQK1fgr31RujNtYqTFbrnWd9WHZaoMXr2VMv+NVuoa1h6dLME/tIOMyj0p
	JqGIR1zQ46c8omnQ82wr3W47ro9e4EtYkxp2RIY=
X-Received: by 2002:a05:690c:8006:10b0:8b4:d66a:1fec with SMTP id 00721157ae682-8b7d89fab2fmr12684557b3.62.1797598648385;
        Fri, 18 Dec 2026 04:57:28 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm53405107b3.14.2026.12.18.04.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:57:27 -0800 (PST)
Date: Fri, 18 Dec 2026 06:57:25 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: [PATCH v3] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <20261218125725.3xxcofuwlov5lzdr@illithid>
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
	protocol="application/pgp-signature"; boundary="yxczdifdddrxblep"
Content-Disposition: inline


--yxczdifdddrxblep
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [PATCH v3] man/*: Prepare for migration to MR macro (1/2)
MIME-Version: 1.0

Drop prefixed hyphenation control escape sequences from man page cross
references; the `MR` macro ensures that man page names are not
automatically hyphenated.

This change temporarily exposes the man page names to automatic
hyphenation.

Changes in v3:
* Rebase on current 'man-pages' master branch.
* Drop patch 2/2 as Alex has already applied it to the master branch.

Changes in v2:

* Explain, in commit logs, temporary minor formatting regressions.  The
  migration itself will resolve these.

Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>
---
 man/man1/git-bisect-rebase.1      | 12 ++++++------
 man/man2/syscalls.2               |  4 ++--
 man/man3/pthread_setcancelstate.3 |  2 +-
 man/man3/sigpause.3               |  2 +-
 man/man3/static_assert.3          |  4 ++--
 man/man3head/printf.h.3head       |  8 ++++----
 man/man5/ld.so.conf.5             |  2 +-
 man/man5/tunables.conf.5          |  4 ++--
 8 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/man/man1/git-bisect-rebase.1 b/man/man1/git-bisect-rebase.1
index 5580b6416..a4cd22a32 100644
--- a/man/man1/git-bisect-rebase.1
+++ b/man/man1/git-bisect-rebase.1
@@ -16,7 +16,7 @@ .SH SYNOPSIS
 .RI [ \-\-abort | \-\-continue | \-\-quit ]
 .YS
 .SH DESCRIPTION
-.BR \%git\-bisect\-rebase (1)
+.BR git\-bisect\-rebase (1)
 rebases
 .I branch
 on top of
@@ -27,17 +27,17 @@ .SH DESCRIPTION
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
@@ -55,7 +55,7 @@ .SS Mode options
 but HEAD is not reset.
 .SS git\-bisect(1) options
 The following options are interpreted as if by
-.BR \%git\-bisect (1).
+.BR git\-bisect (1).
 .TP
 .B \-\-first\-parent
 .SS git-rebase(1) options
@@ -69,7 +69,7 @@ .SS git-rebase(1) options
 .IR branch .
 .P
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
 T}	2.6	T{
 Name of
-.BR \%sched_getaffinity (2)
+.BR sched_getaffinity (2)
 on SPARC and SPARC64
 T}
 \f[B]sched_get_priority_max\f[](2)	2.0
@@ -708,7 +708,7 @@ .SS System call list
 .BR sched_set_affinity (2)
 T}	2.6	T{
 Name of
-.BR \%sched_setaffinity (2)
+.BR sched_setaffinity (2)
 on SPARC and SPARC64
 T}
 \f[B]sched_setaffinity\f[](2)	2.6
diff --git a/man/man3/pthread_setcancelstate.3 b/man/man3/pthread_setcancel=
state.3
index c5f6841c2..e8cd9a93b 100644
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
index 006227b80..4652ef362 100644
--- a/man/man3head/printf.h.3head
+++ b/man/man3head/printf.h.3head
@@ -227,15 +227,15 @@ .SH ERRORS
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
--=20
2.39.5

--yxczdifdddrxblep
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmslLX8ACgkQ0Z6cfXEm
bc62eg//UXkWqs8T33q/ne7Ve6+g4x8RBdqwPDn0NKquHXzQmvE4K3+1pTlmKBxU
4ukJb9AZiffx6XAOxlQIwnIIDfiX2+//AuBCYPogRYMVFgqxJSb0EpscAbjnmr9j
d2JL7ig4hYFYX5P9tM/95ChaFgQqbim7M6UUmG9491XyAMVF3PZ3q+wvR+vzBYNf
bxT++I46OapSRinqyKTi7B/MOu1yyGWTvh9yU/EGmv5Nj5C1QUvUf0FpafPu0w/b
FWjnxs3GLyLTAItZH9VLwVAyVsRLvshv/E1Jx/p94SWdZ2rdnbhlqBtXUCb/Wz3x
qXjwfM5KhdD+AsavcEJZSXnmRXi2XnPvrWucxZOktz8aE3CBqER7VwBfKsjhUZTq
C+34+5Z8Ws7e8v1PczmTi4mUC73mEwBdN0UE8gw8QZe1yNr0f+46MI9SsoNgvg67
5Dg9ASfTgDet6L+0htMoozSeYWya9dwuw3tEzdJq/GEao4XcfZX8cJp0puRRMSCW
//CxvflQZ2ZpWSzH0lCR4YLQuBPQyMayi+YCkZ73djkRydn774adKW6gd5cIZ+uP
Iif777S22Qk/MzYx7HabTLvjeVknEJwanJg5aDuA8svpAVsi3nzvwk9CWwfjyQTF
2eXq6bNjGgh7AIWffiQkJ3HXBAokSyaSmDbMsH/G3KzelPwCE/s=
=tsxh
-----END PGP SIGNATURE-----

--yxczdifdddrxblep--
