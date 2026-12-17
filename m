Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544956;
	b=mxrhTFRPMXUmyoTNezf3T/m/cYN0aCVrqllArHHrsSPw2VmPQM4NNo+2zptIgtIu8exX
	 CqXyPWGVr2xUxmbaVbF/xxJVMlEa1fLoQynyRQWDgIjzK+1Mt93dKvUjGcAyn5G3hDvQm
	 FIhaC8XA1cMPMawZd+JySf7Nv93bWxv62rW9BlABgAJsbt1XUs45xKYJiBRTY9TLxfvcB
	 8izFP1qDnC3rZBRwfEeROqIaIDBinjB9cc53mnd20hf34EW9nnB0eCu+7vS3NBjNNCiFq
	 ZI5mqbm5OtJwmsukicEOaJHonKinqjO3e5fJkrE92sR4Qp5OnyyByet4sD3ptcpDJ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544956;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xu2Fe2i4E8e9WIBXPSfQTcssLS3fLGsctyId2isz88s=;
	b=WZ63m7NJar2g8QiisqUWuc4S3MQ3Tmyfq1jcPlzooyj+lcDLS9zJTXOmKE9o7hgmY+9M
	 4XMsFrwn5a8XL4SRknD8QxV98FVt4Q+wFR+vpel7wTObgkriO/0DJQbTA0VvUnNF8F61z
	 Ig5T3Y3aUIX/fGMeYf2cvXtWFiSRj8wNfvwQZ3tTxcO2w57oMP3KTBA1TBQiefOUhSlcy
	 JLzv2AH5Mz3Ua+4999eC1qPiJP3jLfCEMBHn/YVnbm9a4tN/0juUOor4H8wswRS1HGmod
	 rVe38dG7f9WiDeJimsqes0QyYvomD04qNW7BkiIIr9xSkJEBVt30A/YjhLyquZlkfTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDeM5Hpk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30820606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 22:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDeM5Hpk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FC031F000DB;
	Thu, 17 Dec 2026 22:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544955;
	bh=Xu2Fe2i4E8e9WIBXPSfQTcssLS3fLGsctyId2isz88s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RDeM5Hpk2qqi53p1HGDMn7aCD4Gh0lGC65qjwBY9sVlwasJv2tLcisSLRxDX2W4o1
	 8cpeXXlOlvq2iB7veJ318Nnol1juHjbKeTxZteRc5iFGLsnVqwMQ3IaY7fvjTV4h9x
	 J5MJhFB4a2cWBod55JYhS/hBMSyL7YXO+sxygxEQauqophlCEQQcUFTehvsVd1Tepo
	 ftBRxP302nUVX7xLUW8hBW+wp93MZTFMRH/kiESvRYPhnM5tQLYyDGJS4PNck9V0hc
	 WHd46ElelN8omjQ0K9ZpKRul2xUHUwbcJNqafTEnoVrXkQd7aI9BuivRVXwWZRfvnj
	 +8DloPBhKm/ew==
Date: Thu, 17 Dec 2026 23:02:31 +0100
From: Alejandro Colomar <alx@kernel.org>
To: Matthieu Buffet <matthieu@buffet.re>
Cc: "G . Branden Robinson" <g.branden.robinson@gmail.com>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>, 
	linux-man@vger.kernel.org
Subject: Re: [PATCH v4] man/man?/landlock*.?: Document UDP support
Message-ID: <ayRbhN8AbcPPPXpH@devuan>
References: <77089dd4-e776-4f56-8aad-508dcba53955@buffet.re>
 <20261118204737.18079-1-matthieu@buffet.re>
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
	protocol="application/pgp-signature"; boundary="izljgoixpajqaqdu"
Content-Disposition: inline
In-Reply-To: <20261118204737.18079-1-matthieu@buffet.re>


--izljgoixpajqaqdu
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: Matthieu Buffet <matthieu@buffet.re>
Cc: "G . Branden Robinson" <g.branden.robinson@gmail.com>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>, 
	linux-man@vger.kernel.org
Subject: Re: [PATCH v4] man/man?/landlock*.?: Document UDP support
Message-ID: <ayRbhN8AbcPPPXpH@devuan>
References: <77089dd4-e776-4f56-8aad-508dcba53955@buffet.re>
 <20261118204737.18079-1-matthieu@buffet.re>
MIME-Version: 1.0
In-Reply-To: <20261118204737.18079-1-matthieu@buffet.re>

Hi Matthieu,

> Date: 2026-11-18 21:47:37+0100
> From: Matthieu Buffet <matthieu@buffet.re>
>
[...]
> +Note on
> +.BR AF_UNSPEC :
> +Calling
> +.BR connect (2)
> +on a TCP or UDP socket
> +with an address of the
> +.B AF_UNSPEC
> +family
> +can only dissolve existing associations,
> +and as such is always allowed.
> +If
> +.B LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP
> +is handled,
> +sending datagrams to explicit addresses of the
> +.B AF_UNSPEC
> +family on IPv6 UDP sockets
> +is not supported
> +and always results in a denial,
> +as if the policy rejected it:
> +use a
> +.I NULL
> +address instead to get the same semantics
> +inside and outside a Landlock domain.
> +Other uses of the
> +.B AF_UNSPEC
> +family have unchanged semantics.

So, NULL is valid input to connect(2)'s second argument?
You mean connect(sfd,NULL,0)?


Cheers,
Alex

>  .\"
>  .SS Scope flags
>  These flags enable isolating a sandboxed process from a set of IPC actio=
ns.
> @@ -534,6 +603,8 @@ _	_	_
>  9	7.1	LANDLOCK_ACCESS_FS_RESOLVE_UNIX
>  _	_	_
>  10	7.2	LANDLOCK_ADD_RULE_QUIET
> +\^	\^	LANDLOCK_ACCESS_NET_BIND_UDP
> +\^	\^	LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP
>  .TE
>  .P
>  Users should use the Landlock ABI version rather than the kernel version
>=20
> base-commit: 7b4329e4945b1506f75c67c18730ad0191e09fb0
> --=20
> 2.47.3
>=20

--=20
<https://www.alejandro-colomar.es>

--izljgoixpajqaqdu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmskW/YACgkQ64mZXMKQ
wqm1nA/9F03ovLQqgMY3vB8g8byJ+4n3W89El+VldJ2fEOPhinK8AeYBDkvXkycZ
9ABioUcE0YAEw5b5c0KMBBFdczqs9Dng3IcpPb6dajg+9eXVSS9rsbkgitXQribV
wjBGjsKF95Gc1+QR/020WaBsd7bf06+CoVAMTmA59YmzfUuM5/cSFKexYqXRH16W
PovIkYfYWVXr8Fo6xlDCh3vij0TTm90rZYudpW/3Qp00MwTxjetBDj29tXiU0yg/
tqyfuZzEAVGxeVVV2Sb0HiZtTr6dudjIPmS9xAshlDuKFFrAAkGAbqgKB4zX9Qxh
nu64E4GgMnVOkR9as3VrF8ilVEL6LADMgo4vvfEJclO+G40km+fuMh1TZae57hCN
MxjmT8HydNtpw8Q4qK3ROYiD84JVNSdJDeLVE4hAP+2sORKMB8p9OV3Bf37TzalB
ov+QZoHOQLeKZv88LvQQetEYZHa9G1yNyK6TiNp6f6CIPUXsiO/c9Ce+UK0eW/jn
DcCd/WkUxOGweak1jiPSM7CCVzMzSVIrVvelSwN1m66OZEZ7zhJWxFjaMWkS733d
U2EW2dGCIqD9B5Bom4r2FlJQkbPkO90aunhmU+2SO/97KhMzUexn3dUX2vLrsCO7
wTQ6pMJ+sp5LKIvHUn4KFY35GlifszkjgeXxgg+90BNzx/968tc=
=moa+
-----END PGP SIGNATURE-----

--izljgoixpajqaqdu--
