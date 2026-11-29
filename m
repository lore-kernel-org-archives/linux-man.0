Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951640;
	b=L+GzHGJ4BR1A4LzD2955Ds6yI4mK5jd4lOzJNoPnqSBQ8ZsMZ80bUzfL6wIBwx/dZi48
	 peCgfI2yRhfjkMpAm1TvDY/fGfje/Zc/uG2MQc743X1gpYv79gBRTayCAwYWq/AF8jsK5
	 vo7SoQxarRI56zJMO70rw9ZAu/ytavp2DhxZgs+MYXLepyJjGyozEhXHKeqx3NQW2LSpY
	 kh5baUjXWERryugJ+NJunnuFCQvA+zqFL10wMnxDNb3h0Ac5/Je4wykdvZ9/pZPt9Z2aS
	 JCmzHUZTxEf9Lhc7Ch5hAJtE2K6qNEr75yzxUipEb3b4cZF/ps07Gh+eX4WhF1dP5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951640;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lUCoPqhXmJ2OV/BYSnnoX5E8VNoZYgg5VuLDZVZYJFU=;
	b=QE6OccI/wAj6HN/NvY2eeV7pHFfexRHeX2jn7YaLOOlJgqkHEGA9lli8DyhpPR1Wqwta
	 UP+sOcrBUXEPvK6pgiU8i1OeocaN1cTdU3y/18oCmbC+QZxjtnEafaP5AXl6jC1hpBJh/
	 aUq5ss7jOzsDB4Mlwvv3BNuQoqBDsdhzqnxyIbSV70lW4GMjIbROtXUvl2l6VIfNga2kP
	 4Kvx9G5vGH5ElXxDXL1poaBUA5PfAi5/MSxJRIDtJiHWjjbyPw5LmXkEsapRZgdpdFufn
	 F62xc3225nl5JJSh2uukWJC3TSPdhTg1q98mJm7N/r00T5RyTH/tHv0f8mQqd5CXmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V+zs5f/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D27606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+zs5f/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086F11F000C1;
	Sun, 29 Nov 2026 11:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795951640;
	bh=lUCoPqhXmJ2OV/BYSnnoX5E8VNoZYgg5VuLDZVZYJFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V+zs5f/m/DNiGs5ulruxne2UurB9JmU7TFk7NsmRdld2rUFEHM7u55Fqh2K2DDQme
	 DAoi7bSOgFwdIJE3kdn4+uPFgtCAsqT1mO4yoJeggg68TQsfoN4NCkuqs48nmIgVgc
	 5nGY9syLii8Zo+IYZi2tvh/arf7FZVB8/4F2K1XkuwQ7JWk5sfM8+btCSSExa5qXlU
	 rnDTcPQfOJn0Lu9S3rhrrLxXN1m/CVxwDSGVhA1RiNG3NGFErVD2OPhlJBPrnT+JLc
	 iB2QkTMp8/yL3pnn4fsdR/ILit/9lXtWg1KPA97bmxf+6ABU/nYpUcl3yzZCCzaDQp
	 RqMcwg9bt/3nA==
Date: Sun, 29 Nov 2026 12:27:16 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page suffixes.7
Message-ID: <awwMB8O9_-UJHXZJ@devuan>
References: <awrieK029NUDDLvp@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="kvq5okix5ahyh3yr"
Content-Disposition: inline
In-Reply-To: <awrieK029NUDDLvp@meinfjell.helgefjelltest.de>


--kvq5okix5ahyh3yr
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page suffixes.7
Message-ID: <awwMB8O9_-UJHXZJ@devuan>
References: <awrieK029NUDDLvp@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieK029NUDDLvp@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:28+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    Why nowrap?

Not an upstream issue.


Cheers,
Alex

>=20
> "File compressed using\n"
> "B<zstd>(1)\n"
> "format"
>=20

--=20
<https://www.alejandro-colomar.es>

--kvq5okix5ahyh3yr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMDBQACgkQ64mZXMKQ
wqlO5RAAsD7nxffDZL9j9GDfbRjawrvRlX8AJo2nD1pt8v7raiikilVCng8v9oBN
qL5uz7Mr4p5r4V4EvQ6p1tRbBQOdsirWnmRp6R8OG/RnI8VKmP8reKdez1M9V1Mg
/mIG7CJrcD+4sM+82VNlQqSyhSTmpPr/MaOmUljUNRYb5fxF/ZAWOLsuai7cWYgw
Qc+JWEprr5HA4DU1xcQbrEeK/WLBd1csVNKbFNuO9DVFq9gcvYg7tcYPfHS9SewS
8yYOXlNXYd5kTgX5unWx1JrnpW9IeotFre7vGEQaJ4n/pzuzMSzaz0rtARjw1olM
L00JxQKe5bkxYbevnrKnITc3P0C0HlqMr5QHDT0YKov0AlA0LZLbugTzZEH3krun
gaypYWSk+LsGM4tFzjw45TRf8xH/LNrJK+SUJ8wShDb68dhRoYGVmR4Yo1erjxHs
AvPaXNMp1UwCezN5fT7hFF5/vCIJ9BuUsmjTw71j5AcuZhsdjASXMzfTgwVwB1JH
EIiW8mU39g0f1xZ5DrPN/Uh+/g5bxAT+QSFe9/e0fSzY1FQIXIyUEX8wZFZ7FAMO
tvTySQapCjA4r0Mb3fHRNcp7UH/vo/nwridWa8YQ+k9mHQEvnyM6ieJv0h3upAvs
9yc9vwqab8KS+t0+4sZj2iWFlQG98Obs2yZG79uWiuXXP9Z0VBI=
=eV56
-----END PGP SIGNATURE-----

--kvq5okix5ahyh3yr--
