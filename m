Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632146;
	b=h1rQyq+S9Mm0yuDJrdWu//+x6PEm+suXqtQMkB0wHJHP3PZDPJftwr1Y8gIgERRWvL8v
	 1SUT8WB1jYNz/odTF6sd6nu0R37hsy3wzfG4phuk3s8dZ7jKLxA4KLulaD6NQ7y5NMdUB
	 JfpK2SuwsBbLFBZawimYYKP9u7AUmOtzpQhCPDDPg77lM9ddjRv7WDyk1ZF3PhtPJjZyE
	 OLAiiu+14rKL1ijju8H4O+QP1/E9XU2BVDRnNpPfd83PKOnSAPSEQNRkqmVtydnYh+NOP
	 IE8Nuc9JDuBhu0Uno83UAxbNlc2iFv4N778+9KqCW0BcQjIx4sPy95kiCR0NsJfO47A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632146;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gGj5sjFPRcAVinPpDq7mDD4LZVe9wsltWiymMQ7tPGA=;
	b=PEuU2iXGoyrSA2CF3JgLXBBoQLU9Oef8W5aMZrqmWwZ5Cmu7fb90+SHyLzMsuLc2Z1mv
	 5MCMsHQkfAaVHdKCuwYyrU1GC6lQIZ/Nb1mqVfWOB1PLfz/RSgYN04u8T2A7lVmR6QQqc
	 V1deG6ueTf+ZfFGOJgjBzMar/4iG1wMnctBDxfZhQhNDYMoZVkj7hzeenl8AsqMzHOYhJ
	 Y+zQo/q3bkCNETxDy47ZjISmrYcKqTozFQgbgSsBCRUHGiRcl9E+XQhxmbUQu1hWGc+dz
	 e93gV4kST+GXluLmWMpbZjDdKhBbMoA+HxTAk7cwWuZL2kv2z42EiWh3E8LnDPKMTtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRrzWW3X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E520C606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 22:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRrzWW3X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DDD1F000D9;
	Fri, 18 Dec 2026 22:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797632145;
	bh=gGj5sjFPRcAVinPpDq7mDD4LZVe9wsltWiymMQ7tPGA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GRrzWW3XZAuzKQDPtQyodGH33NbtKz4BiyzkGu/5M/YnB/KusYQ8Xotl1PpJVB9Ej
	 pUK597skftlUbJs/P2Ii00fHAOH0ZR9WKkoJLaUL6ZpDm3AHIgD/YTewAfXCOTN/BO
	 xPftTtMGV0iIlIRLV0C1yhqa9aSUEUOB2qvawdEq6Nx9kKBPUqKnW1Q/OVpBcGc+Dc
	 musK/BXWV8X8rM7Ni4JV47R6Vv2h4wZYlONWNar1Akl5Fmgn2rYCUjtfCjFEE6n9la
	 D7fIKRLfXv5E3eiDrDaNFIsjs2J9gPA37ejGdS7YJBefcom+lE1Hq3RzSWoFpHq1kq
	 tZaHhPHfJVCfg==
Date: Fri, 18 Dec 2026 23:15:42 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page mount.2
Message-ID: <ayWwgJ6E4nP9B61m@devuan>
References: <awriczs9xWnf0hst@meinfjell.helgefjelltest.de>
 <ayWwPfMYov5jNj8y@devuan>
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
	protocol="application/pgp-signature"; boundary="mmwastizv4j5apwx"
Content-Disposition: inline
In-Reply-To: <ayWwPfMYov5jNj8y@devuan>


--mmwastizv4j5apwx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page mount.2
Message-ID: <ayWwgJ6E4nP9B61m@devuan>
References: <awriczs9xWnf0hst@meinfjell.helgefjelltest.de>
 <ayWwPfMYov5jNj8y@devuan>
MIME-Version: 1.0
In-Reply-To: <ayWwPfMYov5jNj8y@devuan>

> Date: 2026-12-18 23:15:03+0100
> From: Alejandro Colomar <alx+linux-man@kernel.org>
>
> Hi Helge,
>=20
> > Date: 2026-11-28 14:17:23+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    that this limit =E2=86=92 Note that this limit
>=20
> I prefer just 'that' =3D> 'That'.  'Note' is superfluous.

Actually: 'that this' =3D> 'This'.

>=20
>=20
> Cheers,
> Alex
>=20
> >=20
> > "Number of mounts will exceed the limit after this syscall in some moun=
t "
> > "namespaces.  This limit is controlled by I</proc/sys/fs/mount-max>, se=
e "
> > "B<proc_sys_fs>(5)  for details of this limit.  that this limit applies=
 both "
> > "to the mount namespace where the mount operation occurs and to any mou=
nt "
> > "namespaces to which the mount will propagate.  See B<mount_namespaces>=
(7)  "
> > "for details of mount namespaces and mount propagation."
> >=20
>=20
> --=20
> <https://www.alejandro-colomar.es>



--=20
<https://www.alejandro-colomar.es>

--mmwastizv4j5apwx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslsI4ACgkQ64mZXMKQ
wqlfXBAAhAiNML+n18LhC0XBllAimky2PrlwJpSMtjLAKBCQBZ0DGghuoNT4Sbkb
IiChy0lSeoIcunR008x3HM+MOwkZHxaWmqIvc2dIptyNaog0plAuoRuwQd8B+y47
841BAE/Jbv9BAsbBFGieViUZPifQpNwU+W8F3FcNb5xP4pnTbtJKjAbzu8w+tZHt
0zWHKWpkTpsoGNYykEdbYVexT1PLfXI6y6zKQpPFzijlrWHj5KwC2Rp8I9MLNphm
HyusEL61BbhBxQJpQfzj+fqpJe1nPKXFHgw5GnspOXGTuG0gWDGpJwioJVz5DJf4
AQPCV6hesGcRciYqB7sFXbEY+x90tje16DIK+2LFKqL+R+qwx0Wb+sYE0je3/RT9
bK1e9su7myrDbg9rbmHM5BvZQxHAdy4Z8k3RAdK4iIK+BRfQaDORdt4K8LZB+D3p
/olTSGzxNZbOYcDGYyZb61aGUoxeE86kLpKChm67M048iS7dq9j3OhL7IeRaDuPo
aFhlRQST0TWLp2iXajNyxqj8+ppzbLyXIiY4wChLm4hizoDy9fA3AKsukYq3wmz/
qYD05GykoyKHV9WkzhYlsI1wMoh43Aba5LV3IYKxa/H6JoPcSJK1t4gZ1M0M6NSD
xT7TROylUpeRF/pMYJEBx1orPpAWuCLjKUyw+igbe7QcY6Npbuc=
=GcWr
-----END PGP SIGNATURE-----

--mmwastizv4j5apwx--
