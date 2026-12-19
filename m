Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712897;
	b=SsseONGcq1cwHOH6TYH/yRyXjhYbOeo8LmVaAe4maKBJ1r+3ycD+f8amzo2zU/wcGDBd
	 GW8XhZ4/EgwpQUGHS3pGViIMTZdOngHgH03eQvV2+vlzDFZOWGWQHRtDPuEhAhv0NYeq0
	 HXxjTY8pOED1RUSeHCjGWKSvNy5FGV3gs9zvDac0n2Ri77WmzMXoXSu8KeUt14X7ZziTe
	 PZuo78WfZsbxunPg7QodyHnnlPCS3J2otmB5gzPMUdvTXD3wGE+oxgNBI+h6vftkYAtfp
	 rMrcC/w1bsviyFVNgcecD5NqVA58mbskfK1mZffyOZdUEf8//UNRrGQgUMVaAHjt+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rGNiNghRiVDbu6L1Chdrvz9FNF1V2tUO5AL+Wr6m9Fs=;
	b=dwl6l4XsJm1NZWmAMPxjOmNXytg8pX8aPkKEI12KcI9PgdpnBp3uiMNnn/3bWIZu+rt/
	 swTWWNjW+XPUz/bsztRrcJ9RHqmYhsprT2LyiPfYvhsHv5XHjuP4a+G63K5wLJDe0Py3W
	 n4mZyXgxkkAxNYs3AYgvIQp2shkbikVBH3Jf1D/YYmCCcqqLhXOq3WVj0lau85z2VQqwP
	 hwlNuZTwpF09JqSCVjHSjqMcYHk96dhqsPItwEHMya86evY/H138iLkRh92mgVFkcvxGn
	 ktQZJDqVDgN9vYEU+inMe7NdQhcO65GQNlOiIsMf4AyAM6l3lt6kfORxWCbu1RKS57w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqB4ppho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9691606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqB4ppho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C597C1F000D9;
	Sat, 19 Dec 2026 20:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712896;
	bh=rGNiNghRiVDbu6L1Chdrvz9FNF1V2tUO5AL+Wr6m9Fs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NqB4pphojFKUer8ToD/dZs6MB+bEgkFsrbLvjUGZvVrsc3JDcKwVAZVTfKtQIPocq
	 2Ta9sHYzTGJwQx8KoMhJ7RZeVhtjshKEKXDKoph2zOOFpGKgUB27cm0zgqAsl1+bi5
	 +NbCUtzIWKH7ryBkaxXy602jgaAAvkG5QUVVgVFK0sxuYZJ+HcNiHOD4bwbjL43Kxb
	 Gd/ZidHz3UpmBmW95vUow554XXlgEKJXptDk/+Ok4C45vqF5GBfFAMjypfeg0/mWhp
	 x22OaHAqKOmdjXIrIDnqb81mivBM8dSAw+28GuBTjQbL91ldIGR9W/QBWajfUvTqeA
	 tB+x/KcRX9gLQ==
Date: Sat, 19 Dec 2026 21:41:33 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page io_destroy.3
Message-ID: <aybr9zChTYuqXa-B@devuan>
References: <awricgGc2xtTqM0v@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="sbwssjwlsyyenaqg"
Content-Disposition: inline
In-Reply-To: <awricgGc2xtTqM0v@meinfjell.helgefjelltest.de>


--sbwssjwlsyyenaqg
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page io_destroy.3
Message-ID: <aybr9zChTYuqXa-B@devuan>
References: <awricgGc2xtTqM0v@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricgGc2xtTqM0v@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:22+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    In the synopsis the parameter is "ctx_idp", here the =E2=80=9Cp=
=E2=80=9C got missing.

Fixed; thanks!

>=20
> "The B<io_destroy>()  system call will attempt to cancel all outstanding "
> "asynchronous I/O operations against I<ctx_id>, will block on the complet=
ion "
> "of all operations that could not be canceled, and will destroy the I<ctx=
_id>."
>=20

--=20
<https://www.alejandro-colomar.es>

--sbwssjwlsyyenaqg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm6/0ACgkQ64mZXMKQ
wqm+1RAAusnwYP5FR1lTQGHA1xx1VXHVtBGVQtHCxrN4tel2gz8K71oGjf/zi7d6
UA66au4BMMJkFxXRzppBWqwE63K9wez2PUV7vcaB/WaAvQe5d9qwF3PlGMZGLepe
WMmHIcj+5/1eLFn7kwHAQOBff2xsQ2FMhsKmlAnbQ1iGdOZO+FrJv1iIPhwKVJ4S
riqUPmE4NhBtzWnMW+u8Dv49b/y+b0FqsrAz/7W+VL5lhd+T/VNbuwcZi1IXoK3n
qJjrk2PxyTfAXV0Y/6jk5oLGEzu6lYAMc+kNh5AptDyk/Ofe4iWI0oxTqCfOnibR
F6wf65KNN2C1ZmY8iP477IMLRK4dUbl8qtYJ8rvEXMQOfpr6VNQouWb4JuKlqwqi
Xr+c90HBXZLq61okP6wsDWVJkOzizboCAIUKcIE9H7k8N7WFdEk2wG6KDonRYbV9
Mt6mebz3KX70RfsrQ/g29cCZ5yIudBVxXDYhFlCTF0Fe4r/E3KC9QXgAvgDeL/q4
nP9+TobLG0lMEiCtEwogR0YwZNBuFs/DxOCVII77/mytlD5dkJBwQXHf5oxGFnCM
afNMrDmpDD0Hf/8J1RQW5PSR9clGG5a78v5Wq3vgAP++DOPG8AgxNnIp5bx4K7u6
6Ej77ko/mvuxQg7yzvq0+ez+g4xKwDMBk7OA7ow0sJioNSydMU8=
=HBdy
-----END PGP SIGNATURE-----

--sbwssjwlsyyenaqg--
