Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811197;
	b=CvH/dC2Uunta/WHwxbczaLcmltEaCbcFLSRgbsU4alyCcCS31GJ9Q8JOfKAt+poHZY2e
	 jRLwI6NBj5M51SipYpNJSPY2xoL4wyWugIklwLqlqZrCKbgFqziPmp/VwjqVLR0b4ufh2
	 nCcA7PdEHPtm/6D3QiLaeOHGfjIkRFlcwGFwhzRJTkotbwUNxicO361lNESy58hhFPNz1
	 X6VF+z9z01yHbjtZ5hfCxO1lJwJ9GJK5LmOgSToS/B3dvVm5lcR+NZbhd68k6cWxVNJD+
	 gLQO2QK0jEyXPOeoou+U/yGA2dCm64+umISYMA4+Aaiorea5Nz5p8Gi3sVqDJcf0WCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=OTzZqOFXJufMHGdEy1oYrPBmL0m+rkeWCP9YWBZEnEA=;
	b=igS3PZfOekMCek67SUuneJVdJAfZ0P2A70Kcrah307sNn+nm3H87cJk99E94OG2Yw5dz
	 +Sqt+2kWfRr2JIV+SmCJ83EsHet19woXW+55Kccw2eMB0tFlsSnhoIZy9lf1AY6SrtP+G
	 Eca47hM7DymroKb4TxMMvp8IxTR+XrZjH3+4gzF8WPb2zxxxE85knSEpXeWFKuUPzwjAd
	 tL1iziF8sUQ1Aapgm+qGXNeO350g1+Q52u2Lh03qvybEeQi9DrIVL8GB+Uvug7qL/hKEo
	 IDkHNgPoJJ/LrY+w3kFd3ap4EMWhF7NspXgU+HzIfXvPs3FKeBLvZc7L+WcKjn28NBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V24upMot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8A9606A31A
	for <linux-man@vger.kernel.org>; Sun, 20 Dec 2026 23:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V24upMot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3EF01F000D9;
	Sun, 20 Dec 2026 23:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811196;
	bh=OTzZqOFXJufMHGdEy1oYrPBmL0m+rkeWCP9YWBZEnEA=;
	h=Date:From:To:Cc:Subject;
	b=V24upMot3cD1eippI405ZHwTGpsTacnLPo0FoWpioB1VPB49maby51CLxu2j/m6Rs
	 y70DFMhH15JjfR06DdLL/HuL+E6bNPET+f1GF5hmuZeT360eMXUMUUN6vJ+xhDi/V6
	 VMS2l6aTiBLh73dWc+QMPKU4Bwrsdhq/jsflztP5lnoNzoKod8VQrD0nFjUeKu5vkb
	 f4D6fivhlITcw+PcHcW5/hGZXFcS37tXbLlZJLFsBt0K4yb8RaLYcEdGeEwi3XUa18
	 x8kwUshLgpQnIjql1wwkf0w29X9nBxuLFmrTei3f44XgYS1AeTmj2utLpApLglsmpw
	 zGNbH+zEwQEow==
Date: Mon, 21 Dec 2026 00:59:53 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>, 
	linux-man@vger.kernel.org, Ingo Schwarze <schwarze@openbsd.org>
Cc: groff@gnu.org
Subject: [linux-man] man[23]/: SYNOPSIS: Use SY/YS
Message-ID: <ayhp_nBbdYQrUuWd@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="iw6r5hleakcpuly3"
Content-Disposition: inline


--iw6r5hleakcpuly3
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>, 
	linux-man@vger.kernel.org, Ingo Schwarze <schwarze@openbsd.org>
Cc: groff@gnu.org
Subject: [linux-man] man[23]/: SYNOPSIS: Use SY/YS
Message-ID: <ayhp_nBbdYQrUuWd@devuan>
MIME-Version: 1.0

Hi!

I've finally migrated to using SY/YS in the SYNOPSIS.  This is something
I had been working on for more than 2 years.  It will significantly
reduce the amount of manual work needed for writing nicely-formatted
function prototypes, and thus will reduce my work, and also the work
(and learning curve) of contributors.

This initial patch uses SY/YS in a way that is compatible with old
versions of groff(1) and mandoc(1).  A minor issue with this change is
the addition of one space before the opening parenthesis of the
function.

Once mandoc(1) releases (Ingo, do you have any updates on that?) their
next version, I'll apply a small patch removing that spurious space
(using a feature available in the latest groff(1) and mandoc(1)).

I hope mandoc(1) will release soon, to make this intermediate state
short.  In any case, I finally decided the maintenance burden of
delaying this was not worth saving that extra space, so I've applied the
change already.  Sorry for the space!  :)


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--iw6r5hleakcpuly3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsoa/kACgkQ64mZXMKQ
wqmyVxAAmRhRgp8K4+rF9Nc/s6FUNqQKY/fHXicERE8+BE+XQo/rr5mwTBAvH9Yp
3VScsAqOVFF+mk/6fJpQianSAwhGcjdl91q/zjZTsUVYvYD9Jt3SkDsbFZDIbtGJ
Bvw9xkSGeb00LwcIEONtBcRDY9dUS5E2ElBxajQ3R8jOX13cCQvdu+mLdEnuvgic
jZZxJ5DRfZbyM5clyzCsOCiM7qZ9fBRXAUtTf3ofMVZmyR89kAN84uTvfBKJUWaR
oZcrpZLubLZuqbZADBdN8MZ+A5KbUsDyEOpcM2aJGe7+n93I7hidrPOspFIkghcQ
ksdYx7ZfYM58+j5QDYKgVTkDs+5+vmZyjyzdfxsOZXo2tiYoTpznfHD4FRiVHlqq
69BTFt+fzYHf9c72HsGg3F2GV8hvmUx/EfocbiP72Bivx8GQ9rKL6FdaZBTYxO/Z
3bQFJhDKG69PdrP9z7XwIuSnLWIaVMb/V3EstcuuX0kHH7pKTz1zedfS5Bq0K3O7
uSEAFyK8GZJTfSekNfeiRelq7T5RLNmXMZToH4uIqvQX37SdfbjuLwGRr0finiFQ
qn/EEp4o9eY3CNO3wax4NsKDJ4Ywvfs/jTYqbrc4zFIKa4blEfomNOnlM7k0Te3A
klFJ78USCreLSv4UaOnzuT/Lge2cHxcqxHAhYU3x407Rn2jkdxA=
=1bJQ
-----END PGP SIGNATURE-----

--iw6r5hleakcpuly3--
