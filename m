Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513198;
	b=bxrTO08YV6iJOo4QKj6rzDc4tHVcbM3WTULSbnPzXLz2tSDYQKQeAyay0/0sP+SlpdPu
	 EZa73iItcKv7MJuVC/JJLr2XGG4yZM8vEefdyslsxFTnC2S0xSszi9ictXyB8q0SzIVLl
	 w1d8qyDYnvzwyxWPWlQjgaQDfAqzmylTFdysCZnXUliDoU1i8NO6V3ONikEtLdg6Eh/1s
	 vGwOm1Y13zLBSrjPCXSK3vz/ZJu1RwBMmlTWa4AsxpltiSnL7AXcFkwnwjZKFTAucvt/w
	 BHh0drE1+5+nYPBRAueIl5DJBXzasK09EmzjQkHC6On4OwiCuG4Kfl7uRUQV9RMGq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rcJ/fWr3gepR0Kd7AqxyYmdwDSmxXGZE+XtKMJCdnf0=;
	b=v4LYs8OAb9ZV/SkHkkPc+un8UTgUSXwgKd8EbxCtGaDpyKOxdjSvJ4FcbOrT5JR8VbtD
	 XKUYHUHZxNag0JnxRqyvieCZk81pJg603l+SZhX21/0GIeVxTsR63Ib4yxQLscotaBCze
	 ajcEp14dYWneDVWOaihJVJ2Zc4TqFQALl9/ABWjhmT7THggYRGTBl4/JTKYUYFC+/dT7F
	 NPP8kfV4YxNhgoaqZfI0mgxFC5QvyxnZrrWoT6tZ4v02W+ZHnFq6K8jVPiAo7IAdkIdsD
	 AwxisbIHoDbaUqUld61BHqSqfi6mj4eINCUfitiFZ4VAUR2PcsScspmbVNkEQkJ752w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moe9WjIk;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B80606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 13:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moe9WjIk
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4d26094beso6145997b3.1
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 05:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513197; x=1798117997; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rcJ/fWr3gepR0Kd7AqxyYmdwDSmxXGZE+XtKMJCdnf0=;
        b=moe9WjIkCrl+yDAtsmAB855EmJI0qjDL6A74laMjw7UWHoWyHdBcxH8uEZX9ter9MS
         6RcE9heQXequq9gfP1F46t/4FCDTN9ZWQHi0Im9lpYhLU1XGvldrEk7JdnZZTS8HVf2U
         uBr0bEy5FZhp6Wg6YrTZlvgPbERm4EN5mjZM6nNBUkCIyU+UUGcaIiwk/UEkoPpRRRD4
         GngTVh9Thw6PRJM2RuZe9chpyqT0HB8pNAXZzC7rDeNz6oy2mft4AdauEhgfTT//T/Cm
         J0fAwDsHM3aCrnOsmyswhmAADfDsqyE1xaXfOkC4gamPiU0He/H/DZBR2DjuwiiWMqKf
         0x8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513197; x=1798117997;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rcJ/fWr3gepR0Kd7AqxyYmdwDSmxXGZE+XtKMJCdnf0=;
        b=yw2WMbfIUJySWvuR2bhdTEDTSrRgNH6GpRMoxpBZXV5FMqfGpNvYnVlkTp/vBD6j8G
         Z4jLbZBMQi8TKodL2b1Cn1nusmAw5Pub2eWiM1nun0Dtmjgkgj+hpC8wrQy/n3kK+eUL
         6m/nclrCDfJ5Rd0FJvPiIp+vGSzAYNsOuwgWzzfov+iGExmdWIAebTzf3O3seE/8WZiI
         ViWVPt7EOngF8ngXB1+H+BDZ8dRfJl4lR6g0SO24bV1eaUoWfM0juAIfEWx2zm4pZv2K
         noemAjzi+liCv/LAnPOtJk9wg3Z1n7dEhnS3wonfYlTLKx6PjgfTInylgwcKDIW3Drj2
         8jow==
X-Gm-Message-State: AB4q+uGQ5aOPqNgIje1Y/HEt4UsQbT0cwjbRFahKqjPAoqpjBpn1y10m
	0FjfKi2K0XB2sE6oUZJ5fURU4gOi/4CMyeHmlgm9XSR+ns2xddA4Y/QA1PIPWQ==
X-Gm-Gg: AZFdTZcD3ilVDS88WHohmEkVQRCty520TD0FVPhzMf1bFJPXX60QcNWVSO4sbLKszdE
	mhDRyIPj6yNqhbyT1R5dbBEl4USOhOiaGj/9hgCxHr/bUTjrIc+AG0KNrv+Dx8r+f+keKORi+0Y
	WPVi404zjNCiQUAUKecExst1jsrvFPZQlNTXj33Fi9Qyy7jv80vStcP/XfgUB4sbx9VjXhjYq3X
	MVB5ztqBQHo1TjS7dJcxcxl0PeTQA6d0rkbvhgPl3K3I/P4mAcHb4TU9tVdmElwp7fAAmIRf0wn
	N85joe5le7gLsuItoRbakrncVvq+xEq3iPbLeLk3snlUnSDhHyjC6BccvXpL4GlZvpiJjy2Nohi
	yYKPiYsEPyiIFEJkGgzs1DV/SuaU6DybhnTNc/8M+KeYDWzK4OD07SFs/ydqiwwJjpYmRNfGleC
	xGHZx3i2bg7yfJRKp8M1ocwa/DuZqCwenyD874c2nxnqsJduBLg/bj0DHJoGvtWr7/GrrAdX8ga
	C/hLVkelm10bWp8kPTPWrHTWSirQR+v7zqRHFKmNh3643WgmjDkVMiYyMJsyUy86baGGuNV50qZ
	CPS5L7X08yJESSzGU60uSCPEWvHD+TxudwBKmQv/pl22+lsW5lEul++aP3pf
X-Received: by 2002:a05:690c:287:b0:8b3:8c44:26df with SMTP id 00721157ae682-8b7d89c91cemr6429937b3.34.1797513197098;
        Thu, 17 Dec 2026 05:13:17 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a844c4e1sm38592997b3.17.2026.12.17.05.13.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:13:16 -0800 (PST)
Date: Thu, 17 Dec 2026 07:13:14 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
Message-ID: <20261217131314.m3lfzysjv24utkj6@illithid>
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
	protocol="application/pgp-signature"; boundary="42fm56uo57765eyo"
Content-Disposition: inline
In-Reply-To: <20261217131117.buhyq5b6xm5nbdxx@illithid>


--42fm56uo57765eyo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
MIME-Version: 1.0

Normalize whitespace between `BR` macro arguments.

This fixes several instances of incorrect boldfacing of the man section
(or "chapter"; contrast the within-page sectioning of the `SH` macro).

Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>
---
 man/man2/madvise.2                   | 6 +++---
 man/man2/memfd_create.2              | 2 +-
 man/man2const/FS_IOC_SETFLAGS.2const | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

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
--=20
2.39.5

--42fm56uo57765eyo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsj3+oACgkQ0Z6cfXEm
bc4quBAAnarF+dH5EclrD21ew/+xKmA+aVQT1ykYTB8lpY8sR0gDU65+Ns2d0Iu5
gw/HCN8H/XrIzr+qXeNBx4MXZzxCOq8O7zOjkrcec6kMNTP/6RG9MmLJkZ3RpBq6
eWUwYCiJ5I0QcPF0XbmX9uMXWePFjv1vvlWcMsa2zU1h3PW6QiGfJ20VaeEha2rq
xJbI9cM+Grg5DS0+ZjDOS3GuvaZrvnu3hqSYPny2eySHWfFo87wSfOpV0JYdnBpl
9VLWOqUGqnqPRVMX7zH495h1hsHzXyrXkVSDdu1fWJOUYP1CPk1FIyPOxo45tIDd
dZFqZydyNLgXQJZR/Yux3jzXeo5Z+i++GN6RvCKsW8b9EmmwBP65xqd90OUP+M9y
CgqxMCQYJpYg+TE1RAKSHVUPVO33+oNL6PpS++kfjkyxDPGKCVynLtxfoNZ58UJy
UW0Wq8A1My5opqTFjGVn5PziYaidUzcT11g3Z1QpmfeQVVWlhp91/YP5D4NIKfiJ
/BubBjY5RiW6s7JCLXHDdfTT5VIR57eD7cAv6VFjMCjerDJ1/5iLMb8JauqHYvHz
oIUjzhWi6wopTBk9eVWUHgYH3Ni1hzPD9I49FdneryTbRk0SIQMug5R9S622q63n
XJ9UFwIUc4gRIRJM85uP66vsz2W0+rw0cNTGs3Iz761hYD9i4BQ=
=zL2Z
-----END PGP SIGNATURE-----

--42fm56uo57765eyo--
