Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474981;
	b=zcZS2dL8PsDtPTT1BjxOCDWCYWdMFCBnPWMB8zc/5hJFQ4bnuZHPWgUcSWiskb4sU95P
	 PxkxgCEUN57L/3p/BqtPWS9vDLGluGNe9dm07o1tF6aKKzMMjAKKnA/M9OpPUspVKP1yH
	 dkNf6xivnTgL94Oe+DaIi8vu+a3GUvJ6tKTGym6mEYRhXKo/iulDWgqD6jPHcZQnSPdbL
	 Dp2pcQoJ1EYchXHxsgp2XSepron/xYlPGQIPvriCgRUKnNjIgT+80M0dphIjCBzfs4atH
	 0EgmJ1/4JpZsqLWKx2Q9VNbecOpnhTYnjG1X8KZ0IxvmjDyukIKpNA3CqxQFlcPkIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474981;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/zffVkIzlI+vEEgQ3ajmfnainFXgBsWmAfK2aQ7jNfk=;
	b=Y6opS2Wet4Iv7Y2sZpNghhES35mSoxs/fVQkmEAnYmWEI5z06uxJrrTMCgHGt6m8DqWe
	 rh+zlktpvqS4cUfmJI0fMwm2zqwHif1PbQPt+AwWsUtmSRsmLCHfAXPGHuc9thIp4MRGN
	 c6MSSOwLtx9SZ1Hl8LLgN55xfA22in+FLXy5j6EXEv02b202wsbguatWDH17j694i90f6
	 8sbhxKKLuZfnnQS7S3X/YCPn65eIEMdbgZ0euUIt4o6hufeWzFfe/NCgG78zXDdzn+qt2
	 1+KhV1XbWKRVFxICVYnJpHcVQcTb/e4dTyYhuhw1kvQxVc7AyRQzO3+Sg6ucH+gyHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrPvvtAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773CB606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrPvvtAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE5C1F00936;
	Thu, 17 Dec 2026 02:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474981;
	bh=/zffVkIzlI+vEEgQ3ajmfnainFXgBsWmAfK2aQ7jNfk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZrPvvtAvU3KRtQOUQfAAK/NiF2nHjUtNs00XBwbodEicHhOvs/vjnW8FfKMlhTuR4
	 5u/bQuYFYTxZC3OXX3FgmzljPkY6WkgM50bDwtlEGIQGO94/aotB+mSBcAEwSwFH3G
	 CfsNLGxXxrHmY6QJWs0JI7sc6gLiZbNRmvrc/GqPkytwUL1SAC+Aj943J1ryqFX1lE
	 cVsVg2mSYDZ5qQZNYM1qIsnF9t5ewbRr2ss5lwRQjHYfsV6c6OjD2TLkB2liyNIw4p
	 59L3jz2fSsZ7GC/zxpak85KVKMWUzujSpeImnacJ2mxI+0djhiRPs4viMK0ey9HBzM
	 LsoM1asqvmwlA==
Date: Thu, 17 Dec 2026 03:36:18 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayNKmgcmWD2wQr1P@devuan>
References: <awridEA3bQWcLu4g@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="dnt2kf3esn7xgf7o"
Content-Disposition: inline
In-Reply-To: <awridEA3bQWcLu4g@meinfjell.helgefjelltest.de>


--dnt2kf3esn7xgf7o
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayNKmgcmWD2wQr1P@devuan>
References: <awridEA3bQWcLu4g@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridEA3bQWcLu4g@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:24+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    register_printf_specifier() =E2=86=92 I<register_printf_specifi=
er>()

Fixed; thanks!

>=20
> "register_printf_specifier()"
>=20

--=20
<https://www.alejandro-colomar.es>

--dnt2kf3esn7xgf7o
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjSqEACgkQ64mZXMKQ
wqnpjw/7ByzpW6hZWJYxXykmNLQr4BAeJvqwjhNW7tBaizM/YwsRRtygYv0/MlG9
yks5wdfZJ3TxWAJjrix23v1Xqh7Uhh9o1da9SAXkdOcjLMz6950ja706hgh1yv6B
ToRPD0L3aGZHgU3ikhy1imWYUgdC2taIG7Z5cHr4kWibGPH9CWxcZex2yNgJAGTV
/jAVdXnHehFVSUHPIjC/xC3Zocv8AHOFSEdwcCqFLpAElUmk9IJYctydpYpP08jH
UAfls4rBRGLj8L8aSlmrJLZH5keo9L6QXZe6xi47dmBtUbqiM/Qnr+FI+28tDFbn
EQRR6hn2UTQAXk5chmcxIUN/vCdtJQ+lxyZ8ug0R5Teqd4BXKro30imgABosrZCW
ABkxKYLXzgznRI4efLRssVcNXM3Peon3Pk9r2pV26V6pPPMTz4OvVhnR16GCZ+Xc
d1C4xW1y5j4jwOHQ+rywhMq+K57MIqDFfKnnDRjFJsNZIrq+xaAISr1nm/HvqjNH
rVWC7Fk6n8/GGB/TiKae5eqpZpqPIzLqS6FWUEsCsuS17H+9A91OhcDlTEwSPeja
nNMrcbBge8Y0FuUTpD00ZsQJQQsTWdXyuVSbAdqMMbRKD6howsCIfrwwaLITgb6Z
g518JDKHEINzGqu8siTckJT+9u7CfbZ0N1uEaDvZW/fcNDKkBeA=
=Bxk7
-----END PGP SIGNATURE-----

--dnt2kf3esn7xgf7o--
