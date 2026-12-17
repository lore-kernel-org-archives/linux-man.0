Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522901;
	b=EwoBaxl/Je2znDww6/VaIHWCV8sIi7JyjDTgjl6N1DAd+951HGmRiATjdM1cH1RBcPJf
	 HclwF/0m8dkDp1kL6+iBC8qr65KiIP5vkR2yFz1xYWjeokqxzCYGjax8TSq7KgSjQkVjr
	 TCgeZntvFJMe437A+TIgKd6E4O7plyVQz6jGx4adOU5zfGtOWOiXY8EnnDBCDrduSrzcx
	 dx43nCEEhg/6qCWbrTJf82nZb8C8GBtc17b6QpOGGSGcRpJDgkmDLpKG5C/1clDQEaEzN
	 rXdBA9da2UeZPqwqqmH9iU5XYvXmxieeSeyF9EOTUI7orNxlCrjL9RqKGH6fmy/mtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=x4mvVAb4eMJJPw1zRhph5UL/z0zxcyUEsgVG7NIIYDo=;
	b=qD+pcEPB3pisP7St3qmi+3jF9sj2koIYg4gXzC2x+/RJHg+JciVdZiSBkTHN6YAqfohl
	 Kgg103MAbGfr/fGm1HnFt5KggXm9oP75HVivp0iqYoL/8bJqCirbQmZLTvzVrc7Gza1I+
	 RH7aFpaq3Q7fdSSPE3vRLEXeyamRY5vVacYbo8+ueTsOAULxEpSHboj7qW7Y4HVAQIzUT
	 /4mBRWCIx7tB0hoCem2uR+NzjCbjfCRMP54b37gaG0CLherzt7bwvDD1plP9V+oW38k6U
	 mGIrxDUUyEvMX21VRl8uOMvGnRKQdlej4K+dtBJ69VxHOInJVQlRINv8m0sDiCqx8KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbRkAFOj;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C62B606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 15:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C62B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbRkAFOj
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7d0db49c8so8403227b3.0
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 07:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522900; x=1798127700; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x4mvVAb4eMJJPw1zRhph5UL/z0zxcyUEsgVG7NIIYDo=;
        b=gbRkAFOjbtcc6K9rIgm6hqJ5Mz6eBRxyd5g0NKzZFN+hG2brzK1iybg3jVuXXewkLm
         ArzxrUdLjWRoRtu90u50K4SaWwovpLADX1r2UkEL6MEylobIZ5HAAMHg4KbOQ3pCockA
         tYOOOxkVP85DeO8VL2I5WGGUWQWy43Nu9xRlcLEklAXeCRT58LftO+3Y25KOMhLwG9Fa
         hG0we2akm/PmuAhmD7aP74G2rq2Eyrjbqc2Y4NE9IxX9P/jbaMbaLWIxcO4iPmrAIZo8
         j0ee7WLtdUY2OVf6WOiJAnBWyHWAIhcj0fbVapuJ2SoKsWszfy3/ESgH9cEpoJvi/41C
         VCMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522900; x=1798127700;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4mvVAb4eMJJPw1zRhph5UL/z0zxcyUEsgVG7NIIYDo=;
        b=VST0/aK2ePgjRWvidCjc3Th4g4B7G4GXizxwH4bB+PySHefzNZsQx46vT72pxO9Hj/
         yNrFoT6HsnyouR8O8GqKuDYHW4DhXwX9jBj9iXA4z1DYDctr5h0iubszbGVYbYQHDVpt
         PAd6wRok9b5R5EcV2UvQxk0DqDscYrBt/dkKNI22uVZamuugtpdIUs5DnYjHubFLRQR3
         Nm8vF/DQZK9oIKcQbKtecDRmvKEwwmPShD4n8orQ7LGPEnrsxHwLMkSyV8cRUceZ0nR5
         +rZB9AEReNUQJ7qSeO4WWI4e3FttaLMYzmGavHgBZCCSn7y5yw5k7LclV1jWyWeVpe53
         pyUg==
X-Gm-Message-State: AB4q+uGjBxFf5YjISNWIoHLtSYdYIBkM8haAo8gIg53dLIfLl6+9Zo9P
	5f0YE7unO2r0IOGDmg/96TBCne5Iyo0aeOUeP1dGyQA3thCjHoG+XnRK
X-Gm-Gg: AZFdTZeWC4rJ14rOQjt4BDgorEpmYIiU12veIJr9FJm+vD1QYTD350b0UCQxlAMp7Es
	D/ZY3BjDQYCX2cDQL9sgLUq3xR3tRey5YgIav6UEsnh0xOMsd3ajKK2KV6IsKipMS6ajEIR8pt7
	IEmXIDg1Qcip6+z/9qbL+XUPX2HpIfpJ8XtbTYvFFE/uIoiulQHaD6HBxWnzO3RrQpZVjtO55V4
	vE6/jph7rCrkwJJw8T9a7tGAVUj+GrBIRr7aIlU9pS7ehE+8equLKksIaTgVkOtJmxYKo+mgWmD
	r4cgPDZ2+RKddY/b49kGIJw/gx06tDVzs42WV4R1wA5iTEEFx/8FObvvxXRaRK/GsOtxN4Bwn/E
	YSgJeQKK+oJxQDS+BrHWWnj8ATfoDc7j8MI78wURwLwcs41GSkn6fjW5wiLYT1EzOQFFhknm1RY
	As0aBiszy/HYzmyJrME9k7t+NOt/LUDYv2gkPIIlZ33m2h0I7f+A1cLPeNlbSVtssqLvcAFr0Aj
	K8i6Ho2bgsn8eN81OGslUY0SQDLCuunG6+gH/jASSOEohBfMGI5JvbHtLgQQiBci7BWkzIHsHjQ
	GxNadJL2pl1Nts/jPiAYxPH0N+fbZdYGgC1QWXs=
X-Received: by 2002:a05:690c:6893:b0:8b7:bca8:b52f with SMTP id 00721157ae682-8b7d8a44b8dmr6139647b3.65.1797522899843;
        Thu, 17 Dec 2026 07:54:59 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355f7fsm40804047b3.3.2026.12.17.07.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:54:59 -0800 (PST)
Date: Thu, 17 Dec 2026 09:54:57 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <20261217155457.eq4afl2iczvlcwbn@illithid>
References: <20261217155424.7hsjdkc54xjd6rg2@illithid>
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
	protocol="application/pgp-signature"; boundary="rktfhfdclqptdkrd"
Content-Disposition: inline
In-Reply-To: <20261217155424.7hsjdkc54xjd6rg2@illithid>


--rktfhfdclqptdkrd
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
MIME-Version: 1.0

Drop prefixed hyphenation control escape sequences from man page cross
references; the `MR` macro ensures that man page names are not
automatically hyphenated.

This change temporarily exposes the man page names to automatic
hyphenation.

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
--=20
2.39.5


--rktfhfdclqptdkrd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmskBdEACgkQ0Z6cfXEm
bc50fQ/+P+5ASoQm7LuCpj8dM5dEklm8KHUFMglECFqUh4fonM4p6qQtW+GeQh9X
oMaAMY4MQVlTNriQ1zn9GcMQrJx1fkqw/HxTa1DD866Fj+3m8wXAAmloshWNg5Pc
u/6GFtoV2THupjErF/+iAOCPUkODcPxF2Ktms7RZiLY8p4/pJzhVRfh6hde4zYgD
Pbt/3ju4e0RbXUfpVzfPsRYf3VeGaWCSrLE4R3lYvOP3YLxY2g/0uOw31o4luWOg
ekThD5SQp+xqNpkeJ5tP3uhkPBnvFcqrGVUO3ra7cMtkXhlZyZ0EwPTsxndVp/xx
gEFSw4Js6tC0qNIvcQZmFnfbVRsuS0CPcM+JpS77Pbav3X9T8RVhcqXnKXJTxx7e
GYIyIInXmVSRGuVZt5EedEogHsWr7txgNBMqDpEX4vY59hZLQEZx5aD4uTyYpuHr
KrDYZJPlVzUNyaPO+gPxyS1yCbuplGZ0krewvwpBNOXNa04KngM+nQxXHA6mjWyH
xd6kGzTs6JHrN7dbcbVPmYXjtgNG7YmK4veOgHbbS9NVqz0WoJo6AMPRDPTrdhkl
oKpR+xcb8IjSRm4FJ52rBvl5/9fYdar+ajnlbVdiETFQyEo+vBlqmThmD9n4tlAc
Z3nopGMNTNYZ0ACrkXWDcIfIM6yw5PEh3NMr20xcy1Ig9lyOobo=
=KOZz
-----END PGP SIGNATURE-----

--rktfhfdclqptdkrd--
