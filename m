Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711728;
	b=tgTaGF68pX8My6Fw+xSJoSkPvXKrFr6spg5G0Ouv3qZ9UcucTuuEkHH3GPARHNwNp//f
	 DiV+E3Ae8wmOSMB6Lf7NMcWIvP0wwXAatN14ORe/S8R9Qhap+KApEYvv/1FX3dhIps+yQ
	 qVTixAlFMnpZH71YUf0vZwknNBr6qI8UXCZsOGL8XROeJlGs6x9/aOP8chFcsSD9FfzLL
	 ja/cU2pfwUagZPHnhKMaEk53PyimD4idJxI+mok93T9AUJtQm9wqBQHOO6wA/l0cC7Z1T
	 8SEHRuOvaCP1DmDtG5xiBjbBv+VWoYeZAyYhWqtHZ7JnTmsxD8aPXwESXhRmMcNIxWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711728;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CClHoPRUb4K0YXkH92CWETV2SU0LTsvAdJEuGfiPLlI=;
	b=P+3WztttspxgmEWBU1RCvzuX9yGgRA5QCzKB6jQcPIENufFyLLvOCae4FTkyxgaP/Aw7
	 39Y3aUJC0QGrTd+hvGCkp8ruhSz29zqJV0uyJpECCgckknF1vYdeNpuOjh0/+XKPZBUV3
	 oEWhx8W3EGnM/Bm2pFWs4wBLCp1/LJZ+9fdtmGKy7x43N19221GmelZjyNMhyRbzmka08
	 I1O/SfHySd93cx2StfinA/JelkDIbwxNqiDFpaNWdsJb1nTRvRVPAMRneOuV/EkYU8Uff
	 1IfIExfhz/WSRNjaexbezf2P0k2d7caC9Chc1u9M3mNWFpYJN4aszMtS9b39Yu0YS4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN3Ayx8o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225B5606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN3Ayx8o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B195D1F000D9;
	Sat, 19 Dec 2026 20:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711727;
	bh=CClHoPRUb4K0YXkH92CWETV2SU0LTsvAdJEuGfiPLlI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eN3Ayx8oNduSx2oZThD0Y83tSlgH+XjWLK+Nqkf3OZFhPSV3Fz7vx3sErLBw6ivXy
	 q4/YhgjuThh9vA4wRFCLY1iaZ8/h7RfA7UhRh1f+nPMyi24OcWAt7Vlh4kOR33kuYQ
	 +3924PuxcyqC8lUFOOV8ynM3PzilFF0b/a+Yof2bpRWbHnml53TyKBbXiYeUXlx9WT
	 V9Bjtj2dTxicB7fcn7inFc5ONKarllhGn73hyZUs7bkT5iTeCYjUfvMGcyJ6Pr40zt
	 rD/n5VuDl8AdNqHQaw6ThvpHtBTMlUnZNDF0jowXkMkNyQNtUBpxe01vsI9V8F0sVB
	 PtO09j6nEncgw==
Date: Sat, 19 Dec 2026 21:22:04 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page fmod.3
Message-ID: <aybnVAKC9nCspu12@devuan>
References: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="5i4rksqrrrpbsn3m"
Content-Disposition: inline
In-Reply-To: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>


--5i4rksqrrrpbsn3m
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page fmod.3
Message-ID: <aybnVAKC9nCspu12@devuan>
References: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:21+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    I<x\\ -\\ n*y> =E2=86=92 I<x>\\ -\\ I<n>*I<y>
>=20
> "On success, these functions return the value I<x\\ -\\ n*y>, for some "
> "integer I<n>, such that the returned value has the same sign as I<x> and=
 a "
> "magnitude less than the magnitude of I<y>."

Inlined code goes fully in italics.


Cheers,
Alex

--=20
<https://www.alejandro-colomar.es>

--5i4rksqrrrpbsn3m
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm52sACgkQ64mZXMKQ
wqkdaBAAhAeqljU3hCw75xYDf8w0aGE8uhXOVN6lEFvY7E4zpBui9OIGZNM2HsZt
jp2b4+9j5jzHdTqinJE/j+1TbrSDkwpb/78A8g0KA+MU8XoLqrlvfh2GxEggjjA5
3isZpeIPNrhsHfpn7CIctN0vgVUftoFV/AOGUG3p3pO6in/7eBeWg7P81iAmivdx
67yCGGkmJ+oDH5vl9SOGofW9YkUzEbosTmHnsrs2vwr4IDaepFjdnvewvrm+c1Wx
RCfwaA4o7kety5Kdov8kqtSOWYLz7QhEltOtV/3wEvUoHRQkp8CoOeSOJ77pUr9k
L/dinxmcIBb6BtBxScVtQTMQX3TgWaHuUxSrj0+b9f41mXJUXYQl9FTXyi/jfUvw
nn4FpKcBuy7MQdSubS4oMbYJ23luYq0ewniq5hH7iC8CRtmrIAyvUgaTOTaHp6uT
BRNX4+/cMGx/lbE3lSgBDsRf7gOG2T2MFSs9EOUwobpj2yLivk1/q4ABNoAs+YJ3
ypofWHsvXVsx3hgGzrPI3tUuxzG9OXqhWrzFccVWo0FjYXPzBgWqxpZPhRFP+JkB
lCqxUWJJTytWWv6spnUNRCaMLWjGg4s0/uMDkr7pe4KeOD+axVsVruf4782KcujT
hSL+PHjBvcruEa+NWyD7F+PTtU7P9HVa+JiIA5/3yGeb/r6MxA0=
=yAWD
-----END PGP SIGNATURE-----

--5i4rksqrrrpbsn3m--
