Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470340;
	b=QHXXoCRuvFahR78HhqeAm9MOgAUduNKw30Si/tAsfKvWaYjr+3B61TamJ8u08gy6yWEY
	 mDnkpZ7Ft+o2QaojisfLnLC1LVkQZLlce/0XwuIiuGw9rjR95NzPI69rJkOugyKjn+7P/
	 w+M2pAYR+orZg6lg3ZCZQgT56PAmTYVE4KVyMtc0f12qJaC+BX1Y9GfRoiZ8M69E5rNuG
	 +/76pk1kX4RhozLUls+6/PV9xJgUkts4SHpo23KlyRwRzmy+RMfEd5Q98AIJrQVFGcPau
	 qgMek7oMZY4tZPF06iHuAY2nUsgKHnYyuwuNmLfxMgjeGSa52CxF5w8NkBqRwvJPjXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470340;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MsGCGZT+dEOEvuFY+8+AwTif6sJ56l07mK6d0XHpd7U=;
	b=BeVEv/7k9fEkIe1Kcf2lZmOQreG97k46sevd4lMFEi0fWs3Y2NwQb3GIoh6ZmqYGzByc
	 Rft/pznZGXeoCSVC8B1uT/lF/C7x/0bOticwrJ/54WfZ602NCwyalmbbya+elDjuDrTpf
	 QHM0V0EdSKaiRpMkGdCm8g6T2Wbf6ycSSt841vHDoSVBmLhxxr8nZ93xNtOAejnnpyThX
	 lz25QF4phoiBsBufY+shMX3piStZk5CM5/a6QGiVE+q1ll0nDad1fXT6alB8ej3piOMIE
	 3b6lnrrtZUw4N31nDiM5oaZU8JoLmAZLAisbEapw7nwPa9eGZN4WEkpGyPILc8BMnfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/POU3+T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4CB606A324
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 01:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/POU3+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C92301F00936;
	Thu, 17 Dec 2026 01:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797470339;
	bh=MsGCGZT+dEOEvuFY+8+AwTif6sJ56l07mK6d0XHpd7U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e/POU3+TQAfHi3SkNf8F93ebzqASlaxvNRxmUlPDoIvjRuwoiQDn4qKcW4nQRZVTq
	 8duQoCRi2twtoYDXX/M+c3UqrI8BstOC+lnachRAt6KxpRBZ/WbRcSbWDVAYuIwIhm
	 LutgzU4EG/ZGFsdwfHF4EV6TjjtJBw5q+6g9yko+7bhiyrTeaAcIU9jQGB7lLriYS6
	 JiH8G+MN8QFZ+qDA2qL21f/S3n2quBLzORJnydvhNK7lpCh1iIkReseIl/PMuHgNTc
	 lDhBPez6X2Wb02trQJlQoaEWfuL1Z/lVmIYabeJLTgQ0aKB50USvi7CtNdADqy63S+
	 ocypwR5mkB9vg==
Date: Thu, 17 Dec 2026 02:18:56 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page pthread_yield.3
Message-ID: <ayM4eeZc_hffEj8X@devuan>
References: <awrid6KA4ouMysC1@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="qt7q34j2anyzbdpp"
Content-Disposition: inline
In-Reply-To: <awrid6KA4ouMysC1@meinfjell.helgefjelltest.de>


--qt7q34j2anyzbdpp
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page pthread_yield.3
Message-ID: <ayM4eeZc_hffEj8X@devuan>
References: <awrid6KA4ouMysC1@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrid6KA4ouMysC1@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:27+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    Missing full stop

Fixed; thanks!

>=20
> "B<pthread_yield>()  causes the calling thread to relinquish the CPU.  Th=
e "
> "thread is placed at the end of the run queue for its static priority and=
 "
> "another thread is scheduled to run.  For further details, see "
> "B<sched_yield>(2)"
>=20

--=20
<https://www.alejandro-colomar.es>

--qt7q34j2anyzbdpp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjOIAACgkQ64mZXMKQ
wqlUag/9GVBQbivc0U8Y2LUy840At+0hK1Al5K7NPaLhfakgTEMrAqO/AOoBeNhH
iuEJ/c2JyARV2wPtPxUklNmMdiwVaxkzhTbtt8XHSeRjrk68r08pp79eTpzjN1vg
cPW4Qx29m6IOQa23D+lxRHyFc6HFhrsdWxPTvqPpCITp6cmr84zcSJhKMKFRs/4C
yaxf0RcFaxk++oX1lViL40fBiTQPvGuVvFvBX7oik7vnFRclq4mElKOiihb8O+9J
WR9q8X0B/rcRJuyS7nPkVNkrsn5SrJlZFOF7R8zhUboX7tSgTggEigwPenSrUFAU
0MgEPgEDhDBo4+UZdCM4CieKs+WW54g0oNar4LsEv/CdAh//2SWgiDXtR7pGR+gi
A8bD34bggPftFP31O6eO6gE19SLFWsCicaGEP2SeovTBZAO42oKZDGXExqfvZ0Pt
VIlS6x9+Pw1640MuPRDYlMs2J0poUcRiK0PiD+cRYapgghK1QWN8o3AAntf40GQD
pJMxcU1BI3VJ2daB38gKMvEW7MFuUhUkE0yAWP15a7pazhbiSTi3Cn9wNOCz9JQn
/HYkcp0Bnh3SS9WlMThufNkktbDcPuQ5aim+8KlkGjVJbZp0Azas9xUjk90C+G9R
3iHADnpwZA1CmkWguno6Shlb4TWrQw8MN6Jh/vq4innlzjEzJ6k=
=+MaG
-----END PGP SIGNATURE-----

--qt7q34j2anyzbdpp--
