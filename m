Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467473;
	b=PrDVEe0LOOxTU4sxxNCliYiS9xo1HF5H/rSZlvQs+eA9uZAjR+1/lIX4BPgPbRywk996
	 l1nwsJZe7Bh2HZ/W1RKcEBoeF/vl3HA+F0AItY4V5ogyH5MXMrrQVr2p7AxnSGrS0Ntrl
	 BJJjzYd/VbKdSKMKQ+mx6+njaQTURg3Pun9ZXXds6bwtGazXZb7kiR+J+WH37pnQz1uAJ
	 fOP7pFaqyXU8DloaOdiqwMK8e6m1p28L+8JdaNh1TaxzrBghTL6ItLkXyjcO/ZumgKqub
	 VI/XOmA+Yw1v4vhYxBSErLpDhX7iReZV48TQTGv2HLAFwPgmy0Gvgf8BUXytyGb8AIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467473;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EAzBjohs+hPhuMmWAMK29Cj2amI5mEpcygK9R+VinMs=;
	b=aQtYTpqbtTQ0m4aVbMuyHqiQEmj9WK9Pz60gGKZ77dGMLwn4CBbMNfZ0BjazSO4Q+m26
	 so43idUwhMiPnpL9YbchenQ7mwtZfR0yfvB7gWMIArJpSS+KOHQiEz0SuCDlwPXOGZ/1S
	 WSbXvTgFpXm1LvzPHT3iIo2DA8JwxJAWS5pmPNWUC8dejVGNLjuMW+1R6lV3yvF/WITAw
	 fVwD7a+VwEQkQ4JuXibIAVQB65UhX7iRYkeToY1s6MWsiyZy7mHoLl9WEMBOJTBcPL6Hz
	 vKTGRBtu/eWxyKvFRl1fjg0TME2mzP8BHgogMo4uzurbE2HBKdmfbMY9fjZ+AQb/5/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F30S+5vE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59126606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 00:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F30S+5vE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8C61F00936;
	Thu, 17 Dec 2026 00:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467473;
	bh=EAzBjohs+hPhuMmWAMK29Cj2amI5mEpcygK9R+VinMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F30S+5vEO0SbT31lbTo5naHDo07YiEAPho+4O0sArGG92ljZ926zODa+8bEtRvHHs
	 NBHXsZHbSN1grvZLpyBKipijLTKDm7R1/A417l54qbOEGKhjiemCmR2fvNuoaVISfr
	 +LHy8ClXq6dz5nNiMJHKFhzGFU7CjrSYAfd/WECcCJE6YlceB2/gfzgSDMCyxQh4n9
	 0Kow4nVGfqTXyyy68lW7Y5JnvPBCBRiVQeorYm/TwhIhltML/awxduPXjKlxyU7beP
	 qDFCD3UHNOZcUiEPKUqqQe/vEfPJ++pLapfRPVPuFeDVrF2JoezLIxiCkdapDNkNjv
	 dHHWRDRrzTKBA==
Date: Thu, 17 Dec 2026 01:31:10 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: linux-man@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [PATCH v3 5/5] man/man7/unix.7: Remove mentions of "namespace"
 in the general sense
Message-ID: <ayMtQNamxjhN6a9n@devuan>
References: <20261120161202.27163-1-gnoack3000@gmail.com>
 <20261120161202.27163-6-gnoack3000@gmail.com>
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
	protocol="application/pgp-signature"; boundary="qznosjfxujutrop6"
Content-Disposition: inline
In-Reply-To: <20261120161202.27163-6-gnoack3000@gmail.com>


--qznosjfxujutrop6
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: linux-man@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [PATCH v3 5/5] man/man7/unix.7: Remove mentions of "namespace"
 in the general sense
Message-ID: <ayMtQNamxjhN6a9n@devuan>
References: <20261120161202.27163-1-gnoack3000@gmail.com>
 <20261120161202.27163-6-gnoack3000@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20261120161202.27163-6-gnoack3000@gmail.com>

> Date: 2026-11-20 17:12:02+0100
> From: G=C3=BCnther Noack <gnoack3000@gmail.com>
>
> In unix(7), the word "namespace" is often used in the general sense of
> the word, which becomes confusing now that the man page also discusses
> its interaction with the Linux namespace concept (see namespaces(7)).
>=20
> Remove the remaining uses of the word "namespace" in the places where
> it is not referring to Linux namespaces.
>=20
> Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

Patch applied; thanks!


Cheers,
Alex

> ---
>  man/man7/unix.7 | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>=20
> diff --git a/man/man7/unix.7 b/man/man7/unix.7
> index 0f014fcb1c40..f81611fa2523 100644
> --- a/man/man7/unix.7
> +++ b/man/man7/unix.7
> @@ -24,8 +24,8 @@ .SH DESCRIPTION
>  efficiently.
>  Traditionally, UNIX domain sockets can be either unnamed,
>  or bound to a filesystem pathname (marked as being of type socket).
> -Linux also supports an abstract namespace which is independent of the
> -filesystem.
> +Linux also supports an abstract socket addressing scheme,
> +which is independent of the filesystem.
>  .P
>  Valid socket types in the UNIX domain are:
>  .BR SOCK_STREAM ,
> @@ -135,7 +135,7 @@ .SS Address format
>  by the fact that
>  .I sun_path[0]
>  is a null byte (\[aq]\[rs]0\[aq]).
> -The socket's address in this namespace is given by the additional
> +The socket's address is given by the additional
>  bytes in
>  .I sun_path
>  that are covered by the specified length of the address structure.
> @@ -297,7 +297,7 @@ .SS Socket options
>  ancillary data.
>  .IP
>  When this option is set on a socket that is not bound to an address,
> -the socket is autobound to a unique name in the abstract namespace
> +the socket is autobound to a unique abstract socket name
>  when
>  .BR connect (2)
>  or
> @@ -323,7 +323,7 @@ .SS Socket options
>  As with
>  .BR SO_PASSCRED ,
>  when this option is set on a socket that is not bound to an address,
> -the socket is autobound to a unique name in the abstract namespace
> +the socket is autobound to a unique abstract socket name
>  when
>  .BR connect (2)
>  or
> @@ -978,7 +978,7 @@ .SH ERRORS
>  See the appropriate manual pages for more information.
>  .SH VERSIONS
>  .B SCM_CREDENTIALS
> -and the abstract namespace were introduced with Linux 2.2 and should not
> +and abstract sockets were introduced with Linux 2.2 and should not
>  be used in portable programs.
>  (Some BSD-derived systems also support credential passing,
>  but the implementation details differ.)
> --=20
> 2.56.1
>=20

--=20
<https://www.alejandro-colomar.es>

--qznosjfxujutrop6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjLU4ACgkQ64mZXMKQ
wqkOOhAAiwBxXIjj7vEIHPQMFpXpF3bP8j7ceQIqYdygFtBzBffVjfG5T2R77tli
qhGw8ItqwafKkP/cVoBbt9nomw1+aLjYQidou1BXGuGxK9CXfy0kVaLWEDRtFMIq
SEhQfCrr3tPUE5MaHxSjHjYSW95xAml0aRsNNlu3H427HgHZnOQuHTOvkS6roPzm
h16N9lXdjDWIIK/d50CxeioKXvrq2X/830FxPr3a4urRoJ/KMvNZKOmVF3PxxqaU
wSrgwQvCYqoZvizMRwJLeD9YTdzppGl3CDUQQSMD6Uof2hGzGvfsxxer0dgyEXbb
wVzPWTJMyjs9WlAChSl95Jqamj98DK2u28DzdXVmVvSseI56YMeKXkuHxNMntTH3
b1OMf8y1kucdf0pet/eX2iChnNSsO5F4xQRYFbtFCAEzIWslJddhWutrMDxM6Srb
vl11AkfqK63LVBsKIV73fPRM+oZ1q85grb7TLXKBB6qnhPYSC560xROntD3LAvGn
sSDCcManHpU+LVZmHbRNkVaWELpCfxkDwndeK//MEZKs+mSPr8dMIipK/N+Lamu7
zUgWob2ybHVuFeMQLkchO9O0hy50o5g50rmm8yITi4/7NfXQNHo4rtrjIgCO8X9G
yuUrVAwbZrR+ri4r8JC5zYcyIi0upEE46WKs7sIiSCJKy+eIf2A=
=YAJe
-----END PGP SIGNATURE-----

--qznosjfxujutrop6--
