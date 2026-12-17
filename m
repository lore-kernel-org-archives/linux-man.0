Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522868;
	b=KuNs/2L0bXwNrZRdJVZXAC5lFBdE3GV11bCRpdBgOad+Px5H1Mw9Ae/K8qM1YJNW0AUI
	 FLm8UTvVeNJCmNhyBna8Dx9qFoMFo+VBHmidOrUT5e2tGVcbU4Cx6yFTRN5g09FWWUJs5
	 AvcqT5dSMumEnlpHChIKx2NW883e+0xfvziJqFByqVQfXegYot7McNTIHTgEE/46zApLd
	 OVHSmIOl/bOQGVqd85/EyrqiKAEGKyvq5nSEjM/QyW0XsNR/JlpQRLP2+qFeBoYbO6rUI
	 ooDS48PyWvDyfFHMckfcbDM1EtLaVoMhJ/9TnqXqsg7MAVs5ElP+zPbVWYx73IbhKkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=/v2veFPH0cSsteDtxwaCNhi8tUFMOt7U9NjS5oDtStI=;
	b=ltU7jCGd9qCHQgSU1CoxKJBNuM8zuXYMwsNlzHbU85Xg8vHjmCL3oEsHF1VTp/IiaBZn
	 J9CGCuay+h4ZeVxgtPkLGaVbGt4ClFT39jzFWYVHsH8F7mjpeQ1+QNOZDZphBJMlfOlN3
	 63En7JUKgdBvDcKUKl6wVbh4ayZo25dx7YmXNxTmyvdcCDdO7GM33czT0AzlrzDSeQUJP
	 14SWv2qsWWg+hqq22J05OxDxE6lbDl/xmelsPb1q9q1cuA3P9oJT+j6SsikUtEaSR4HRx
	 yqrWBrT2vzYusPB7oR73rkAss/CgnMsqhC7Ui2Z63RXS4c5218cfVfIWBSOhHabjbnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsD9lvw4;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D65606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 15:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsD9lvw4
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680c3a138dcso477879d50.3
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 07:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522866; x=1798127666; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/v2veFPH0cSsteDtxwaCNhi8tUFMOt7U9NjS5oDtStI=;
        b=BsD9lvw4oUNCE6SY8LkNAVvGFrFMzU1dU5AZ7wfAvMty6IdwMeLln0V988dEsvuXnd
         8b0hmaSVLWUlJMVK1fIq3FtPjxOIwoj0JFA4zxxlJhyeRDgmDr0z4muu/BrO5B8/iYdw
         56j9wOy2kZcaw32tN+B2binD/yT+xFUu93gIC4vwmvoKYqVgP3N2zOUGtgiX2N1vxspN
         ZIQMy+XK5i0qmV7MUlSfKrcbxInhaaww1PP/aWG7iIXkMAe5cZzhR3yBuBcfoq18JLwT
         jLc8J4BVIgZJzEiNP1bH8+A1Lwkbl5mRVBWnMv23O6rGBojXiW/Kw7Y6nFYG1qzP/EnW
         ibEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522866; x=1798127666;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/v2veFPH0cSsteDtxwaCNhi8tUFMOt7U9NjS5oDtStI=;
        b=2NtvaOBW45QAQUwQgd7zsppZ+wsAYjNRvMuo2LJobBsDZBIF6CXWPUwIQTpnG8H7ld
         +u+qa1jt7yItZMsY5xibA5thumrDeHohPfUyAx3buszkeU6Vi9VMiOZV/ugrb7oURPoc
         beJZPCfBFETaU9wYOUeEgOSr0Lmadw6s8WJuTzBZBSOYvA2DCQJwDYoA8CWZWW348hG8
         tZOZQGA07nXVAgbiXDn/kKkPfVl8EXn58Kwf+8STuzNTEH86ZaLeGb/bMGFPekd2bns1
         5WzKx8iqfIrTXfKzFAzsmLotsWxmpLy3zPZPEEPBBMcA6yZSL/+lb9F1wqGA4S8f1Ji2
         +XDg==
X-Gm-Message-State: AB4q+uEhZx1CxuiDU6fQ5w0COTOjL45VXdEUA2Aro5vvnhyLve0etbej
	v1sQQdIZaRV433oJKHtlCnRIj7DNvxqNZeVwA86HUFV6346FnvbvmKzQBUBxFg==
X-Gm-Gg: AZFdTZfgC0tvSpF+NssrjQp37EWIt6lCPxuSZyRVGn9CL3sm2ucX47sWKng8Xatcet7
	RpAKy+PlBGdCUPnJZT3UGy38MuEo+QSEywVlsI+fY6pypoVFIg7LJd6LI8hDPDoLMgdzVvAlJtK
	ed4zxZGvnxwZUFPnC2BHzgBZmjpwAiuy9hYthzQ9RiEA6Dwj8vmx/neVj1Z0ZB7roE6do7nAObE
	K+35y+KEoU1+IUf3lE9bw78z+xP02XcBrdNXzxTivkIjbg9Nj3MgWV9pEegopZ+ebjJ3X57Iyx/
	xC9bSHHbfRC/fDWK4BMdlioyGDnMENLCRmFsoFLVUT+/O5vlwAe3KY1FikpjnT0CH69lMpsnymJ
	fe2Pr+JvlH6jhHpqeP0huJSDeWwek7Fmw1sRjkvMv92ahu60UFHjKD1Ul9exTpxlFbf6X+ca8M+
	hXEKCH/kUdowGmge71k/KU9wAzkoUqToNVaG3fK3G1eZ2+dzsbr/RMHfAqA5nI0pvPxY1OFDrx/
	+ICa2dxYT7FCp2LVhCRP96P46m87xVyAbBO6aJ3GzrxPt5kbS9qyQ98RQBM62R6Vimx7sQLkDCV
	lOrTYKu7qHJQVzjjBTEuTU4i3inyX+11mXWGUg6dSTGm/k71tKAVIncfJC7b
X-Received: by 2002:a05:690e:4089:b0:67e:64ae:90be with SMTP id 956f58d0204a3-680bd4b0d96mr969755d50.66.1797522866559;
        Thu, 17 Dec 2026 07:54:26 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6809525f55asm3307049d50.2.2026.12.17.07.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:54:25 -0800 (PST)
Date: Thu, 17 Dec 2026 09:54:24 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: [PATCH v2 0/2] Prepare for migration to MR macro
Message-ID: <20261217155424.7hsjdkc54xjd6rg2@illithid>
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
	protocol="application/pgp-signature"; boundary="vkvj3k6xpxopd2v4"
Content-Disposition: inline


--vkvj3k6xpxopd2v4
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: [PATCH v2 0/2] Prepare for migration to MR macro
MIME-Version: 1.0

Drop prefixed hyphenation control escape sequences from man page cross
references; the `MR` macro ensures that man page names are not
automatically hyphenated.

This change temporarily exposes the man page names to automatic
hyphenation.

Normalize whitespace between `BR` macro arguments.

This fixes several instances of incorrect boldfacing of the man section
(or "chapter", contrast the within-page sectioning of the `SH` macro).

In madvise(2), this change temporarily wrongly sets in boldface the
period after the man page cross references to memfd_secret(2).
Migration to `MR` fixes this.

Changes in v2:

* Explain, in commit logs, temporary minor formatting regressions.  The
  migration itself will resolve these.

$ git shortlog origin..HEAD
G. Branden Robinson (2):
      man/*: Prepare for migration to MR macro (1/2)
      man/*: Prepare for migration to MR macro (2/2)

$ COLUMNS=72 git diff --stat origin
 man/man1/git-bisect-rebase.1         | 12 ++++++------
 man/man2/madvise.2                   |  6 +++---
 man/man2/memfd_create.2              |  2 +-
 man/man2/syscalls.2                  |  4 ++--
 man/man2const/FS_IOC_SETFLAGS.2const |  2 +-
 man/man3/pthread_setcancelstate.3    |  2 +-
 man/man3/sigpause.3                  |  2 +-
 man/man3/static_assert.3             |  4 ++--
 man/man3head/printf.h.3head          |  8 ++++----
 man/man5/ld.so.conf.5                |  2 +-
 man/man5/tunables.conf.5             |  4 ++--
 11 files changed, 24 insertions(+), 24 deletions(-)

--vkvj3k6xpxopd2v4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmskBagACgkQ0Z6cfXEm
bc5z9g/9GEfNU9xixRsYwWV9M48oPMdnU8cu04t7lQVw3rVcPnd8AKPeqMZ0FIYL
4uZFnzH5bNJTjN4NX0Asj1Clclmp4P5aswpgVQ6cIw2xlr0BTdUeVNvOFuYoelm3
xrQKlStqomKS+9Tkcz/7a3+Sy8xx7itScXbwsrjwrENp7nlqVgf9Yejg+05+A4MG
lcNSognFDNU+4VF/WOHfD365qahj0KkZlDAE45b1yLdxC0/UvwXxRX3zQMRxHAEE
LU4jNfrJGtlIegMX8/m1V7SJyHq5tNjL0b972VzaiRYpWzNiPdI9qEI7tZwDgQYy
BP2kgg/uUgzEx4LWnwvQ1V/T0eVgrN/NZ+YyFXGmbEhYaSdOEXVXZHcRtcfiaYN4
ph83M0cYDhTlXC5t7nEJL+3JayNLKEaQ0fevFSval4B6df8ri0NKBFqQzCulmcSD
z++uSZ1pJQrIh5/cXZQeu0MzNFKvshaYHAa2Ylsi1QvPHDbVVLniNgO0pkAwune2
7lkxboIHndnCt/+J12K+Wczx4ykPsqQJRCb/xv2TLSQvDIgOtlT/8iBr2yFO3ywh
CkG7rj12t1S+S8MLYutvbU0qnovYDlrDprBXaJT3IsfARIiRtUpuAZ/5t/Y7LZcQ
+DReorUY3E5MA+e3hgg0igtg25FSC96vDUCD9Qj2ENdf44gnUak=
=3Gmh
-----END PGP SIGNATURE-----

--vkvj3k6xpxopd2v4--
