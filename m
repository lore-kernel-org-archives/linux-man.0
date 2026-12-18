Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603580;
	b=f++ZQI6wyhcWNvE5FUJ5Rev926wBYuYDC67+YODqq3IRf4Dez8E5vcPZSlVreAASm2Ic
	 4g0Of0XXE5Ivn7wRbAINEVtHZJXpxSNXr5OT8sXeiFeKg/SAzyYIM2XeB/i71FP/Tr5Jy
	 syJhHlIAFY8vVFT1AHm2NbD/9r+/bPCHYjIz7px///l54b5EYLZH8XMDwAQjSlsubNI67
	 Sh9R/obFxt6i2iZfYc1ojHyHuDo9h09i5oBnCud+eiLVzPs3IkTitbj4RVcW5hIaC4YNe
	 8gKaO0UgsIbgWvKauzYQkt/C4iEe+LV8cgVOHrl5yRZVFGYsJ0Gi29JBqif2AMiV6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ua3Mo3XCq+vtE6FvFNqNRUNsRGw9TOVLu+F92Aol7F4=;
	b=37MlcaXr8Kk6TUwq3Zunt8+BJOrXCDIBTOc5TKhokDaOzDbxat/lRetgVffKE2qVfh5R
	 Df4WNtuQm4mYE16cQhFUQtXu0IxzYquSUP/ZCLdiA7NpTw116+cTbUMs2HIgVpAKWlbB4
	 VDInCtQYV4bJpJLwjflxqOUgx+Ua1rZyjnw3oNRn2z3md19MwpyDUgfK5wkz5/d4tvTpT
	 VM51zkQ2uCgnXOiECJQX4eXTvX9+xvlRNLcRXXxdHE5mRErDsLldLCH7MqMtZZXC740yG
	 UWD/U0xWy0J8Nr06a2mDw7Pi8eR0OgfxqzXydHm99aGMmnPfwElFAEPr4ADVPbuQKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOx3xvTi;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C34606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 14:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C34606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOx3xvTi
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-680c3a138dcso1384855d50.3
        for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 06:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603578; x=1798208378; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ua3Mo3XCq+vtE6FvFNqNRUNsRGw9TOVLu+F92Aol7F4=;
        b=XOx3xvTi9kZo5e1i+zboX1W6RzFc4RQGwLskmgIlfMib7pruMx/YwjMeurTuPWYbmV
         q7nDSnp10JexKNtbVvHoUSTf+26UPo7IUBa/WW8fXt9TfN1oQ/xJFDGDJ2lDhgGyqsJI
         089fMuDoEsAzomoW/TAvMbj5NXZTtSiW5ibtnTV8Qf9Q1O/4sBEp3bs7kgIRoxIrgLbo
         E5AlPAw+C9DH5RE61dqitF50mmw7Ep4qzmIgnkGeWfgpD4pu+FPcyo3ZdP0VnXSmrwgw
         cPoPlTqPagknh1ankdfI62BNpdSLKhWLOtc+DPqKaRQapld06Pe0YUIV9eif86hiTcVI
         FJMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603578; x=1798208378;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ua3Mo3XCq+vtE6FvFNqNRUNsRGw9TOVLu+F92Aol7F4=;
        b=q+kkT6Z0sLO4pJoSgPobPaOohhGrzJ1BZmfe411mATCtRQdQmbz8G65blR/IR8nZ4a
         t55Cx5wvCwvf/pNDqDHZJat1do0U3agN+iS0Jebkk4RlpQRCUuXW04F1N5hhmG9nIU1B
         Goj6ag3YKqMlqx4/0JoWdNwLzhPrNQvKgw86ZKo3VU5cCzYh/fpEz0OsEhEhiGaVhRv7
         thZkumYLjAECTdbdG72IJkU7cP+BvuwOJcW47n3R1LYjMlO1kb4LLTFDeBL3iu0tQm+B
         JEVB7m5iM7c6xwqlILxOSqOUNqmunXrcwLw/O1cnce/uObcNH530BSeF78mUemEGxEeL
         FcoQ==
X-Gm-Message-State: AB4q+uGqFrZ4Lh49UUwT8/eBk0sUXKDufxaOz4KIoR0nsGoY/iii5v3z
	mqN7DPtyzIk2rOQIBbiaKsUAqTw1KPc81KwCNqiCGvwxKoLpXCwHtHWzsJOFqA==
X-Gm-Gg: AZFdTZfmKMHJQ6ps/WdTMp5kHPHN7urktVAKUHxOqB+wUct6XC8pX5Afhoi2jmk2/Z3
	wbaapDBlKav2/j333B0uiniZ0RmaTWhjYj4i3XMBIJWlSov4Dnz5a4JL55T8ZY8aji1TiK5fSs5
	gi1j6Mf2DzrnXNOweWy9coinBRseNmxBvUPa3TLlgzAgG5o0Kk79ZOaprD92zKajYQsxag23LWc
	m6FDMYjAyNG79it29CRouNXzlHdZWR2Q2LmrVPPpbp+LYGpeaFhpKmaxR6dNQ0EoSIp6hRMhCaH
	kk7Ry6pIBsL8I/hzvm1A3GaREYt5+awg4P7u5gBliWVZBmOH1Afdce11GpB9OXwd3qukdDqCqOo
	D9nGdgqwjnBBJM0PgY/b28iCRnN1fP1AfPXUmkF/5Z48OkLj7Da1rndfDcmXL3qKP6Aka2VtUGf
	a1INevate/LUKDfra6L586gBBqDAQcXM3N7eTpyUp3aRjipFIwgeM9tLJHFrZ1dqYmYC8GxA9WQ
	9YJhxAOnoCx77TMWzqxripBfvBsN9uDoClDmdIFU0Jpm9OFlZh05rgqA7m9FBdSxx/NnEtX1Y0s
	oZzq4UYXBHPx2k4+Ky3whUcRZmW96DFd/SPhk2o=
X-Received: by 2002:a05:690e:14c5:b0:680:5a73:a17f with SMTP id 956f58d0204a3-680cf8887fbmr932230d50.26.1797603577975;
        Fri, 18 Dec 2026 06:19:37 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7c5bd9b1bsm34929397b3.43.2026.12.18.06.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:19:37 -0800 (PST)
Date: Fri, 18 Dec 2026 08:19:35 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: Re: "MR.sed" migration kit
Message-ID: <20261218141935.pf4dloz5a6utd5pj@illithid>
References: <20261218131443.nff3x3xsu4hjmvrq@illithid>
 <ayU0Z6EHwNgOxOq7@devuan>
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
	protocol="application/pgp-signature"; boundary="yd4gltmqjgabrvjw"
Content-Disposition: inline
In-Reply-To: <ayU0Z6EHwNgOxOq7@devuan>


--yd4gltmqjgabrvjw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: "MR.sed" migration kit
MIME-Version: 1.0

Hi Alex,

At 2026-12-18T14:33:43+0100, Alejandro Colomar wrote:
> I have some doubts about the scripts.  For example, let's look at the
> first one:
>=20
> 	#!/bin/sh
>=20
> 	# xref lacks suffix, page lacks tables
>=20
> 	render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"
> 	pages=3D$(git grep -EL '^\.(TS|so)' man/man* \
>=20
> Why include .so pages?  They should be unaffected, right?

I'm not _including_ them, but _excluding_ them (from transformation).

grep(1):
     -L, --files-without-match
            Suppress normal output; instead print the name of each input
            file from which no output would normally have been printed.

The sed scripts take measurable time to run, there are 6 of them, and so
I saw no point in repeatedly opening and reading a bunch of files that
would be handled nilpotently.

Excluding `.so` pages cuts the number of files the scripts process in
about half.

$ find man/man* -type f|wc -l
3158
$ git grep -L '^\.so' man/man* | wc -l
1567

> 	$render $pages > before.txt
> 	pre=3D$(cksum < before.txt)
> 	sed -Ei 's/^(\.\\["&] ?)?\.BR ([[:alpha:]_][[:graph:]]+) \(([[:digit:]][=
[:alnum:]]*)\)$/\1.MR \2 \3/' $pages
> 	$render $pages > after.txt
> 	post=3D$(cksum < after.txt)
>=20
> 	if [ "$pre" !=3D "$post" ]
>=20
> You could try diffman-git(1).

Being the groff maintainer, my instinct is to eat from my own bowl of
dog food...

> render=3D"nroff -d AD=3Dl -r HY=3D0 -man -P -cbou"

=2E..thus.

> $ MAN_KEEP_FORMATTING=3D. MANROFFOPT=3D'-d AD=3Dl -r HY=3D0' diffman-git;
> should do something like this, I think.
> It would simplify the scripts very much.

Not all _that_ much.  They'd then need to update the $PATH to find these
custom tools.

$ find -name 'diffman-git'
=2E/src/bin/diffman-git
$ ./src/bin/diffman-git
=2E/src/bin/diffman-git: line 86: sortman: command not found

> 	then
> 	    echo page content changed: >&2
> 	    diff -u before.txt after.txt
> 	    exit 1
> 	fi
>=20
> 	rm before.txt after.txt

Since the scripts seem to now work, here's something simpler than both.

cmp "$pre" "$post" || exit 1

> > I aimed for minimal cleverness in the scripting; the sed(1) scripts
> > that do the work are (occasionally) clever enough on their own.
> > They're simpler overall, I think, than the ones I submitted to you
> > back in 2023 or 2024 or whenever it was.  It finally occurred to me
> > that I could eliminate the use of labels and reduce the use of brace
> > enclosures by doing some matches to filter out lines not of
> > interest, branching to the end of the sed script when matching them.
> > (That's what sed's "b" command does when not given a label
> > argument.)

Correction: I ended up with labels anyway in scripts 5 and 6.  Those
were the hardest to craft.

How about I send you a revised archive with the following changes:

1.  Change go.sh to use the `cmp` method of difference detection.
2.  Change go.sh to pass an `--author` option to `git`.

Is there more that you'd like to see?

Regards,
Branden

--yd4gltmqjgabrvjw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmslQPAACgkQ0Z6cfXEm
bc4iKg//VgTnaQiVacbpanmTO9DBsw8pWCcXwmu7hDN0xJXhqsPC4LsBEJ8VAk1P
EZaJx0+7EpLP0hItn+y3XPfy0n2qe0qoxqdAo1pPAFjAauvh0fHZOBP0clyn5U3f
86n8HK0hofzl5Z5AP6qBGVzan97c/ybH6jehwMcXh6mFIBxVnqsBsAmISbExgr9b
SX59RBo81lhcWpHsjQw3tfZAap11xmugl1ymySTWU8nrlsHlywL7d1qzdVWwaWPr
O8FEc39VhfGASp0pBZsyX1lHrasdzA5Q1DLNPOROsaUt3kL5/w57gP+NLkHDxd9n
svgHFOnVgGzrSWXVXe2EQXPid0wtxPm5xaKyJ0kGJqtnHNQlmSCyrFxfF05GF6q0
+c7FplAKfTda2yVXND2E7lTsJkSJszcyywLOyW0VR9PGH0dgISuUZrHUKJkH/7M5
aIbvkZHDdya5gPNBZwuV+apnuUwDlMLRuvBmyEvlhDxQYh8O7yKboCtrfqKE2QV+
ljjH5Ec+8wA0/bGSbE2Ylk66qF59Z7HfFzxzBgIpx67DcyJDogqcAi1DY15+r2oR
8bOM5addr62XrorLW8krMymbKkCOKnKcPE400ZTmjsRvs4RgCdZS+67WfXdPbp/e
H54h9DLcM+jps4DGdGc7f6wXxqTBECa9h/o9lMxPxsCgZpSuWmg=
=va0x
-----END PGP SIGNATURE-----

--yd4gltmqjgabrvjw--
