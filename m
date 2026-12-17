Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516904;
	b=34x4scH7tipmsvyhHhUDk10ztyE20IG9aon+TVXT05oPMYPNtIA+iXeLoJKXn2wuBBzI
	 qD6y3ZxgF/WwkjZk+RZ31hIvd870dbgVeQRSJrxhL0Sjy4ywMEvppdMCQlRTtZg1tpmy5
	 xXm6koduaGAVcRTWPDgU8zsRfp/w2qaejMG4FuC8eD00kYB2wHO8ZzaQKFTAT03pZ067o
	 hyI5SuhIKByT5qo21ZWedZBUqHFBxgByQPkEvx2WWXk0j4WnJOOrcqv7QBTHhou7Y3oQY
	 TRfQ0IsBHG9AS7r0tNIm56wJ1WJaZDs6Med0QkZcvhXBmNJ1PTjA0/RPeAxiiEOmP8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HIHFHcJ7lwSjyg/GBLlMWL+pFpMRZUiIhZ2asPjpRkI=;
	b=Sqnej4a3FpVtHxIQfvblIOHLLiHimWkUOnzV7ytmwSfb9GnEM09OU10KVuhtJBKkeErn
	 cuwg7snLyMcPlVRTUNz/kaYZJ0V1MBHHdB6X4Aq7WGH9qLBN/FfSdi1BafJxBSDKIO8jT
	 w7lPnA+1VlR94EvuiBEo7aYO4fOb0ScIDwSLW+o74xa1u97HfWHTRCFw4c5XaT2ZQOavr
	 nHv+18Y2cBVaFkrQLlDg3NunMUc5eZ4duHfj84FpJFFazCixo0Dk2he+QKuUyd6SHV3hQ
	 c7nW3lnc15QSZgnOkWuZcGy3bw2A/IFfmP0rzuEbBWAQoe0IsWdAYJjL1BxnoYaJNuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d3Gr/4TZ";
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AA8606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 14:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3Gr/4TZ
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b503e2a87bso7867307b3.3
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 06:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516903; x=1798121703; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HIHFHcJ7lwSjyg/GBLlMWL+pFpMRZUiIhZ2asPjpRkI=;
        b=d3Gr/4TZbFfkrOSN2UbnVEqHT23PbraE5emIX/VyGFM58XBn9TDS4IvtTnNLhwqsnK
         384ZAAwb7u0i1cEsdmaTtXiVvon4/kj/m3jti4K1lJeg7c+wYlyu5yjLNoIPIn36b+4p
         h7We6npKcSO3UU+gRuCWF1pbLvSIUvomQ/9u8Px27fG6tM5Qrb7zOlqLIlS66YXqoo4p
         veC5sYuKhi0n+ij8eznPsBeEbLWuwFZE9v8O639JR8tTmg3XfXaJHB+H3FFol/YtlW/i
         7MfrdSbpZDQID49voso0Jj61mHzMHZdbVYnqj2+S3zkrYdsyZhGCISoBkZ8hpKzLN6P6
         9LTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516903; x=1798121703;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HIHFHcJ7lwSjyg/GBLlMWL+pFpMRZUiIhZ2asPjpRkI=;
        b=TjBXUA7tQ59gw3q6Mu2E/UupC5DYF0DYEZKGSB0al7dqZk17yX75+ADmfTkAuM9xH2
         HrdH8UlnMx5j1F9YdkuNx+ZzWaaap0YY5qI3lxBvqQjEjIAThqFTEiYbeXgpmyOiR/29
         uDqms1TiP+Zjo+ni/fJp/NQSIkn6JGGdzGuXV3RKBdwYfk9yMTedq0v0oNAlc8FX3m9r
         Ev8teaJ2p5ihhOaz05gkRIyn7i26OemOrCZpQkJ/Iz+tB6Q1nL8J3YMmcqePTdWu4x8Z
         R4chUN4qeWiuFCSskJF5SdAiOFSqS3ZdnjohDtCmgYzas27sN/Q2TQyfBAWkxr856SVS
         vG8A==
X-Gm-Message-State: AB4q+uHGykilwSxgifeRSe5JfOXIoC8/osb7X4Jsj8U3kYoX70ZxDEqK
	BCrv6+jKzallH8fopsFqnBqdkP2d6dFfGwHSi4qSF8LWWWxkdXl+NPMidXqPqw==
X-Gm-Gg: AZFdTZcRBaAGYrjD7SWaZqxAPWNPYjcndqrReirOQIAWtNsQ9YVcWK0rk/jr54xWX5F
	gwZMzNtcjNYfLnZq0s4oR/pht3LUmeIwCZHYVQ0jOJSOj6VKz2ijy6Ldr5Wq9KMOhqmf/pr2rGU
	pWDx83FyuOdbukrj0tFGpL0ooFoFK8VWMNe1SUXGAACDR0pKCX0pvsaqJorrIWeQUVFxQWSaXWl
	mfl/Y3bSGBPWHBaxWgDlByeGSsL+QrN1FFWbwEuTKaiCa+ZOyaNwg+c1rv+nuKYKg8G5S1UEQtX
	F7IFEh6q2YvwtzjfzdlQHyEJeB9jD29TFa4kVC1z2kG9SbdLMFy0HtBnqRsT4IrQfFLxTmbUGOY
	2zqCTXOxfAmsg7nzQ2j46ufcb97O0dUuDCRFsAXUTBYHhZrjHdHR95rQbwxfQzsG6URiASArrLb
	0zgNnp83bbq26iOC/vEkxXgsAWaDUnRiuMAKEIidtoREj+QteDS4wz6rRgTyesr3M02PbT2qMkR
	Crndadxj7M4fT11hrVDJQCfN2iZygLNq0PaWkm9wQjW9Ds8egD6bKJveVtvgDMkbdj2o6r45f0t
	kPTcUIo+sCpvErF6+gqr0u5kenwazCzHuEugfgw=
X-Received: by 2002:a05:690c:60c1:b0:8b3:5d3:4f17 with SMTP id 00721157ae682-8b7d88ccb1bmr7623537b3.2.1797516902617;
        Thu, 17 Dec 2026 06:15:02 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8431065sm38775887b3.8.2026.12.17.06.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:15:01 -0800 (PST)
Date: Thu, 17 Dec 2026 08:15:00 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <20261217141500.dtrvfoxzfrfxrmh7@illithid>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131330.xmvgbfnxvqvr5h46@illithid>
 <ayPmMBWJ3oxe_iub@devuan>
 <20261217140148.6fzljhcww22e2b55@illithid>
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
	protocol="application/pgp-signature"; boundary="o4dwtnzhnb5b5zf5"
Content-Disposition: inline
In-Reply-To: <20261217140148.6fzljhcww22e2b55@illithid>


--o4dwtnzhnb5b5zf5
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
MIME-Version: 1.0

[self-follow-up; I was wrong]

At 2026-12-17T08:01:50-0600, G. Branden Robinson wrote:
> At 2026-12-17T14:41:35+0100, Alejandro Colomar wrote:
> > > Date: 2026-12-17 07:13:30-0600
> > > From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
> > >
> > > Drop prefixed hyphenation control escape sequences from man page
> > > cross references; the `MR` macro ensures that man page names are not
> > > automatically hyphenated.
> > >=20
> > > Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>
> >=20
> > How about removing the \% after the migration to MR?  Or does MR not
> > work well if \% is used?  Doing it afterwards would make sure that the
> > pages read well at any point in history.
>=20
> According to the test I just ran, deferring `\%` removal causes no
> rendering breakage at any stage in the 6-step series of sed(1) migration
> scripts, so I reckon that's okay.

Nope.  I'm wrong.  There was no regression but also no migration; the
ones changed by this 1/2 patch remained unmigrated.  That's why there
was no rendering difference.

I can resubmit, noting that this set of man page (cross) references
will become susceptible to automatic hyphenation.  But when they migrate
to `MR`, they'll become protected again.

$ grep '^-\.BR' drop-hyphenation-escapes.diff
-.BR \%git\-bisect\-rebase (1)
-.BR \%git\-bisect (1)
-.BR \%git\-rebase (1)
-.BR \%git-rebase (1).
-.BR \%git\-bisect (1).
-.BR \%git\-rebase (1).
-.BR \%sched_getaffinity (2)
-.BR \%sched_setaffinity (2)
-.BR \%pthread_cancel (3).
-.BR \%sigsuspend (2)
-.BR \%assert (3),
-.BR \%_Static_assert (),
-.BR \%register_printf_function (3)
-.BR \%register_printf_specifier (),
-.BR \%register_printf_specifier ()
-.BR \%register_printf_function (3).
-.BR \%ldconfig (8)
-.BR \%ldconfig (8)
-.BR \%glob (7)

Would that be okay?

Regards,
Branden

--o4dwtnzhnb5b5zf5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsj7l0ACgkQ0Z6cfXEm
bc6iRRAAp7f5M/BtRYeTx/lFBmBfHUIvuyX+p78Zfk9jlmeBbBAo622tnFf1LcWv
BUsvEBYr66wa/LGrNTTYMH3uH7N1zcL8GCESj/4jcaKI1yUelIXR5w6JOZPBoupb
mAGSb9pvDdeoy+U1RyvU7N58hbXz0NS+FdEnGK4+GZ84s8LHvH2bxydrzoWUPHRM
hBQkiCSrLnHgiob46kvt0w7ujyO8RAS/dNzeiG2yOcdueD1NUMQ5qFZfWzOeceUa
X5PVnVmkPK7VKg+q699hGGLvlePOcHym+W3+BkZy99yKG4op1TsA1awyIcoi/j/M
oImcnRqp6I3tYZtQ17naLOdUMBtECW2c47zrcnYbDAM/7cwOvsTK/5sFupxBaDoE
VC8yb4dVGLZP+mqGjumKb2pg8GeRQ6yO6cdCfVskymrsUr7mcD1vxyW1G0mfSugs
kgOYTnvac8gcJRlROULWw2joF02M9OIkC7hEafCkqPpDOHRN5mMI+jhO/mXfRLsl
Gj6UifJ9HhuWymVjBFw0gfbEVFj7cPwO3M0v23JE6X246Y+hNOvX0HUcjb1Nl+fk
IliAmeaEErcwLfuraTrpr6vuqX7vf1E9CSkY41L2U24Ibj7itLJ8ILyR7RBsauzI
4xI4/vlco/3x37QGljHMjkSiiYcRLxgO+h6NqpzZ4Fim0TNJLL8=
=ukTW
-----END PGP SIGNATURE-----

--o4dwtnzhnb5b5zf5--
