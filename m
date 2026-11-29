Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950924;
	b=V0fyE2W8+ETVj3YGR+SJpzIorxSrSoWgId0U/kKliSFzn7WW8p6+ntIHygQItB6q5Pha
	 XzW6CmnIx61F0AC/meNLFBQvTHOv8qR817t/opRX8xY5+AR+5/Teuvi+WOGlBF3GJfiKf
	 npz8UDnz12y3ft2f4aW7V6+Bso7cytUQszOwpcGRauAH0jdl37Z3/rCsUwNvXerUcMhG1
	 UYPOr2myLqeXfSD2NUQHHcgvdV74PrfGTrwwWPouCEK3rN6VHQGUZ2n6Ki8acX8L759Ae
	 egXsvZFKkuBwTyJ1gc6Q3TG0yvQrO410yz6hBXtF1M5zgIfWrsJrAo1Uv3GGCIGbdeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950924;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PD53dGkARyaoum8S33KMcKhRf4NZ86IRU+ZyM35Ydgg=;
	b=KRdIJSEAC+KWKjZ8Xl1Ia3xQMFCoKz3aw/7GOAvHAVd8TqtpJ2vYTjeW8g5wpDyM8cde
	 x6XLMd7uxITc94cfxoFq5vN1bAo1ME1xNvbuqZB/zHWit5DZg4xtvN0v3RwG2Wir/xsih
	 oJyk3MxwEQ5p6oFsT6ePSfDJ+hI29eqWXj2RzUF2rdyrHG2boO9W/XvMmI923nrPde1Rw
	 CMaBgvrUUFdJhSnreiqEv4Zqq/GiWZrWQv6DhJsLuevEafgN9aoVJNR7YSZ1987n7Mopc
	 fPSy1KYYvJtaQ5Y/24nMkDcf13vAoo3hulSO+vrL/DYeJFKjgSY8uhDx7N28X02wNjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dfr0dWqn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE34606A325
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dfr0dWqn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973A01F000C1;
	Sun, 29 Nov 2026 11:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795950924;
	bh=PD53dGkARyaoum8S33KMcKhRf4NZ86IRU+ZyM35Ydgg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dfr0dWqnHQ1Gr1puv3GX7NsT2ILlEt4QBdGrR6AXmtKoc1cIK+TVwmy3r+7UdUJfA
	 I4a1/CLs7H/N0DwnHfPo9cxKbLegZ0yUTsBwYPLdRfDT9g9et0g+7eO0O11LA5GiQa
	 8WIIeuhVe8mZuz5U0jejQ5CW1DtWVtVz3l/kDI2blrEb7xm3UXsLNXPwOwKTM04NzA
	 TkHNFmBHVJDYhbd/qdcdDLKuUlr1pggMRy3PVM9u8WAUrMOiWNaj+Kh1S+kKD+gC1q
	 gV6EdLpxRhVh6EwZCPzj8/dL6VaIPp+Zpfpnzca6csG+3yetz8Wdo8Rwj5PHZSZGYK
	 3LfMyCc4l0fFQ==
Date: Sun, 29 Nov 2026 12:15:18 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page user_namespaces.7
Message-ID: <awwJM4qtK7MM21BY@devuan>
References: <awrieTLPV6Jprhzb@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="utyw3laotksd4baw"
Content-Disposition: inline
In-Reply-To: <awrieTLPV6Jprhzb@meinfjell.helgefjelltest.de>


--utyw3laotksd4baw
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page user_namespaces.7
Message-ID: <awwJM4qtK7MM21BY@devuan>
References: <awrieTLPV6Jprhzb@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieTLPV6Jprhzb@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:29+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    I<wchar_t>(3type) =E2=86=92 B<wchar_t>(3type)
>=20
> "I<wint_t> is a type used in functions that work with wide characters.  I=
t is "
> "capable of storing any valid I<wchar_t>(3type)  or B<WEOF>.  It is an "
> "integer type."

Thanks!  Fixed.


Cheers,
Alex

--=20
<https://www.alejandro-colomar.es>

--utyw3laotksd4baw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMCUYACgkQ64mZXMKQ
wqkWuQ//e26Bd3Y0/we8iAsakkIhXOkSZJP+wsZc3B7rzXnHNeqmhXaT6+OW4B/a
d8IJXMwpT07J0ZMxlzZo5K7KHfRwHhs38McWMP4skqsMQNinSp2+IXa8YrL/xwOt
HLdxU8h3WJ9IjrI5A7JZLUM5/5DKlH86T7DB89PVgR8xvjFaRQk9SPtrh1p/565v
ir+mV9N7oK8YWUQQ7rdGIVo32cTsKIpmF/oHnSw4SqQgDFBuMvOewQic+LHnhwCK
fgIA2p+9T3sYB9RVEoUr+xi/sKsw5AlBHIlezxWonSVPXDayOfJFiFhFGoDMHp6G
bm84OwymRdFNbmD8epTO5eEkVshDoMAtycXUYv80UUya9DlMexvpRbZPrrUUaKtg
Hy22mf9j5oh3qLbmY0ljCT/bcP0JalNPxbnpflZrO+dnOUhtkcTPgfzTKRD5eRlu
1Q/fzBd4GQKT0534o6z495IWmSiM77p5hhrHTUKZWSE4XbIWjpu4w2R6L5DCgiRR
S+C/QcaRamYgi5C6KIrnVxePwUAUPVZNnncmIfaZ05A8b1gOqhRWSwM9gn/vzoIN
RTDzTFczSUj8FdpNJGLpw7dp62fIXh1uncExGfLInz0LN6aj94FIg9ZSGWo1hLPd
+Eb6+sPMOEOpfFwGyKqWOAKsZBCxZkrTBXtrqo1Q7LAWU/DhP1U=
=UM/5
-----END PGP SIGNATURE-----

--utyw3laotksd4baw--
