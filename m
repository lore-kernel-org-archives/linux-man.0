Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474236;
	b=AyBelEoOGexDmpNuIkt9r2doJrwTtuHCSSP8yiHNxQG8a3rBrwqhzz6wU8uE1KmCWyxy
	 n3Wks+qkFNVrol0bJSqHlqkRaN4F1gxX/4QvuJR/n5IytlaKrcCd+s5fo6JkpQOQTZ+Sk
	 IBvYilIwSFGmwcJpYGhM7MmIIRJk41tmAozHdYttuz5gsxk/ByMmUJIQrCvAdKUDaa3kc
	 JZjTfAM4MsjTOSQj0GaycqO5zRZmzvlbeDbtOjJNPqHPur6kcAsTmI1Ey+2mJACvzTacI
	 sR/q5SevEtbUwhQKpE/p/sBBozuHT48VQ5/8NyFIomHbkpYUbL5TpGrFhDHzi343qdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474236;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vQSgMVXETxLhSepCW2sMzaMRxR9Jl0AATRKCI93qmZ0=;
	b=RFtvvACq0b7+gjeWG/62bLzxOgh4qntQ3kFkY3RmasFdy561cx/9WvNBp6jw8Z8m78BQ
	 lUIlXPTs0CnTJD1z28o6YljgvytwEw7cJAasCDTdF9SvBYKfn6iXHBSG1G4VVw6hP92zj
	 BzbH4T9x5Vfpz4oDJKLULPKvx8KtVOwlq5BFIE+86x+lahfFVTBGtdhE0rpqKBT7ysHFw
	 xAR05IoL+jKohkAwv+7b3we9iySfgS3P/poZjIm0gsoNFWBX5fCZxeb18wf+RVy3EHl8S
	 msl/yeAJ0FEhYHoxmjfbI87ncmvVeuocqPa4eXeHX0d3y2OjTaJc8LyJE6vhmWonQZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFTkkops;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A16606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFTkkops
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8273B1F00936;
	Thu, 17 Dec 2026 02:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474235;
	bh=vQSgMVXETxLhSepCW2sMzaMRxR9Jl0AATRKCI93qmZ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KFTkkopszcInL/uJLGtn6J7NVMuQGoZ3YBL65c4R8Lk3TVLHc3UMyciKlJjLzUZsj
	 tyK3OWSyj21VzMADmZTDMAKr6ppMm6YCrg51VboQXa1o6HZFBf1je8wT80DM0h7Rlf
	 rXEHwamYNN0f8pdYRC0OpRveXFLjjtWEcIY7FZKShy85kzef5XUQSHGMcrWNPSTZye
	 wFA01DlGAf8VG+Zt5eFsoYVstIw00d15aOZai9q7bdql6uZHUbnnMmTc9xMlX1HNmF
	 UpUcvb5i6/GF9+eof7Bz0A542y+Ipn0tTzZgpHDOl0vTe66jhR0zxFo2Sqq2HGhWIY
	 VKewnvsVu6BXg==
Date: Thu, 17 Dec 2026 03:23:52 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_DUMPABLE.2const
Message-ID: <ayNHqDPcAb7SC3rb@devuan>
References: <awridSRZnTnO9lHw@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="byvk4tigdagc7the"
Content-Disposition: inline
In-Reply-To: <awridSRZnTnO9lHw@meinfjell.helgefjelltest.de>


--byvk4tigdagc7the
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_DUMPABLE.2const
Message-ID: <ayNHqDPcAb7SC3rb@devuan>
References: <awridSRZnTnO9lHw@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridSRZnTnO9lHw@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:25+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    attached =E2=86=92 attached to ?

I think you're right.  Fixed; thanks!

>=20
> "Processes that are not dumpable can not be attached via B<ptrace>(2)  "
> "B<PTRACE_ATTACH>; see B<ptrace>(2)  for further details."
>=20

--=20
<https://www.alejandro-colomar.es>

--byvk4tigdagc7the
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjR7gACgkQ64mZXMKQ
wqlbSw/9HUxSed8itROkIX4mZt52Jq9ZZOo4i2VTxURsutpCdUF5qD4FIEIzguje
kW0L5w/5VaL9xLeI+o62EYEz3PatMfgrbgsR7G7iQIqiXPaN8fJ8PpV2n2y0WDY/
EGS7+WA6ravYeLMW32rVgTChH7F8ixt66CaLjia3EHHDhmtqI7rSIQWZLsutZJKJ
zj6jXIiEPUL0jkGi5pgFiLPGZnVcNHjggAWTfiJoBJGlCc/miUVq086JlzTSAu29
nVwpQ3yil85qsMqF0RDOcGhgibnv/CL6K5w4WpITfX+wYtg/q7s0RnSAsbbLgHwF
MiKgMYNIdH+5+uJRM5vyE65XW8vVhzbarbOS8U4DLMPx+BpKoRQPeYuGwSLJDfg6
tXiveSFhG6f9lzJGdYjjbV3fXFk/51DtwrKXGMIIsoCtttk4b0gE+nnjPJV3Vu6P
BTyhjSBqrOyOy0IedyneCTb5iRMwG1S2zWlXCriidDYAURALDHJbknVf0z/NEw2o
xyjYnARS/3VWY3JAetUqt0ldQdguGI3nUej12vC4QkDI7bjaHDCTblCjvxbBFVhC
PYFl1Qu25Pv2j1TkwNIGqGht5P1vQySnroK9/xgbRgU830mjviLpT5DEnPD+xZXM
9f4BjsCMZSBzVJC+5eYC1fMMxBS2JTR19ZqFkesGCGA/RnrQe7M=
=CbKg
-----END PGP SIGNATURE-----

--byvk4tigdagc7the--
