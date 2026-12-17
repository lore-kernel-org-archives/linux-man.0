Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470609;
	b=yeWqE2WwJDyparKcLkZoPzECt0ZkfRY6s5poUdphDHrGG12SFZJpmYcAdreuasE0Hc+p
	 AyWHdxhwOTDi+5OTqrkeirfuokoVxU5xCGCgTkxn0Q8CzBuORgRZPTLnhBA/sLtW/nEJ+
	 mf/an78J+MnyBpUUmTO+gFsd2CGsppGZ5yUuutkuPKrajIs3jDTRTSuwBolFV7ugoUd0i
	 je+J8monOz5PHXoU9+DMMkiSt+MLK0XS9yXdQ2b0WFCczQZ2KC4Zr8UvSHXSpT/EeUQS8
	 tzHmJ1+WLqKPHeC+bsR7zFz1ugBnCiQUxvz7y38BVr0VTybtyd0ybSU2HbAvIfvxCiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470609;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=crNLb9EYBK1C9Cg2VReU1fRlkFlBN++n6K+u6WFgTrg=;
	b=iFe7VuZPFyUY+Vncddqu0tc2RLucbU+axrv1el+xk6v5aHo+CxnEzdK9oNBoS8kpF3lt
	 5mGs+RKD0RGCsUD1qUw/AXxgi1yTeufQb1rVHMzVAGQvcndnZAPRYkXG+OCPqDfHImgae
	 ZzYypMENeJ3qJkUlgTT/6wSx1NR0hhPu9kM4eaYXfzs13a240ZxCgfQ4cT+fiMa3Xa7p4
	 +tzybPets7EgjZTzGBmjWqRhBLXi6Xc3bEXc/G2RXsPdMNkZF4aPYyjMJNMlrihLow9or
	 XSEC5PyOkg8kfYsHPHYqz0Vbq3W/xprWbjWuxs4XhT74sRQUfkWQY8GBBmLqDnktgaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1K79G0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E6F606A333
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 01:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G1K79G0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE7A1F00936;
	Thu, 17 Dec 2026 01:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797470608;
	bh=crNLb9EYBK1C9Cg2VReU1fRlkFlBN++n6K+u6WFgTrg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G1K79G0AxJ97Q++PpudtxKFyR8xFO6jCoe8E4AK7RHgc+MoIdTIJwgmySQSvUP2oA
	 WztGLA3KtTlzcuzWPpxFfSkkkKUZmzG48UOOU/0fYn3E05DGAOJ5liXBUgh7NbtIVN
	 nNSoNYY++VKMQR8krldRZYRKHxHiSBq0OVxA94Sxaa7gI/6iBLNm6iS5/+h7DJFQXE
	 H/g6ITJ47XLJQ1xGMiNgO4a5VCvnATzpvNoZ4hs8nCiFjbapxeCBMfqyHRMV5y8htk
	 C/GbkZhPG4LNmK8iE2YZfWVehPpl8xvCUkxebml9iyNusKlCCCcNCLO0xHMW/eOPjd
	 574ei+SdxLD6Q==
Date: Thu, 17 Dec 2026 02:23:25 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <ayM5VGUjcPXVj6lx@devuan>
References: <awrid2xFi8bP0s-Q@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="x4vs6jiwvews2dpc"
Content-Disposition: inline
In-Reply-To: <awrid2xFi8bP0s-Q@meinfjell.helgefjelltest.de>


--x4vs6jiwvews2dpc
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page standards.7
Message-ID: <ayM5VGUjcPXVj6lx@devuan>
References: <awrid2xFi8bP0s-Q@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrid2xFi8bP0s-Q@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:27+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    For the first URL: The requested URL was not found on this serv=
er.

Same issue as with other URLs of the Open Group.  They seem to have been
breaking links recently.  Let's keep them all for some time, until
better links are found.


Cheers,
Alex

>=20
> "Work on the next revision of POSIX.1/SUS was completed and ratified in "
> "2008.  The standard is available online at E<.UR http:\\://www.unix.org\=
\:/"
> "version4/> E<.UE ,> and also E<.UR https:\\://pubs.opengroup.org/"
> "\\:onlinepubs/\\:9699919799.2008edition/> here E<.UE .>"
>=20

--=20
<https://www.alejandro-colomar.es>

--x4vs6jiwvews2dpc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjOY0ACgkQ64mZXMKQ
wqkQUw//aG2KhJWczuhSeoO+T7Wx2yQk80ipLE144deHFreOM729Uy3d19i0kMVn
ajuKtFMRGpHFv8XaEzaH71x1+CmyHTHdC/CntHgRGguL40YScw/QVPJtt9nU2w1J
bZLZmll8/cxofH1Pl8WeXzSnhEY+GsLbEcZORcgtxEwBYz5II3YoKIKOIlohfILq
+33FqHpdHpZf4I25nHJ0i1kWksgZhT4M9lAUKsnZsv9djfQn6/D4D4+QNXYJ5QFc
Ics9WFIwiCvnxhrwQq8AaZY3qJ/TIzyxHwbCA4aU6NrM3PW0YnxEq8NzJLMdxyk1
MjFBt5PTM4rpV/87k50Omk2xVwOUR4gYskXXNlioEfNjYNtzhGaJspex16NLKYvk
3daGNSr/bv3H1lHopm9kRxF2scBOXiq255xiB02YSaWytGKxSaykwQnTt8FY33lc
2qius+DVYmXE05WE46RADShTjxoyd5QsA8lljEfyKUCaEtgq9cLRuMumOIgLP05u
rsia4vWqQqMXnxgTdHRvJI3WHhIe29Z6jgF47e+PtoS05P6kh8VeqnecG6VuPazj
vsrqWeet6mKKsntweKLDNR6RDvAhpbvVczUmYIB1qhslGP7RP5Ki+PpnA8mGbAKv
nVvBpfAZceKs2jNhZozgAceHVOJ5RuPWXLgutI7EB9iYty0+wOc=
=j870
-----END PGP SIGNATURE-----

--x4vs6jiwvews2dpc--
