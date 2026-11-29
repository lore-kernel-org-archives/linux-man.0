Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951051;
	b=HI3rUMnySgdwW9DbQbSKdLElnpsxWIZz/smrWS2a/hMFjFHqJDJEsyHbXUt3R8OcIzy/
	 G2mslBRU5JEhzcrBUPY+HvHw9GuRqMPLdU76XyfuG2imKoXsrg5cxGBmI285ica4wApg0
	 K4kcIzYMU0uqncyvqagbFa1mbf77AUZ/SznIkPhC/C2RXkw/e0wc1Iq8mvQ1MCt+0UtTr
	 +qGc7/VC5pMKXEuKj1Mbu6J/WP3doLnddBffTNqiLZRTnGe/O5P9PDBZKPv3RiGPr3hYc
	 7g7oJ3giYnV6Ysp+3hcBZkmUHZz9oOmqKHhDe6rMzM0ImToydifAYG2w9iAh5J/PpYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951051;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AJtqHqaOm5akm4nxENIDokz4ROdhb7QSR5GYuOL6UE8=;
	b=SaRGXhRgUuwS4cQBoFZrzeR5+82GnIoB1pjRKDvfsZbyvhXK9rfq13EfPDVosXkxsDBd
	 /5C7hJKPYUVh6YmZ4k2CrwNsxiT/CAR2rhSyfMj1YV1DLhlge0oQAKE/hC4bv7h+TsbA2
	 cYCakG4jx4GPYJSg7knf09NvjIcq1Cc6hBwG1nmCj9Em5MIq8chOdsGb1AmAJPvOuMHPp
	 pRGW/x6oc1j3EvJsBWr9J8s9VRuHURTICOFCWkqd/HGw/Tdtr18NEcbJfv/rGxtir50Sl
	 TRLgE532ghZMEIUEQjUJbP9SS1xJbJoCsqOpSbQ89bbNxFmbOCImNyaiyELmO8AOlgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Km/1MXAD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C4F606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Km/1MXAD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FF0E1F00896;
	Sun, 29 Nov 2026 11:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795951050;
	bh=AJtqHqaOm5akm4nxENIDokz4ROdhb7QSR5GYuOL6UE8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Km/1MXADlBEQRusju8SVwvyU38cqGrF2j0vvLZ5v2IxBrdxqLrCi+fd9XsPC73tLK
	 1m23OK9NZLbybS59ZoZq0HgLkmEf+c7Hkvqfod3LlL7oUFCqgIkT5cNS9JbLZhOpn1
	 0Zdu0SwJX+US3Kh78QUBTTDtCgR0lAP7og0k6OaWG/hLV6MKA6yiBHzcT1ObZayAnr
	 dZZhukYAoiHnO4JM5qkjTMG4RKEXs0JpgoOVZxd0K7ljH3a+IhTKXkvC/C7XznrmbO
	 4kTWYzO5XHCZ5w7KKgicq9llffIYEu3GEKfP3n0ZVnvRxoQeOlUvZuHqPRasfKQhoR
	 oiEBEeTqw+80w==
Date: Sun, 29 Nov 2026 12:17:27 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page capget.2
Message-ID: <awwJtNlUzP33FlHI@devuan>
References: <awriebmxsxBqum5R@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="2lsnkrr5rxdctimc"
Content-Disposition: inline
In-Reply-To: <awriebmxsxBqum5R@meinfjell.helgefjelltest.de>


--2lsnkrr5rxdctimc
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page capget.2
Message-ID: <awwJtNlUzP33FlHI@devuan>
References: <awriebmxsxBqum5R@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awriebmxsxBqum5R@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:29+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    http =E2=86=92 https
>=20
> "E<.UR http:\\://git.kernel.org/cgit\\:/linux\\:/kernel\\:/git\\:/morgan\=
\:"
> "\\:/libcap.git> E<.UE>"

Improved; thanks!


Cheers,
Alex

--=20
<https://www.alejandro-colomar.es>

--2lsnkrr5rxdctimc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMCccACgkQ64mZXMKQ
wqm55Q//fZrJC6l1Skd0AWZgdbkp6su0ksuAkIQIl4AjdUpw80D5WFC25exMdjSm
OvzAG1UMnz+Y613X3NOt5sJlcBMVsXTld1QuRXFo1yUkjEc5lnIz4d/DhXRXMBGp
jE4X5kQTVp9eVbOWlsZkAp9g70pCBba6Qq++sahlbTwFPcrbB/RWoRBu/gBfh0nE
1bfs184wdWEHxVJBiExnPnYIa5+yq1JrGkI5UC+AUKU32NxWdpz+j5LsIJ1Vp0ZL
33uZVQNfJIey6bje/Ga+afZqCpY5eALQk9xmWgxf8cX/t2CMLUHI0aYxUSQ1GVj6
359SqvWkMAxwagm7Eofm96BvPIXwJswzu+4RlvWb5uPA6EaPb7pWhi5mOVQHS10U
uWg55HKUuYXht22LS/I5kii0BEdcjr+lmFPiqkPNMCFUy73F9O7QsijwHIhTnxKE
eFLMt6yny7PIlO8ENBxs57Zfyqw1Le0bRqRGHbViuAtPF2jpoBj7Z6Xf8u/z0Rwl
yMcXZLs+2zvuvnCwbYLDMufsWQy1m6H9jR3P1IYG9pIZjzjL2cmkpiJv5CkeJT57
6/yto0ccSWDG0j60x7IdZ2J+EWlKFvyeU032R8kL7kgW9wDvuX5nW0h+IxIeWgKm
JQGGtr6isk84jZS5JXSgN1uuFSH/y9QacX0P4YHScNwYXL6R5Z0=
=pVCB
-----END PGP SIGNATURE-----

--2lsnkrr5rxdctimc--
