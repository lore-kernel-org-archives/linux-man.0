Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513081;
	b=Mk3WPuoXGj+DbVRPOYpAECP82tKCijCocO2X96bad0prIUdoHlSeu1bM3P0DcicT0rTl
	 f5bvJsx1IcwchHeWUicqXyCE1cT22/Gw5idZ7VgK9qhPAJrWKfB5Pbe49JkL6TqTIjMIr
	 ImxAGNrgJrslB3P9rj6HzwvAUuQD0N4oAb077LTz55zdBaSZDwlJN5eQrdeoD90dcxV8P
	 +0wDrqD282Q2PthFN+w8Cp7xibrIg7ysv8AvevgtUUBq1cD2/yfku+jRLvBfNm8K8J+Zx
	 nF3HY0dHtoGjMcTarAMAa6i+BdbagyvT+lVYmOHLMgsv0jV8CYZyAT9ZGxy8uoy4U7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Mm3vZ1JxszbKmib4r4oCAcggIWTZD48iMg1d70ACvNg=;
	b=wxyhtQ6wN3PpuRSdy7U97Aha7gBJYwe73w1N00JF3QipWWR96UZd2r6UUgqduq/uvIaX
	 YkMtlV0RIBzCHFz2HaMDybOCpeqadmmzS+b18apvHkGrKby2BAHmQXm29aKZ3GBSWeJs4
	 yJ371oZRumzG5lQv7JoYY8i+i9wnPBbsC8IgIMWMpHonScBhzy3X8eWYwFT9mn4r3AstM
	 aIEtUtc3nFbTwZVMCa/E2SKnm5lRoiITpCQUziR3dvDMtP+EFGiQqZTrvFJ8R7cy7JiV6
	 C0e4u13bRw3Yroop7kfH5l11Sgq26q8QI5b2EFwYT1e0RLmnQdPskRWCFe8J0USDdVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap6vDJ4c;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16218606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 13:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16218606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap6vDJ4c
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b335eeb340so6407707b3.0
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 05:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513080; x=1798117880; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:to
         :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mm3vZ1JxszbKmib4r4oCAcggIWTZD48iMg1d70ACvNg=;
        b=ap6vDJ4ciWJS7EyV+W4vd/2Z1dqesbSQjqwCq+TB3QbOOz4BxkRgTg3OhREisEmAov
         I1qI8GvCfJ3J+DN1+lE/vzRdfdKO2BZvJg+XtPukhOJYsdaTY5Y78SxBc6kUCC2LXSrs
         L6reCjiCrYvu8CHaVWVWSzKDpyk6/tciqZ0xdY6EDyOsBEz4Z2wVOcsu0Up79igv2anX
         Da/8GKyjdFKeJWFVwK66QzY8VbuJMbRnBaMDLEEesz+dnfwdTieg8VYfmybHuJrf5qOD
         ElJtavh5Pv4pCjI+B2LWmKY5Fck6f42w/jt5JT+GlmAl/WUk7arZVPp5KjZblhrd8MsD
         ltKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513080; x=1798117880;
        h=content-disposition:content-type:mime-version:message-id:subject:to
         :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mm3vZ1JxszbKmib4r4oCAcggIWTZD48iMg1d70ACvNg=;
        b=aX4zQHgFpX15ZQLU2g+dj2kHXBoSvW5Rgjy9t8V0xjWcoqWln3nVJr+aZinQBu+Tfb
         VwSMiFry36SOinPUSo/dhMQHUexvNFemMgEbYqWHeogEORkAMD35A5LICt4qzVDazn6o
         qMilM8w5jwkJ61WEp5R5FTbXoQkgt2MMNhEbOI7i1hNSRnJNxBzs9F96FGVmFY9HufHD
         1DHBZyIrg8NlJoUUEUtN7+hjW+YbIWtp5pvh+aGy+g9RMk4MHc4z5q7tD17D5Uhj5aU2
         L+jHyMwSzbIgPU/wEtMoN/tNFnr22UrVVXkSl9O3q5OwVqBqAorGWMzKEZoDENPBD12f
         uh2A==
X-Gm-Message-State: AB4q+uEwxBShQfZx62mJ8cWyAMCztYX3V+v+INj66tUOKK0XHs8ki3JT
	HwP68VhHPGmV+Ed2GR3+2QAiFqPQGhUsgNttb4ZJjTPykuqJYxYJ7GGJU7XSyw==
X-Gm-Gg: AZFdTZcXfkbxBI66C666g6w3cTDdV95r3+uWW0EaG+pDXXXCE6aHsoKKcxX4pct17qv
	qw3t1HYzVQnlLX4DZiygXbFuqh5dwpCsqlmP7SnpJMm8hPkrhDvBos76oTYy8rcuaI90ZFJe84L
	c9JcNdVTHg6xDMRsFPzYsJCwdSQXZa4xqestvANC8cAK7kUJiheJ8QY5u7igDEmwDPww2OnqpKG
	OS83fcIBxkqXy5A6TTIL8yNNIRuz+BIzUC8J64p/zsJqSEKA673m9l2ngZHaQWJJNuMVifwKpgv
	2/QbR0yaNxw71TuqrWjdc+Oq9lIxNsffIp/ATwzQvJcVg7Ozz3X6YMieQaGWvBGWYzdBnoqyZuS
	UwCcEFDwOg4zhygGqDlXfgsOnh1Ez+heewgl2XedlM6Oe1teQ+X8uP2HWF5O8VF2s+tC7iKzHnz
	gpXUkONngbDjuOH02S6sWh+Wsl48ZdRQwnecWjx6LMn/lrbuT7MAPrEazvUpa1LpqRZCG0dYEBm
	PicPaOcXebXdfainBWzZhl6oEdiRG8nc7hY2LxzkKOZgVTcgnSlkTyhzeU6Ei9s4ze77hiXpzaR
	Rub31VXp2jN4s4LmhrQRkeXg8ARluv/OoNrMuws=
X-Received: by 2002:a05:690c:e298:20b0:8b7:dfc8:d2f7 with SMTP id 00721157ae682-8b7dfc8d76bmr3249067b3.81.1797513079947;
        Thu, 17 Dec 2026 05:11:19 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm38387857b3.9.2026.12.17.05.11.18
        for <linux-man@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:11:19 -0800 (PST)
Date: Thu, 17 Dec 2026 07:11:17 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: linux-man@vger.kernel.org
Subject: [PATCH 0/2] Prepare for migration to MR macro
Message-ID: <20261217131117.buhyq5b6xm5nbdxx@illithid>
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
	protocol="application/pgp-signature"; boundary="s7qrfxn6kwp5nvz3"
Content-Disposition: inline


--s7qrfxn6kwp5nvz3
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: [PATCH 0/2] Prepare for migration to MR macro
MIME-Version: 1.0

Drop prefixed hyphenation control escape sequences from man page cross
references; the `MR` macro ensures that man page names are not
automatically hyphenated.

Normalize whitespace between `BR` macro arguments.

This fixes several instances of incorrect boldfacing of the man section
(or "chapter"; contrast the within-page sectioning of the `SH` macro).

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

Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>

--s7qrfxn6kwp5nvz3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsj320ACgkQ0Z6cfXEm
bc7+bQ/8CQfdq9Pajs8mhcSD9nPKyDdCGQE6rs+MKzawbkWu/3ZrJbRju5wrR5uq
oLPj6dWm8No6OzcLHFrbuVpwt0vBt29vMCOP/A+rSzXhgCaObWjfsX+4Za/1xhti
fSzdzD7+254Vru76lA9Z5MnYyXGkO2xzi4B2tNlUwN2WTDdzwn1cOY7M594OpvDl
koaIqIo6EGSb5VSMFKs9Bhf3lPnZjtYr/ZGiskphvlhn5Qxk405kOOgLJxpPhMoy
4ky85QM8Hy9tFck6xL+S8t5zfuezv46B0WYr1ND82BVutU3/YvOQ14oCHLrYt3oL
JTDNTAW233j+bAZ4Bodxlxk9y0sdS8a+BhKE8YNQd8nSmFQpO9TkRBWtUWV0Qz/B
a591tJ89+QserEwMybVR/g4MT67FwyTIGzfjEYQgjlKUknW12luw685ipHhVry5k
NbRsx6W5DCM3RC27UEQnWpHBcVvUGCw4Q5WGNOurc2Syxn+n55+fDDpjJCAFwxXb
OL4Oy5yMQy4HXo1BRI9eOfrOuWXFG4BAFh1297CW/huQYyonDul8+YIdrfmvDSFI
S3Vx2hWgQZcTyUPub71VWinoFZRTfxzWENzHnfkpBEyfmPK9y25oBfWm7ew7kihR
psa4iMZciKJX30ZuV0VA5OvzhUB9luYtBXdah9VPasxguIS9sE4=
=Wn3I
-----END PGP SIGNATURE-----

--s7qrfxn6kwp5nvz3--
