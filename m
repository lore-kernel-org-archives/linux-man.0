Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713188;
	b=PkAs/rpxh/dgtOmARo8FBrt6jykroubdgby6GFx6dUy7ichuvsTtaKyuEw0Vk3ZjqOok
	 iQTHNAn84zoGley0fAroIHYGvAYH9QQrvA4C71ZnQbqevjPARrzWkMMELsYgLMa5Q8vje
	 PO4Dlys5CTVyOkUl+09C8SbFn9dZtBz9BGh5kxN414M42/aswmT3T5GT4IqSkC7G5aO3N
	 Yle9Z9MhwQAG0DLkN1FrGCtnwz4XX4ErIKfbrTItUkPbpvJiYCcY1Ud+hCDVpYyfUUhpE
	 hinkOoq7+k8fuyPsq3uaihOaJj8hDbFg+p4oswaqJYZpWJSABPkcncyHYYqc+8H82Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713188;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qb7C4RW+OfYl4lUB/u2gTdFCYHQ0yVwB2siKBzEhuqM=;
	b=mk/15WwD6nt2+OsvUpZAC0UvvXqQBpMCRwOOweMKHGofV3mrTNHrlAQhYOvyOVI8sNS1
	 7v23GF+VB/EgH4QAYrgspmgqSEyA4WRWAekvvEteECPhQia8ACN1+iUAffoc4RVU15iMM
	 3nh0JbVh4p85y2ChM2oTLE75DIyj8t1VkBXVmKQHwrRjcN0KEPA0TtvCX8Be/dLNou3F+
	 eXG8WmKKrQVFZ03VsCYpZoppOF7PChQt9e64iOjDEAnOIWgrPCCYrH5eHAl35bEFpRm9H
	 0YVyrCEYmc7VRX79b2WapWrscZQ3mizT0avC4M7HCM7T/AlRJ1U5zeg1jJv9swChQJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRbr1Z+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA86D606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRbr1Z+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58CA81F000D9;
	Sat, 19 Dec 2026 20:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713188;
	bh=qb7C4RW+OfYl4lUB/u2gTdFCYHQ0yVwB2siKBzEhuqM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cRbr1Z+W1cix/iFNWC/nuUcN8wGcwbK0thTlzzeiZxRkAcQfMB3+htwEGqtxRfkrI
	 45eJ6OfPjx4CcgrP2b+kxiCXz3lPi8/mqF2QRMqQrAWY2eNNdKDXJbSPj3Af+mWsxL
	 aGYuYjSpkJ22tToedA5w7SDM5k8VGmATouzBrJKKpSUlnUqxydSMNfbtm5UgXHOL0r
	 TyvM4T8IxgZmaOFMK7n9h7yHNer5APMgC0ImkI7JJf21ASzXVz5HkBz2dVBimyI1VN
	 jnl35eP7/7joePHwaL78FEqqZCc3DpVS9bekqZNKKknL13+J/VvA3oqaRjeI7AtDhn
	 sPh1bjzcPD5Yw==
Date: Sat, 19 Dec 2026 21:46:25 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ld.so.8
Message-ID: <aybtFT2Alcu3yiKk@devuan>
References: <awricqu4H39eAgV_@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="rtpquhqbg6xysspl"
Content-Disposition: inline
In-Reply-To: <awricqu4H39eAgV_@meinfjell.helgefjelltest.de>


--rtpquhqbg6xysspl
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ld.so.8
Message-ID: <aybtFT2Alcu3yiKk@devuan>
References: <awricqu4H39eAgV_@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricqu4H39eAgV_@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:22+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    --list-tunables should start with a new paragraph

Already fixed in
2bb523338d0a (2026-07-16; "man/man8/ld.so.8: ffix").


Cheers,
Alex

>=20
> "Print system diagnostic information in a machine-readable format, such a=
s "
> "some internal loader variables, the auxiliary vector (see B<getauxval>(3=
)), "
> "and the environment variables.  On some architectures, the command might=
 "
> "print additional information (like the cpu features used in GNU indirect=
 "
> "function selection on x86).  B<--list-tunables> (since glibc 2.33)  Prin=
t "
> "the names and values of all tunables, along with the minimum and maximum=
 "
> "allowed values."
>=20

--=20
<https://www.alejandro-colomar.es>

--rtpquhqbg6xysspl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm7SEACgkQ64mZXMKQ
wqlFmA/9Hc7J4kcImZX1vpvU62HIVQNk0Q2VfBsinV+DhfR1osn3me5Iqqp0lxAj
GeOh8QbBb2i3r/54t4tDWSHyuvCxiOoRNRKyJddC9U3OMsZevN+rUXoRV/7LtAy4
t/WsONhgju6dCgOxBy+0E3/UFRrSJoTeexoNd26prg/+yxm7WomMxxdjUdYCxoK4
Mn41cwnEdUDhk/aLHIb2j07LAw9lR0y6LRztu6dj3+jgapsZUrbYs9sIgPseleul
wCw8Qi5Lotx9TFb0TPjOfyca6kZCyGnUvycNk0jWJwhlGzveXyDCqGvUE3aR+eVy
UkmmlzomKchuopR2LhP+xxNAxNlp65FZuQnc1rQsF9m0o0Gs5905yaYmqPxNET1H
bPVlHKGmTutNSUbrz1bXcTdDjgnszTHTX80fKHHgGS4ewfM7awhP8Q8+cNpdy7fE
AIvXnbcZ49xj/tsrWXNVe5x8GWlaofBXwTGmBJmRuUl2MZThv2VZ+05oDN1cgsAT
+NTpVyzUwdEaDg2348jNYapc09cadDKEzyAG4l2XS/xMIr+pU3Wax6XVGtmw8MUK
c5BkoysIlhEJS+fZBecXw4NKjyZsq5gP9GWyiv9y89LBpMw42quZSEgPEH0XJoPu
EwgAiWDOOLxXSiVVZk1TewcVVfkg8Jkt3yS5c+NadneXNj864L0=
=rW9+
-----END PGP SIGNATURE-----

--rtpquhqbg6xysspl--
