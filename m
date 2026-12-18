Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631708;
	b=sW9yetoNFu4GFcNySA+Apm80jokM80HyJ+qO8UktTbeeQ6q4M2ul0QgwzwY9JlwsHPgZ
	 M8Pgaf9VrNFRKNCIHKArEZcr2uDgFX+UMFSZmdDpaQY0fqi/kHd6MQKXgNwq23p8/MUZy
	 s+yO8XkxdqhYc+WOZN9zck15S66xx/cygMVxab7u69roC5Yvix3OBtn8JFEHmkCdwZodI
	 2+ZtruSChI/dy9C5pXITEpIK42G20Ng1Bb0AqK2r7nYGXfItekNGPqH10n0ofJMySdCL1
	 GnhDx0pvLkqNxBmpo4a+NhSsjsCSQS0bfslZXodaLEmCOfgMROLU0yQuVeB17oBdRYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631708;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NpNtUjp9i2SPpEFSqXOxdH+2E6NdhWttWhynN1qR+0k=;
	b=PgF3mWCouDDT2gorN3LjRbSgwWgK8BaGAeeisBprk4xPNv9aHuziRPONfT62dILsjPKW
	 CoOcYs3kz0uWjtjEny4TySp83DXiNm80PzK304kXcOfLU4zgo7Ufu+wycK2VwyvhT5bbC
	 /pI8DpKvNs6ZoFh6ddi4gxuQyNyRiKb1OXMl6Lnd4f54yd44FkIV7BF7nv6CfOtkCnkRs
	 SsVyPVgNfxcP2nTDhhYQDC8UK2cD1KUV2B1cmcjFZC3Xum+nIYON7h1FX5DkohyhT72fK
	 GbAPjpWWwJe+HscApfaXtcPAiY6SJP+9cgqG8CqqLkFFkFf0nf+kHmFKwlN2GVG8Apg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htoDwIa6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF1E606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 22:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htoDwIa6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7694A1F000D9;
	Fri, 18 Dec 2026 22:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631707;
	bh=NpNtUjp9i2SPpEFSqXOxdH+2E6NdhWttWhynN1qR+0k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=htoDwIa6e21CZicIuzkF8GaheDmaF1B8MyZ0otmPLH5mRKCyqQytl7GJ4g3XlZHs8
	 L2Ot8WxCRanCNj+CWCE4bb4EvL5F8XrpVYC9gLOsbF0EQ/RpvA/5ueTgxQCguUQ1YI
	 KfgG5HtuLuEiHZcSI/Y5mtXw8WKgIQZJDGLdyJVMnIxETSbr3/0HjMNCugruQDEH08
	 +Y/IYScnmMbsZ88ZbIigpRNpVnANXBa2e/l722YwkvTlDjUC9ryE2r4GPC9CA0fcsL
	 JuZRvbcYNhscEq6qU5naW2ue6Oqx9AdQGTSj5ss04hiJC4m2yhmGbWPLyDrKAl7NyY
	 iHUynNQaurLPA==
Date: Fri, 18 Dec 2026 23:08:24 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ld.so.conf.5
Message-ID: <ayWu0g2ysBfmphLT@devuan>
References: <awric3lbASx3Z_OO@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="ryatwqkui3netbfx"
Content-Disposition: inline
In-Reply-To: <awric3lbASx3Z_OO@meinfjell.helgefjelltest.de>


--ryatwqkui3netbfx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ld.so.conf.5
Message-ID: <ayWu0g2ysBfmphLT@devuan>
References: <awric3lbASx3Z_OO@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awric3lbASx3Z_OO@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:23+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:     B</etc/ld.so.conf> =E2=86=92 I</etc/ld.so.conf>

Fixed; thanks!

>=20
> msgid "B</etc/ld.so.conf>\n"
>=20

--=20
<https://www.alejandro-colomar.es>

--ryatwqkui3netbfx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslrtgACgkQ64mZXMKQ
wqklexAAsBXWb7RQbuRw5xweC4QPC1Da9cnhvqWShRRUj+vhRkjKiZYru+AVqqEL
iDvaSp4ITA8U4AyFGiXHQkXXAxPzXngBiWs3npYk5GCZ2rsy9bujDijmAXRa8qmm
eOyM8G5MT6p/N2SVFEaHSbG8Bj7J/DMMN9XYaxDA5N1uCum5oVj/rRo8qHevArVS
iOqSE/wF9fustBg3azpD9lXA04IckyLFbDNWrsNUem0jktrj4W9mNgE/fiYOiVqa
V3sdDmnNBr724/iDYsamR7d7q+AwwDb7kSFDmayeXzOHnUAbGP84um8otxAXw+qL
NPBEEUc7Rvj/gUdb7UfgpSbzHUwnzZQUpGdHIJmQ/SSKDIkEzPyk8XovxgXWLwvO
mmhnTFGLEaMrSeyfGdP9srWzRmwytW+DWYVKPKR5jcFUknxGpE7nJbl4biBC/0ei
b87S19qeSSRWY0zbjFN+GNs/36W9tEoneO5JKESRqg/0n+F0h3ow/NAIC/JGo1lz
xcbJvTQz0i4AbO60NcClQIrRrBO47mPWFfqadhJkxTwtUiyYZ1YFTm27tbyQ9A6Z
pBMlM9YtVchpaTpvDFueNVELIHIZexAPlB1GzZp3pJZsMyrc2vJzLhO/AOAHJf66
3i25ucbfLMsklRfdSecwoa5ozYBNvm/Tk61O09cpxmDPYyBbi3w=
=+j4y
-----END PGP SIGNATURE-----

--ryatwqkui3netbfx--
