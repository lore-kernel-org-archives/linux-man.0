Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513217;
	b=fTwm02DOQH213vOf8o+k5AUlBSIwPtyQI6Uxpo4vlFkumJ25oIezrmKpoGU7lXHeDyUr
	 9RyRQzamfy2DUjVpARQfRS8AqgomMWDRJ3K/o3aECDy+EqFvYgwIUCYOCY394ouGhe9Vj
	 eBTjMY8fk4ZnYrlf1tjBte02foISMIEDoskcbhMacEkrXJ/hUKDPmnxh4dX0TflhvLPfw
	 ZkEUoMlxdC2rCyP4F5D3hTPVs162pNfngxk7sFb841fB2pbDFdROhSis2FTKZr2rzakle
	 hiF9WcBbeJVKaQfX127TvSKZTYFzN+rD0h3/XsKdGuJQ0I9tGfbYIMTM3rOfx81MVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XkgbFZSKeEYDO/fdcZBwaI/VG1H9ZUUSldO70t4NPy8=;
	b=Sk+V70qpI3PqXGKQicjoke6AJfMwTYjT4GeAfl7dNEpcRKX279W91oMjttowHnr5Elp7
	 avqw9cqE97K88y7ldXG1j9t5TnfSBW8x4vGHxQIoMj/XSsF7Mr5hU+lqS7Jd4SHibKwjZ
	 Z613HM4a01ZJjyCaQPEkM/64Lrr+mjgM0/dHlcjpy62gfcX95JAubN0ujAHvEcIoBUQNz
	 Gnp6dg66Co2bkUBmlEpfWZP21aw0oBK0Dro3Za7UL7NtNOLiUhowX5HSKo5ZAz+ZCRJgA
	 AifiAMGfiWt+rWq0LR/4Za4beX6jcY0FJEFe34lfvo3AXqJhWjV7vXvuEWz7qMGWmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISrkgm7r;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39D7606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 13:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C39D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISrkgm7r
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d86f5328so4822137b3.0
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 05:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513216; x=1798118016; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XkgbFZSKeEYDO/fdcZBwaI/VG1H9ZUUSldO70t4NPy8=;
        b=ISrkgm7rYSMozPzbIRwUc7eZfifWQPI350Tc1iCb1q/wxK7sBD7bsmGlQ3g0yjD7d3
         DnazI/I8zYdTbOsDghVoL6qFfhbPB9B/XXeDDriEnTgiwt+puXBZHqBS6VnK2Rtv0K9d
         YovMjw3uLMl2dTKYIs8i37QxkSz4zB0P2N8J9gRg5MTTWrSN0mFaBKfnk7sQUy1QGpEh
         +rQbtrbmtGk+N181EGCQ85bPMK9bEtStNGH53jE87mJAYsZT1+XyuXNqp8Lh0erlNntB
         yCbcAfbInFj5oTvTukVAemoOme9J4LDpsGARhH6wmlKglRwtZSyaGMN+fs3vaSvrCrRB
         CyWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513216; x=1798118016;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XkgbFZSKeEYDO/fdcZBwaI/VG1H9ZUUSldO70t4NPy8=;
        b=szmvcnMM3pP6mCMJrKucidZ4OF9YMbEmWTERbhUWdM162cWpLgVjtZWqAna3pVOAUV
         vf5yaGjaS2WzVfsbEbywf8pPai5oAmLkvDl/66FTMAclkAE0N0rvkqFuBo6X5NS3li82
         rufJLtoyEIE4eLjsxr/3Kf9SjgruU6jVSSFlQl+KxtfMcTKOGj05llYGNJrgB9ghNrgY
         kc+UjeYpJ+W4Kz5ZIP7t4FWXFweoD4CG18EjdQfXW2kbyO1fBCk2XVoOvp0I7ptsBGa/
         ky7Rn775SnFSvzBAqkE7KD3idkXE1ggRWxK1OGcLSPfy4qCSik9G695dwPrKAQodpS3D
         12Ng==
X-Gm-Message-State: AB4q+uFvyf+1ceRKC3BI732PSww8VsK1ndB+YvpZzX5FLkuXWzGE1aHn
	kmz3DZ4xwvmKfvJUZV8AiWg6+CTwqxkoOXxuduhmfUak/lgS1jK9stQq
X-Gm-Gg: AZFdTZcXQ7EP++aIVAeh8A+zNTBeq1p34FwY9aYB9iG1xxKflwktF/0VhCkxGkPdiox
	vCQmywCigejygHiGea9NmBOv6V7GmK/oCknNf16P426z4Rhd6CkltG20JOGCqy9+ZVmJwu+CO5K
	i42lUOvArUyvTT9A9h4A56uuXEbveqla94jueXIFS2kDOq6vdvbWf2eeNecqKIk4YVIeP3rDUnT
	vCPxaJWo4OErWnDSR3sl+7XqwobDLyQ7pj6VM8z0onkNlAvSS0wVkIUGQ+rZFcMFJJLo5u9s4Eu
	/ASIZoz+ZG7iwZfJsPIF3aQMK+xMKT3oE1v1SJs1mJgb4yc5LOS/LYvZEtGSRusoRMCGpuN4dnw
	iSlXZZ7u0GlBmNDEOKLDaJ0VlsJzAht1KsTH/oHzApYw4PN7yEiK98uXpatgQRkypFdC5c/9g0C
	A3RiGrKBUsRjoRuRcaVHytEAZALG2CcKG8nNUkrjEfrYaSTHboRQN2pRDnp8H2U6zR/VJ6A3vRO
	oQG5tRMAdTz9MY+oB11TKSlm1zkbK9fO49hpAhqxn66sNYMo2gxLbI81+sdBEowsaO7qgHQ+6gL
	f46x2jffTvICIUI2Rup8bbgFPmpZKBtDW+EWmvY=
X-Received: by 2002:a05:690c:e185:20b0:8b0:89ea:6aca with SMTP id 00721157ae682-8b7d88cf723mr4487637b3.6.1797513212930;
        Thu, 17 Dec 2026 05:13:32 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482d70sm38372817b3.36.2026.12.17.05.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:13:32 -0800 (PST)
Date: Thu, 17 Dec 2026 07:13:30 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <20261217131330.xmvgbfnxvqvr5h46@illithid>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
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
	protocol="application/pgp-signature"; boundary="qqcxdq6mott6qiqz"
Content-Disposition: inline
In-Reply-To: <20261217131117.buhyq5b6xm5nbdxx@illithid>


--qqcxdq6mott6qiqz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
MIME-Version: 1.0

Drop prefixed hyphenation control escape sequences from man page cross
references; the `MR` macro ensures that man page names are not
automatically hyphenated.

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


--qqcxdq6mott6qiqz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsj3/oACgkQ0Z6cfXEm
bc4EZxAAgrZOwqN239YNmDJ8f2sPmB8mj7XmlbD7yw/LkzSzt5vaco9R8hZ/rVM6
v6/N0Dn+C/LjoFZCQXSB8ojIgklA/9FOuevudfLGMhnFjt09Nsfs/ECpHOK1Nt9P
v2p3PQNQ9NAmSn5y87BJdKxYZzNBbFs2oGA94vxI5QYfz99nwMN2OK0KXwfGp/rB
aWS8gVzJxFtdDsdTTSmESrnlYImR/A7CB7uM8P9KjqNOgHngW1miBmWnMErLh0dN
dY5jAzgL+FwlBoyx+empmJYM/kuFZD8b1hZ486bEA8bCQi+qrH9tB5kEVf/6WnEc
5scp+hrM88sTmT5VdnJ9uCYBQx/5RxK1Xni3+epluBmvxHfjOuhqui9l4oxMchvC
LDXyjw0AQ1Wg+1HWKp3Tw3RxPRqQipmrQJEoykK8fJDtys5bgj2nfQKtAXxwqfeJ
A4X6DaA/1nEP0xuyKoKlueCGPSaQWGRnQ12LhUlraWQtH6Gspfgdz2CqzLTSFSkO
tsc+zvzQ11uzS6Ypi7ZoHJKe4wTJatVO/7poXIkIe6G/Wb5DmxYmaJjOOyI65807
dUVDfigLlgQItQq/J2sVS3gT4CvIDNJ8OLL2431yH6NowzDWxPShDdZw6dlT0OBj
wQVagqhz4MIQ2dsIseef/6sxPIev0DaGGn7bhCUD6UvUqeX5BCU=
=9bJJ
-----END PGP SIGNATURE-----

--qqcxdq6mott6qiqz--
