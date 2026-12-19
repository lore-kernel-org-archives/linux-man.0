Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687785;
	b=v4H2mipa2P90ia4JjUtj6zYN6SAFxscTj81LDgrrMjo+2O0NScu9xCxCC2pHcfQP/Ir+
	 bGxjm/P21RLgUBZV52bNpA/S7uv3gSJ8tzSNKD+1gflShz8clrrvhSyXwCYJR44KFno+z
	 gLeqWlce2KEmuw706A6uOhASgGTHMymqVGj4g4j3mTjBtlYrLf3EIdxHHMVx3GGw/Ln4I
	 XyFt9mYJXzMPtLAstBh69leECIyxYZ4hqpiWEuB57ikqqMNwoEzVwX4eMiGQ9Uxe+6eKT
	 fjOdMfZNx1hPZxCFmcyGkaofoWgd0qADgoYEnDd6K1ko6YgW1XxYAJjqCc4UszLeXbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687785;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Djoe5O6e5qUXfAI9aUc8i7ENwxJv/Xcs0jC37wpO6xw=;
	b=qn42hR9qbLWnADFBdV14pe0NMhkfgyMKAps6Jo/zIG4i/swzrupyotBWWnTP2QU6YZ/s
	 QNpb8Ndjcwbv0Vfinr6CXN0Oe4y+4FYdfFJT0wQWqJqWqUdqwCoUgYz0kRd2xl+u9f9aC
	 /1cIz+mLWsEvqDGPONgV8M+k1pH9ReQxFrOvaTIKgD96weV1VajaY/GxvdDW0vih6rLUX
	 txewUyno7dJoUeUTrMd9ZzSrb5ol0e5S5JBFCP2ER+U0WB0qaMH7ND5JjQGu/sQ9MSxHn
	 oo1zm6Oq5cmUARNBcaLFSGlPXgfpZIF0nqfeob22AjUq0oVh7JsHhDkroq903g+1iIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROz7cjOP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19584606A33E
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 13:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROz7cjOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDBAA1F000DA;
	Sat, 19 Dec 2026 13:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687785;
	bh=Djoe5O6e5qUXfAI9aUc8i7ENwxJv/Xcs0jC37wpO6xw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ROz7cjOPYOgBXl1RyoIpbVexECJ1bRa0vusESdzbVMujO/cJenHP52nPdESv2OPnI
	 CCBGNxsqZ3jRLwKf3DYnM6wY45yTjeLyR0umyclW6ELUi25uArzI0/BNXYLXc3C27k
	 LTNwiEoBuLXFvbBwpmcTWW+turFF5KBBXhNzfn13XPxKq8Y7zksVOpoHHTuYt/Fmxp
	 v9TfPH6lUEPHWNKqSuWzc2L+LM5p/TlB7takOajgrhXX1RWRQAuUg4FppCIUaeDNLW
	 WTUv4vfBbHMTughUgR9fxh17RvykING3eeb9OzI+ye2n4a0UXue4fsjie1wVfazGIv
	 gJZf1O3cCStNA==
Date: Sat, 19 Dec 2026 14:43:01 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayaJnH7smW6KiE74@devuan>
References: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>
 <ayNLCRP7bs6j_5_7@devuan>
 <ayQKkT55JUD66cmw@meinfjell.helgefjelltest.de>
 <ayWs4XKDG91eBVXr@devuan>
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
	protocol="application/pgp-signature"; boundary="uqjqznnthyg5gt3d"
Content-Disposition: inline
In-Reply-To: <ayWs4XKDG91eBVXr@devuan>


--uqjqznnthyg5gt3d
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayaJnH7smW6KiE74@devuan>
References: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>
 <ayNLCRP7bs6j_5_7@devuan>
 <ayQKkT55JUD66cmw@meinfjell.helgefjelltest.de>
 <ayWs4XKDG91eBVXr@devuan>
MIME-Version: 1.0
In-Reply-To: <ayWs4XKDG91eBVXr@devuan>

Hi Helge,

> Date: 2026-12-18 23:04:33+0100
> From: Alejandro Colomar <alx+linux-man@kernel.org>
>
[...]
> > > > Issue:    Is it possible to split the Code into separte parts?
> > > >           Would help (translation) maintenance.
> > >=20
> > > If you clarify how you would separate it, yeah, we can do it.
> >=20
> > Some years ago, long code listings were several paragraphs in our po
> > files, I'm not sure how this was realised in groff, though.

I had an idea of what the problem is.  I'll split this into one
paragraph per function.


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--uqjqznnthyg5gt3d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsmieUACgkQ64mZXMKQ
wqkRxg/+J8gjgqQLO+/WX+/GpltOoEftTnmtcgZu9oY8BeKE+LcyNeH1PajOtZSo
bdT83yKRgDWQ7vloYSkLYcqprX3k9XS4NTNp5BdShy8U1lbaukSkPyH/lxEcKNPx
KYyNrTUawCTmzibtmGyfwkcn014t1wHCoXE/04GgJPBqVWCwqSHYTStgIQnDv0QQ
IO/DwAXQPyHFrLCVmbSUbwo5Wsqdh/lSUQswy5t8K4ZPxeesJbmSoqyqMjq2fBQ8
WjLsGDJcnmRtnidyP0avMVZKCpRqdc0ekx9Bfeblm1+UJV+xyBbgT/Vu1ADJiZxL
VhLe08fUl/x0aK8NaTlY6aMMqF3rBb/F4BDE3cUPKquAmZCMQlZfa2HA1Ms8kA5U
ZEYQgXLZg0KPhaUqBFdbtVZpn7rEUYcqVo+hgsdEIlAXNGeb85B3alhg5yCT+Kyv
XaUb4wIWOVRNRx5J9QQZJmcfaqbyPRHU3d0eUXKSt80Mq0DyifHjc407mQKRWT3q
vCa6YO8tr/GFI5b/Pv9pqs03teFOVaoYTkOESCjNKUOT6+UnnryWGpYEu4DYIC1S
dFsfn26Wue7o6qi/FLdHCZRnqTLvE9kmzvGMg1DC0OD3PfR+oe74wkXLG3TpQeT5
4FKeBgp1UzFlcantCdFBFjZ7mRQTl/uF0sjwIZzOQKBwODQpkqc=
=vmn+
-----END PGP SIGNATURE-----

--uqjqznnthyg5gt3d--
