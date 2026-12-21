Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811257;
	b=E9cyJNmRQYrF7D94x8tccNPC8ifUcR0XyO/M2QJXCjmk1aBCUCrkr4x+xl9wmrrqunVs
	 XXTGEw+8h40JMlJVlx1tGvAAcIgOmzvclB/mzjnM9HIAa2oGLr1+TK9LyVJzVx3O+xLPh
	 QU8UN72JCNY/xXiGaKtB8IIHQYWmCqW/nDK8q3BlRXjotXRCzALB0xWN4E55xrhpmI/ga
	 CxUt1Xz6bB/l8k9ousHmaQP0RdFUKkOuza2RvkvCpv6VOPbi8K7esV2Rp6DgBnvh6eBM1
	 4Sd+WxpsTnq+BzeG03pDpB/B+n5ZrUIOEYxJr79m+LgrOjNK/9EHF9kGsc7I2m7+HPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811257;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2DkgByloSEqBRs/FKXUIXz+dZJdKt1T7IPyoSX/MQxA=;
	b=SGBjqlKf2c3Kw1oObB2d0z8imeh3ZWBTkSgdDB4S5x+6qavd94yDww2wlODO8C4i1DL0
	 na84lCI0bWimXyuBLSWL3ftf+ScW6735ehhDnHiDlJD9wvh9jrtJnsL1R9ttwCkPFF2ms
	 wTB6ED7Usj80nX0RPztYL7QsP2DYkZhh4e4xylLvJslX6q5sw0mkDNGXyxKpbNiZWAqAW
	 1WLSfAXE14+MVsedck/9y9nVsHd/+UqYufaz0k8YmvmQZ2yctpVWWwIn7bEx0VD31Ozds
	 eeCVzeTvAqDUUrNvxf9h3MXCmKOIV6IrJXcjuR7lHicgfoDzOu+lKsXi2KGYD+P9eyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwyeTki+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40995606A31A
	for <linux-man@vger.kernel.org>; Mon, 21 Dec 2026 00:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwyeTki+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB7D1F000D9;
	Mon, 21 Dec 2026 00:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811256;
	bh=2DkgByloSEqBRs/FKXUIXz+dZJdKt1T7IPyoSX/MQxA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GwyeTki+mHcuwGu1hVxehiYAuDbB6+7jCrR1vwwboYY8lNcYE6wQSISI4CBIt2nCN
	 mReFABrmifrYU9haV9vjEpfg6Wm7IKNt0frckjWgwT55G84i1u29gq3qewcK5Og6p2
	 pbhi/fs+Kh5xNpnDQ1W+XheV//18C4w5oPl03TzKTyUEg+672Bk6kYX/dHU3nT91op
	 wvglxtrE/a8ljQPd8Z8rSgtwt7Kx/4urOMkzX1nBuSlCEf+K7WVTTWetswwKDt7N7a
	 kneCL81VWOrVDqIO50/XdIok8WmDqlHIg/XH1cKkRdLlcdRY4RuNgs8sgVaOClHB9M
	 GzdG0bxM0u7zg==
Date: Mon, 21 Dec 2026 01:00:53 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>, 
	linux-man@vger.kernel.org, Ingo Schwarze <schwarze@openbsd.org>
Cc: groff@gnu.org
Subject: Re: [linux-man] man[23]/: SYNOPSIS: Use SY/YS
Message-ID: <ayhsKQFiwGD3xarW@devuan>
References: <ayhp_nBbdYQrUuWd@devuan>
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
	protocol="application/pgp-signature"; boundary="geobgf2v5x23fzci"
Content-Disposition: inline
In-Reply-To: <ayhp_nBbdYQrUuWd@devuan>


--geobgf2v5x23fzci
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>, 
	linux-man@vger.kernel.org, Ingo Schwarze <schwarze@openbsd.org>
Cc: groff@gnu.org
Subject: Re: [linux-man] man[23]/: SYNOPSIS: Use SY/YS
Message-ID: <ayhsKQFiwGD3xarW@devuan>
References: <ayhp_nBbdYQrUuWd@devuan>
MIME-Version: 1.0
In-Reply-To: <ayhp_nBbdYQrUuWd@devuan>

> Date: 2026-12-21 00:59:56+0100
> From: Alejandro Colomar <alx+linux-man@kernel.org>
>
> Hi!
>=20
> I've finally migrated to using SY/YS in the SYNOPSIS.  This is something
> I had been working on for more than 2 years.  It will significantly
> reduce the amount of manual work needed for writing nicely-formatted
> function prototypes, and thus will reduce my work, and also the work
> (and learning curve) of contributors.
>=20
> This initial patch uses SY/YS in a way that is compatible with old
> versions of groff(1) and mandoc(1).  A minor issue with this change is
> the addition of one space before the opening parenthesis of the
> function.

s/before/after/


Cheers,
Alex

>=20
> Once mandoc(1) releases (Ingo, do you have any updates on that?) their
> next version, I'll apply a small patch removing that spurious space
> (using a feature available in the latest groff(1) and mandoc(1)).
>=20
> I hope mandoc(1) will release soon, to make this intermediate state
> short.  In any case, I finally decided the maintenance burden of
> delaying this was not worth saving that extra space, so I've applied the
> change already.  Sorry for the space!  :)
>=20
>=20
> Have a lovely night!
> Alex
>=20
> --=20
> <https://www.alejandro-colomar.es>



--=20
<https://www.alejandro-colomar.es>

--geobgf2v5x23fzci
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsobDUACgkQ64mZXMKQ
wqlfRBAAiP31Hy0UpNarPE+GXsT/uMHpf+lVQBbg5bJKjhPgSgOkS1BLWBEIwDwD
srCmC02TR0fU408bHdB63hJhHNo1NCuqLTGlbPt640sxjHEItN9Frrz6BJ3YFfGS
3AKrOdJqxNXQRxo44n5w2BM/tMvwB5vUSPClHd7a/SZxpQDe7bZDmosnwStD0x5j
T7zh9uXD/06qxCFjANfnJl9wjRyjTIvvbdrSZ0hgHgknnHn+oNbGkHrCfI/YBP3q
mHL14k3TFLlbxdrGbVNdDIfQ3lq4ShCgbIl/CysA/Joe97ekyd3GgfuzM8nY4L3R
JfnZkHe7hQne1mXEKF6TkL0TxayC+IDBQzJwT0zZG+ULhxAUWSDhnEarpL/x7I/F
yt3lFD/jEICHTwB2Tf7RQk8+UQHl+P7BkU455zCx74vGgwqnGHs/plQKqBG09eRi
lbAUhsa7cV3EZjpxBr0gMRygBDXFuzNEjwxzFd0CdJi7e2LDLnBkgqhD92od6FNu
T054uR80JS8zu9Wi/67pIj8GcghZimqchit94uz9n65rxv+utxDw7L+YSQGjFDnA
uTEegsMUisy+vPj1uJsDropCUOfImqf+OUSV/uhHsSp2nqaJr70yIaW4mYrChjx0
GJC1Iy6OmzU/KZt4rw6+4vD5KPI+3gSxkDi0zdtoTaQ6QQ5e8bs=
=Vtk3
-----END PGP SIGNATURE-----

--geobgf2v5x23fzci--
