Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474634;
	b=uxzUDIpKAQfaBJKgjwx5ZWj0rk4ojNWHV2ZplxktRJibUwsmpQMGWApcLQi3om4E6oRs
	 R2LYe+80jlOKAR5yIAEzTdbh2qsSgkJuhLqbi6TbBFeIXCmUwHqzSyRngUvj4tc22I9q1
	 XXEUIo050cGe0UKEbmEbxfZeuiaY14EMpssSfdV5B/k93EvDdwknbuqJVSJFutRfJjfUo
	 iMPIKkFOJbOZAWb0n+ZuuIi7B6pxHAd+pcmV0o2lN79t1RD8LsoW5fFgFy1RTEOs6GtAe
	 3bC1BlTk3d2FcUfgc2oPahG4vYV8BFbw8TELUwUAcIotJtkIdGQw5pOw2uHkOBO3cQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474634;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5IByWe8Or5NZxYpzHBew75ghQikwVHz4lluhf+vxpoE=;
	b=aHBbBAAY+7Wqvj97eQzBIA/nGaKewVR5hMGXB6jMlC7Nrc4nMHGutysNdZBQBlOIG2K7
	 LCykrGwtrLUETE8ED37+v4mHM/xNv5b1Mw53nHbpCbLLGAC5WJK4Zpac119QEBKzcaHK2
	 42cjxDWOuooT5ZPpinlHxVYvz3fAM7mPZxQPcXyrrSkWvQdoxaaM26oDPiAWIl+gwhYT3
	 reXXg0U/RicgDcECSFz+aO9KKk2wTF8sJxTn5h6SdUnpF3qcJF2z5fFbYWA2pLOUmXPiq
	 irmv6BXVpCx7HJDHx07w3omNac8gqZ8B7rSW2BqBpsdRUJuSVTS3CqAg8pBN6DY9liA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsxgSzqP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB600606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsxgSzqP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C6071F00936;
	Thu, 17 Dec 2026 02:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474633;
	bh=5IByWe8Or5NZxYpzHBew75ghQikwVHz4lluhf+vxpoE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZsxgSzqPVs5WoAcEKi8d2Df6JtaNBqUWmewyUUgZdJGh/c/Htq+ST/4Vaaz3T0oNa
	 abwwXs/jDduj4W94fCUpRkd0rVBCTGFG0ZJrzKFusrczvW/vHOH7W0pA48Ab+NqW5t
	 72waMC/U/AU9mPub+QvRSmQhI9aknGPxKtuBl+rIAE3MdBS7PSpoidIIozn9FVMNgK
	 UhFxA7ZPOtERr6CAcfRCVpvTT2tjU/jhTjubpPu8FyeEjfe4z9HnJNIHjo93WejaFI
	 paoS28e7rkdlZ6NfT/LH7HGPavzsZr6wJQDgrWA/JG8xNkGiHhUbIRuj9WPzZK5C65
	 aFAi98KoU5tJA==
Date: Thu, 17 Dec 2026 03:30:30 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_DUMPABLE.2const
Message-ID: <ayNJP8J_UgJNwwA6@devuan>
References: <awriddiVbtj_o_Dw@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="kthrww7nzu77bukd"
Content-Disposition: inline
In-Reply-To: <awriddiVbtj_o_Dw@meinfjell.helgefjelltest.de>


--kthrww7nzu77bukd
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_DUMPABLE.2const
Message-ID: <ayNJP8J_UgJNwwA6@devuan>
References: <awriddiVbtj_o_Dw@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awriddiVbtj_o_Dw@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:25+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    In the prototype above, arg2 is not described?

Fixed; thanks!

>=20
> "I<arg2> is neither B<SUID_DUMP_DISABLE> nor B<SUID_DUMP_USER>."
>=20

--=20
<https://www.alejandro-colomar.es>

--kthrww7nzu77bukd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjSUYACgkQ64mZXMKQ
wqkIow/+MEyO+g/9+P9uD5OjANiMjnMTu+slG7vmAs/PpFTvu1ULcwBQu3/wNX0r
558MgNE6je8KeqpWz/H+/rw1XA1gqxGZtm3ZRlxMkHC7mZPzi40tEZWjvIpoz/E9
pphq8U7d5OPfHfUgAaEzpGg8Whgigf1sDzB7lTby1fOmkis8T/y1+s/yUCsI6acD
cVmxinYpduZzY5fL+gm3juZdPBlWc8f5bcHLHpscOyGrJoYanao4J6WVWxHX+gre
cT05uAMe5HgXGCdiRR3366xmRhAjK1YjBRfHkJ1KKULfEiN6biwsKbDAu7Gye0PV
CUIP4jntcXR6fmklvkeRvjVNE2HjkpNdWohnxIzHFNImZGEbXddSEfd3Pp7i8X6F
XzJgaLE6POiDZ2Q9l9OnNRBTJhOesg+8JizS/soft+juHHQSLuF0uGBZEx1XKZxn
VCaiLPA5FiLGTe8bWRBwUfYUb68e+lIYAdm1nJsTgyUBCHX6hKT8XZS/7S5eUZTA
KHzYpb/b0bno/HdCEond6PciucgF3LnEqB1/vx3038Xw65JtZ9KRVjKik11BmSDc
7wMPap9pTpbvc7jaj0MUVxTuKXvkY5iJJXnmw0CHUk1JsAbRKHsJvLdUgeH0KL/O
dzJT2DGJrJZPnJP67pFPd4NrYZxRDxbjjDvaNmoRYwtEIZQb8nM=
=y9Xw
-----END PGP SIGNATURE-----

--kthrww7nzu77bukd--
