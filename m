Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522914;
	b=n+z28etHE5506NaKgxHnBN7BCzTb7GRDT1AczB9VFSCXwOQrVMk9a6oq+k0Qb3m4hmJX
	 y2ODingxRcR6us4SScbu5/GacIELAmP9stHExM9aLf/Erjh4QMwGDdSuH1lohG55Uxebr
	 2G+/Yiwcr/xM3CWqWQJRgBAtAsT+mEVU/EXFZDAhnae11MGIw8+KtXqUxD9JeACe5cEyk
	 PAccjLr9alBRp7zRBGwxffIyK5Itfs1P7PfsCQHmAkBMvU11RWYkki5mc0BPKVSnw4OH+
	 W5piw4K0oZ43ffy53PqDxkgMYIRk7GkvC7tDOhmCKFi/chqvMCjgxQSn41T6Zti6j/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SOxBAzLqkm6Iv+V6nn3fXbQzJPAMFvSkY+9JrD3nm+4=;
	b=i2ldxeiJTPnZTiF6zsPZm5ZdIauqMToV+bwhzmlJHo+e/hlk+UJ6Pkn2G9QrRUGngfvU
	 L90gWXk0Al4hR461BpuSTCYICsG72b1pcoegIdfLGocs5+oAMyKHFZZ1z8icY/ZaUkbto
	 8yStBZ0AUvVn28opEOCvvWBmqWoE16nlwcFckFJqvLtu4RBdPp0PtL2Noxw5q7c/lfaRi
	 szcSIP8XooBZqRHrSxRr6j0oxWaMgLaA9REQzxOCr+p/DZIn+t/GH1l5DTL65kYiwGNuX
	 8B49M+XdHSJ+VBFvvXC1BHJXHYlSX51wcHX7rlyybrq65g3hu7qOkTc+lb4rbKlQk+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtzPe5UT;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6740B606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 15:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6740B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtzPe5UT
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d86f5328so6783697b3.0
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 07:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522913; x=1798127713; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SOxBAzLqkm6Iv+V6nn3fXbQzJPAMFvSkY+9JrD3nm+4=;
        b=jtzPe5UTxzXsNkPljlYyNdfJY0wEfyar2jDvApXeM4EnP+b/LUKcqcEIOIPL7bGYdR
         OwQULwhjiwSxTLOxs/i9sRIlJtPLUlXyhbK7eYVNKP9LEp0+yqUXCGQZ73C7yvqQRNeo
         nWkgXYw3gyj7spknMi9laKUN7+of/i8Yy8em5KPu9d8LUQTTJ+sXG3wksX7ZRQ1H8XCu
         48eiuW00TK890w/6OaHEmVFdoRM2cRwAZEJwJAfgRFKGywstQxR6ejMshZ/jWFK3TYL/
         96stWaXPo2566/sBo3OQ3+wgKYWjCIByYMtkz4TFcBt2ojrqlHqBRHA7mFodJz6h0bwn
         7ffw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522913; x=1798127713;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SOxBAzLqkm6Iv+V6nn3fXbQzJPAMFvSkY+9JrD3nm+4=;
        b=I8XFzfjCujB8srsCzNeTNsFay+wkG1aUoy1d/hLuNieS1bu+PFuUzQjBN5Q+dLsa6P
         CKDeDvgD5Hzp2c4W0Sniu5/PQnScL/nyhSLZduwOIEyPzegQ+zPa7FkB1fz0pxt/Wf1C
         a/r96SYi8aDiM0Ovq4o5fxaOal3yS47Lj0nsPltBkUZCG8hSrBgP17O12LgzWFrCnAV+
         HNwv9Ei+fhimRyRKYpBijeOHfX+MzuXYi1LWzYjhdzw0M7J88D1ks6ON3NuvJRbX1cy6
         YjjeJlgogSrv2KtvHLFqrmFfoA7kpmyRSqWQhLXIqJoc9KNGhf8cMKihoA/9CXOZ7Ix6
         /tGQ==
X-Gm-Message-State: AB4q+uGzQMwTlG12mpBbblSenczwGr7PiQkvZnu/uwLvMjLwVcruvJ8i
	pBRzSFMLIuqTjnNhgVhHhnjjy0NH+PZSDBE9rn0P5/gf9ed0ZmsV1G9WKavOkA==
X-Gm-Gg: AZFdTZe3qT1wnKJdXv5rrG7wxADKKpGOXAZae8ETWGZTw/873NAwW3BOJb9atwMcnSv
	k15BFNDB0cqbhPmeA56Rv0vcWa9nqHLvBK6fBNY2XImVq49UQwHkU3QpdvpZCQZtzHV1JEYBCXV
	ocWiL2mPjNAbEhJU99b/JMmHnFiTwEIeP3iNCfnV0NpiDcS3kfMYQxRz1D0OgZsrEnjt8kAykZj
	wpwcwX6jowMYF4ettJ9sG5dfXMcyhZBWZNCAe/pwMtDZZCzv63opITLLJiiXWVdkUZxRmu2WaM9
	9MzVu+OiOYDDvZQ3xCUOt578J43iMc33JBBL9XBTON8haFmLYtFBqLHqBqII9h+K7837DtZwYrw
	OAuixLAyYdXu8a3rPVI7GRRrfism7dsw/Y/4jSeYqumQAK7sHSfprt5vl4NO9R5pyapNBMY2GS1
	6m/tIGVBejJtYRN81Z2Z7GRivBpgEeaHFJDWfmu2LDVMUXJBP3mIUcrhms9yeYP/QcbxMcqDyUP
	fRIPOPft2mS9D7rkwkW0jNkykyvKlr76vNThz3Q6ijlxZOqPF2bsvcA64vGWaxb3vbR51iudhXX
	LAxJyOuVisatvlnzG7Amdz3gZMMoOrIkOxZZCwU=
X-Received: by 2002:a05:690c:c602:b0:8b4:d6de:975a with SMTP id 00721157ae682-8b7d89b18a2mr6552347b3.17.1797522913345;
        Thu, 17 Dec 2026 07:55:13 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8462b52sm40549207b3.25.2026.12.17.07.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:55:12 -0800 (PST)
Date: Thu, 17 Dec 2026 09:55:11 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
Message-ID: <20261217155511.ylw4c5awt7fz2qpw@illithid>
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
	protocol="application/pgp-signature"; boundary="k65raz7k6tqpnmtd"
Content-Disposition: inline
In-Reply-To: <20261217155424.7hsjdkc54xjd6rg2@illithid>


--k65raz7k6tqpnmtd
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
MIME-Version: 1.0

Normalize whitespace between `BR` macro arguments.

This fixes several instances of incorrect boldfacing of the man section
(or "chapter", contrast the within-page sectioning of the `SH` macro).

In madvise(2), this change temporarily wrongly sets in boldface the
period after the man page cross references to memfd_secret(2).
Migration to `MR` fixes this.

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

--k65raz7k6tqpnmtd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmskBd8ACgkQ0Z6cfXEm
bc4CxBAAoU8sG4171YHdSrFD9UOD+DdwF1zO64qudH7LGrhNh6FPQypHIYezZRPa
w6+TxSIjm4wuSAs/+MVX+9CsG5u2FNbWYp1M9Z77UxvnjqPAWQaohnjOTqWlkyPK
hbWuV70b78Dlu/YfbW01XDT3aMNsNhM/kqsneXzu06WRmlKT+7Grjl0A6Mlgh3UH
cPNH3wYltg85gwttnC4rvuj/UmD0GmOqxhp2ucL6nBgIeyV/BhPzgaTVn5zKWFmg
Kc/2bp5YTXetpqScYh0h0h1D63GWWE+qrz9CcD/6xrxif0K4xaXw9w/Gv11xzYOM
v14p0vYpXAtcSsn1w6BreddbsxII17a1XSTPbfE2dnkL2pL7IJiv0JD1mWBF3HhW
1QmoVYEcU9akjCoDS5vahB85ZIyzhkgBNkZISq4aU5v++GV8+kX2cEpsv44fJQXc
YAIG+gBTA1679QF5VgabIvUilbhe2a5HXRzlkHNwBCXj7hn8oqKzBf96w4UtOB3c
fpqsFqyT/LAyUqJSQcqZzOTSHmFB8esg90EibxiAgk5qH7uVHE8qrvxb69FAwz9f
oP88FNsG9/IhMBHTv9hdx3yoCLxjsYP+IHldbR/1/9A/hOPC6sthPPfZUmjKUiUc
1ahN9GHtL6HOjVNpv9pIGf/KTNpL+zcprR+k8QnXXNYxvBsOoCg=
=Dczz
-----END PGP SIGNATURE-----

--k65raz7k6tqpnmtd--
