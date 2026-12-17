Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475134;
	b=1DF2JGV2CSpi8hnE90dn7LsFJq9v9+JJdo9/9LE48x594Kt0dJOsa06r5nTp/RHwtjsz
	 A7FVpn/66e/rWmujWz4+B25kzNBh1IaES+/R2iX5v9D5yk3DkpG/ipByrc2PEEX40DS58
	 7Wx7zpQW1jnrXt0UjL9Sc/47cI0njJKpt6moZO0SYLOsTRFPi2EwlhYInPeMWbAQs3rDW
	 d4Pn8z1XHSgsl7dKcc51GS6waZXVCb8L0ZAHZJcBivrrFWWjJMjf5fM3cbEZw8JXSo/26
	 s3dE9BvCVUcrnJFmZorK2YptopJQMCY+ICEjbLvpqOZnYc10EHG+IyjCc22oBoU/S9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475134;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qoAv7tEKY/436uOHPYXxcqb06bZ6KPamPhFH3qM+c+U=;
	b=gbN8yKKN9dD4YaZFBOfgd8dUu4m0retEN2FNmAZmS27Oyx18dYEjtKRAd0HHyGT9IF43
	 IX2AZ/lEoJ0VHm006UJVD7l3hyzTPcnevyY1SxH9qbrUrgXSC+FPbimQCES1nJkrFiQLn
	 cHOfNHgfTxm4OD9YWcXd+GwvB4jpBC1P/qDT3xjUSD5q2Qz915s1b7M5CSM1k36pkU1pP
	 MZyR+ZWSY4eRy+SwvsuV4emfKHrSoRYr8rgCAfTFMyARZr7cpZyAa8C3u77lhlecwSdNO
	 vUzvM2BJIJv7KtUiZpbWPERdDVrF4/pVdaOiTHe4qSozWYi16s6Q/S1d4aTrLwqkvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu240Z1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D97C606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu240Z1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B891F00936;
	Thu, 17 Dec 2026 02:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475134;
	bh=qoAv7tEKY/436uOHPYXxcqb06bZ6KPamPhFH3qM+c+U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lu240Z1PZ8KbuPQfQemarcJykpfal5TKB/9jEhLDMGvvAAGi/GOPH1deYICEl53eP
	 JMk6kROklwv3MDUs0T/LDJbHUB29y+frPUX95hnEhv7Geti6r66VUnmw5tkrUtxaDH
	 xxRSpi/jzSMtJAqB0ehX7fVa1zoOXfb+4HnanvGyZDKAzGryMNUXyCfbxM6gdXd1HR
	 X7OaImcZkBIu+eJF6g3aQh1p7ohV07LOuP46RgSoiM7vj7Eg0nDAHnwuuAvDN+RoA/
	 5aIMNU76333LSt6a2K7zY53g4vGniTbIB/g6W4xb8GbyjnPgk/MkZIDxPf5AoNa2vY
	 ZZqXweizctALw==
Date: Thu, 17 Dec 2026 03:38:51 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayNLNDLds_k8SRu-@devuan>
References: <awridFv9hpLSXPmu@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="wwhg5m6blhtq3vmh"
Content-Disposition: inline
In-Reply-To: <awridFv9hpLSXPmu@meinfjell.helgefjelltest.de>


--wwhg5m6blhtq3vmh
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayNLNDLds_k8SRu-@devuan>
References: <awridFv9hpLSXPmu@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridFv9hpLSXPmu@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:24+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    register_printf_modifier() =E2=86=92 I<register_printf_modifier=
>()

Fixed; thanks!

>=20
> "register_printf_modifier()"
>=20

--=20
<https://www.alejandro-colomar.es>

--wwhg5m6blhtq3vmh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjSzoACgkQ64mZXMKQ
wqlR3Q/9Fr6RjSnb7P1dU/TcrzVB7yjKFurbLdVVS0j+ysL4aXPFXh8eM7wqbDU9
Wk8goZEBmBEN55+70TmciNYnSAQcuNUW3bZCZlMi/8WHA+vdgSar1RhkFcmXGScn
38f3ikpPHmLK1gy5XqBv+00yv1oMRWMKr1Z31+f15Vd08Y62I2KIVLiPCRcJqlMh
MC6cH6qFGp5GwI+gVh0Uy5II9dIdKPr+uEy/HojBkF8bqDvYjGmIBPvC/3deSh0S
C1ZLPpviSiSnA9hkCqkZXJvt2cEh5Ovx/cevqzqQ8LSu92G0IOPgislJQTcas5Y1
EYB2SkHPrPRYy/x4C1Apo/YjNEjRLLvKzbzGDK2uR/XhjI7GCnRK/a0HYpCNB3x+
jsZ21Wm3ejFDx5IIdoWaH/ID3a8oN7ow/1oR8UJBkyzAbEO6xpea3qXNCwLj+j9l
7YMFUMwMcx0WsJLBD+qxFdct+YbUYLswjy8U3//7ov0x//ubaX0yPR6GtHV70t7y
uYYQ+xS49aS5z7IP+8dIdeH5wBnjxmwrJOD1m4/vXfzWJuV457fxVTpNwYHKN+i9
/92nO+NvjYWLuw6jd4BLQvaif7r9VmI0PKxe44gj7prowIrBn2QPbp1Fdzq0SaYt
BPX7sWDfOf0zJ4Tv4uPTZqHABaeYXRbvpbuBiA42ay4N+YJ8vC0=
=viQM
-----END PGP SIGNATURE-----

--wwhg5m6blhtq3vmh--
