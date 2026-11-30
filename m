Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077227;
	b=yLss3HEZCsDp1Dr+hL+oUv7NvQosV+eeaDjMWNlvHG2UeORNXBn4QZw8z5fsWEDeKBA8
	 9JoxkSkQTGbEMhK7+1WnM6OQH6C1T6Vnm42jAUxexN+Oz35IYEXBUU9CO5QTcXth+TWfP
	 pwyeEyNOcP+2/gev4kAOqlNff8eFcd+M1//vHx+pwsn8tWVCbu/7Oqv7E4xhz+MSIhLWl
	 zIK/YXaFC01gzRBmAizBaoIyRbYbt8NLQYYS0udm6Q9diWhsVNg62y6KUZcQu4IgUih3t
	 viaOxsvFwgw/q+ezZUoDFav7Zt5BJ7O6Hc3/Aq18Aj0nJcoL/1c7DoxjWRVgmhfgFZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077227;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i61eU3jNELmWMqFuSkpqWiAVAfxZsvFf6GWMAOsVfvU=;
	b=FNTdQOyyK1Xe4ghfHcyCXBNktvxbrQPwpi9xM81TQcAYGp10W+zJJ/S6UGbAs49deNaR
	 QFKuHEzB/hPXj0boejieRWW9xLO8w6J67cSbThGJoPI8YEKGxgtiqjyX8vlsR2BQ6rIB+
	 4MQgkDxt3MaMvdH8XPGZKOuA721Hf0VBoVoRBORBsrm9QdfV2kFtVymuRIF7q39aWktXb
	 kw37dQKeP1oUBQktjan8y9X+9ECjkfyoG/k0UC15+ehideSbc23ZPQkNojMdgC0JpMFrS
	 ci1CsUMFsn4gGo8KUbiuz56VU3Pte8h7i6pbOndGMu8mh5pgoFLrmsYx1OpVtQy8Kew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=covQVq67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA556606A335
	for <linux-man@vger.kernel.org>; Mon, 30 Nov 2026 22:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=covQVq67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DE01F008A0;
	Mon, 30 Nov 2026 22:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796077227;
	bh=i61eU3jNELmWMqFuSkpqWiAVAfxZsvFf6GWMAOsVfvU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=covQVq6710vYYhvt6DwnHPfiI9Jo+xqN5rvt5+n9/5NjG3XkcG+V5t0ncxUVDbQ5/
	 FwtiB7nA0MWblkSVPpLTo/gdAd1xnZOr2hDvhP4tN2XY28RpzpPc4D6hll/JEPJTH/
	 QevA90ZCk5LANFDO9Ifu22VTRIDQ+6TiJeJkQc7lY1TO0ILkC2vLhjJH8u/XPESqor
	 +3zTyQHw5sgXMW3RL8v9ko1vXolrmnxWbTWlfgW0HBMVkWQGoegoStfz98ZuWbzey/
	 WdamKTjnE6wRyJH8GvGiazT0Yp8ztGkkUTHFsurHR824Q2ePdkMGChd+oV2aEvbxIE
	 sq9EJETJ0mHSw==
Date: Mon, 30 Nov 2026 23:20:23 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Josh Marshall <joshua.r.marshall.1991@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: How do I add missing information to the BPF.2 manpage?
Message-ID: <aw32XDaZRluIVys6@devuan>
References: <CAFkJGRcLQUXbU3hn8nvmpqfp5RpXUSHUNkS1O_DDEak5PmQwTA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="tdvm2lv5hvkqgx6k"
Content-Disposition: inline
In-Reply-To: <CAFkJGRcLQUXbU3hn8nvmpqfp5RpXUSHUNkS1O_DDEak5PmQwTA@mail.gmail.com>


--tdvm2lv5hvkqgx6k
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Josh Marshall <joshua.r.marshall.1991@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: How do I add missing information to the BPF.2 manpage?
Message-ID: <aw32XDaZRluIVys6@devuan>
References: <CAFkJGRcLQUXbU3hn8nvmpqfp5RpXUSHUNkS1O_DDEak5PmQwTA@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAFkJGRcLQUXbU3hn8nvmpqfp5RpXUSHUNkS1O_DDEak5PmQwTA@mail.gmail.com>

Hi Josh,

> Date: 2026-11-30 17:15:11-0500
> From: Josh Marshall <joshua.r.marshall.1991@gmail.com>
>
> Hello all,
>=20
> There are some important features involved with the eBPF syscall
> interface which is included in the source headers, but is omitted by
> the current manpage.
>=20
> https://github.com/libbpf/libbpf/blob/master/include/uapi/linux/bpf.h#L174
> https://man7.org/linux/man-pages/man2/bpf.2.html
>=20
> For example, the BPF_BTF_LOAD subcommand.
>=20
> How can I go about updating things?

First thing would be to check the git(1) repository:

<https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/>

There, you'll want to check the contributing guidelines:

<https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/tree/CONTRIBUT=
ING>
<https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/tree/CONTRIBUT=
ING.d/>

Feel free to ask for help if you need more!  :)


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--tdvm2lv5hvkqgx6k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsN9qEACgkQ64mZXMKQ
wqk5thAAlXv+5ELCPwhcZiEf4OLbi94HC0dWF7rVXy/trFTbSKL9dLKsjf9NRYhm
9tT5scCXTOwfdieXcmZB9oGvB2syK7XdtkiSMhbO4DRi6L7T4gIOdr24NMXp4CPf
yIrHcRHmUO3uJzTg9qBJHKM0rGLGeI3nkHQExMXW1PM/hJwW/qtSZTeE5ypN32Xs
YcZ4N8vjNxKsGUijoW8huV2vwOaGrqgTJvTK40ahXFi1av/dYW6+CH7ZFfY64YP8
fVRwYeaRs30d4Bk+6pYeHE7eWJOiX+AHW4pQQKLKyz91yQKj1GYPKG4z1GZCGvot
yqLRHNqUBg6+CN/h6Lok0437NC3enf+2SiODNGYmWVwnHJyM1Zd8ZcX9/thLTqm1
u+sBm52p/Xo/A2CBVA+9KDlPxdJ2Z2O/oR2fbdxqBkb5Ykb5xaqBLpaU5HHIeTKz
Gy3XSxaYl6cIkM0GyfeKJofZXZJsoBo/Rb+l/KLEZbvWDiHf5BBpXYENCGRyeyGV
tauJb3/hiasJyB1yf5qn7Qy2BXwcn+/DfCsWJqHPHyxOOkX2GDv0hMlzK9chlHTs
oByzQxVtQZsScd8zZcUbR2CKHtGKKTVfF1K52rYaA+OjNiV3W0qk2Bf3sVArBcUa
m7/gZYqj6ECMiPUgLuM/dlwzExoibTvZgSsDKooZASq4HmTpGUw=
=qO2X
-----END PGP SIGNATURE-----

--tdvm2lv5hvkqgx6k--
