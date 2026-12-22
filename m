Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958197;
	b=blPWABAly0cBHwf/At2R5FwSrfUQXO0v9MaGDScJnYb6LVI+qD5mQqvMslweL+JMdcaq
	 yoFCK2Wn3loVRgc9/wlJl6NL7MKKjwMy7MXcWGIdmItQ+x4acU175NGotFb6b1dRDrJM0
	 wzsjVO6U3nMuloWyzH3bm+yeHWLVx/2ypRHeMSeRVXKhoZ8BYy9n7U3r4RIr93+pc70TT
	 IYX4XIlJhDBOtlyrC/CV3SHWjv1xvwKX0XLxz2lTs1z7pVYVaMcA/BTzKYt2P6pomikpe
	 GbkkRFtFouZezrPabHfg9zEBI1YqHJL2B/vHQus3VhVHEjvM1hbuiACDd436tmMu+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6QWygTTCA/4hAe/pb/Vp8AZJU5tTJ79IswNAktoTPEI=;
	b=n0JeV2L8uQ09QvgkUAy+Rv+Cqeh1T4U1HnA9fwGKFliJyLWJAXp1hgteVN4dK8lEhZSA
	 6k2gFluArSF+mtzsqgnv7v3vSAo/EUUrVRUhrbdkgFWVwYosSxcnDWyHpWaYBZbwQyhT3
	 bmF0cZPlm5tbFcn6pucgjWIuWzMT4nYQqNaOcEGDVlHDL9vMVDdF+Wd6u8AJzFdibfEBP
	 LOgbiZQvKxWcQNPS8Lva1e796rHku5ZxTFV5FrginYvWLjtPVCcydNImhpthIST90YIbI
	 EBk/GDESHjiestle3ogO5C80+UOtZfEsu3iebd86vHc6Knfa/kp/zsYw6zWFj293rjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdYBNUOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC01606A31A
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 16:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdYBNUOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9301F000D9;
	Tue, 22 Dec 2026 16:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958197;
	bh=6QWygTTCA/4hAe/pb/Vp8AZJU5tTJ79IswNAktoTPEI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EdYBNUOunDQKgtcP8q0yXpM82uYXazIU/ZpXmEwJTI6CG9xNaJz4xtby66IOmMkNx
	 4dCN+9/NzW39PUYwck+X5OJdEcxVaOkcJMQC9yEZO2V02XsdJMU7PhzICbdYWRYAY7
	 +QDV7atdvU0TO5j72R0+n8/oL5Mf7S/MuTgZ2tqetLgQHrVQFm9yQWwUrWAJRe6Ivi
	 xwwsv7s2CuE7rP8xIyFFf2v4wJsT/ffSW9wvIso8cjWd7lixPDqw/rbmDOKu7hoZoQ
	 yxH1PDX+Mmdp3WYAEK2eiGBCqKTebQOl/O8bjWWIN5Fl/IRpLjfwk+mPm6Qj7HPX0E
	 CCU9BqEU6IoHQ==
Date: Tue, 22 Dec 2026 17:49:53 +0100
From: Alejandro Colomar <alx@kernel.org>
To: Matthieu Buffet <matthieu@buffet.re>
Cc: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	"G . Branden Robinson" <g.branden.robinson@gmail.com>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>, 
	linux-man@vger.kernel.org
Subject: Re: [PATCH] man/man7/landlock.7: Clarify AF_UNSPEC sendmsg wording
Message-ID: <ayqpzBHwglMNTzX0@devuan>
References: <ayRbhN8AbcPPPXpH@devuan>
 <20261222162643.46648-1-matthieu@buffet.re>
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
	protocol="application/pgp-signature"; boundary="mq632jsi4qpatstj"
Content-Disposition: inline
In-Reply-To: <20261222162643.46648-1-matthieu@buffet.re>


--mq632jsi4qpatstj
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: Matthieu Buffet <matthieu@buffet.re>
Cc: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	"G . Branden Robinson" <g.branden.robinson@gmail.com>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>, 
	linux-man@vger.kernel.org
Subject: Re: [PATCH] man/man7/landlock.7: Clarify AF_UNSPEC sendmsg wording
Message-ID: <ayqpzBHwglMNTzX0@devuan>
References: <ayRbhN8AbcPPPXpH@devuan>
 <20261222162643.46648-1-matthieu@buffet.re>
MIME-Version: 1.0
In-Reply-To: <20261222162643.46648-1-matthieu@buffet.re>

Hi Matthieu,

> Date: 2026-12-22 17:26:43+0100
> From: Matthieu Buffet <matthieu@buffet.re>
>
> "sending datagrams" can be interpreted as connect()-ing then using
> send(). But this paragraph on AF_UNSPEC is only meant to be about
> sendto(), sendmsg(), sendmmsg(), and IORING_OP_SENDMSG. The connect()
> syscall does not accept AF_UNSPEC at all. Make this distinction clearer.
>=20
> Signed-off-by: Matthieu Buffet <matthieu@buffet.re>
> ---
> Hi Alex,
>=20
> Indeed, I see now how that could be read as being about connect(). I
> wanted to avoid listing all functions explicitly, hopefully this fix
> is clearer.

Thanks!  I've applied the patch.

>=20
> Have a nice day,

Merry Christmas!  :)
Alex

>=20
>  man/man7/landlock.7 | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
>=20
> diff --git a/man/man7/landlock.7 b/man/man7/landlock.7
> index 394e8e725f2a..0899edce8276 100644
> --- a/man/man7/landlock.7
> +++ b/man/man7/landlock.7
> @@ -335,13 +335,17 @@ and as such is always allowed.
>  If
>  .B LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP
>  is handled,
> -sending datagrams to explicit addresses of the
> +passing an explicit destination address of the
>  .B AF_UNSPEC
> -family on IPv6 UDP sockets
> +family to a datagram-sending call such as
> +.BR sendto (2)
> +or
> +.BR sendmsg (2)
> +on an IPv6 UDP socket
>  is not supported
>  and always results in a denial,
> -as if the policy rejected it:
> -use a NULL address instead to get the same semantics
> +as if the policy rejected it.
> +Use a NULL address instead to get the same semantics
>  inside and outside a Landlock domain.
>  Other uses of the
>  .B AF_UNSPEC
>=20
> base-commit: 92c460cd6894da7a28f6ca83234190290d2a3716
> --=20
> 2.47.3
>=20

--=20
<https://www.alejandro-colomar.es>

--mq632jsi4qpatstj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsqqjEACgkQ64mZXMKQ
wqkLCg//fQrvPXg2ADiEDvBs1PXtvFj4o7JjqYrp6W5W/3s+4R9uISg7vb76QkXl
5t/l0ZsfVoURwJ19EfKQ4P2opnjuJAqO+PEA2VxSJudP02KydV+ua02j+/DnZjNI
aTbLO50oiUoqRa5i5qzDFmcUTGyrxRh3ezdHDneRURvs05lvt8DwjZfrYN4YyFka
0uEWeySKqjYB3LOI4iplsT6vo2R/UhoXMnRy7OTCM3lKot4An2i/+AjXPspwXR0C
5lnB/pDgHEWaQ6cs/QiduRkOhGzc4l7d3TZJq5rbjoGfxb5F36Z8w9bcLsmVlTcJ
ZFqQIydfevgc9JSIuy68skKj7KAUOtlOxD+LgjeL99jiz2esRpWzaPb+SfNlwwFA
ziKTJOotQmOOhjQPUMV1vDSaZdQFCdYtGxu4mRA2DqNJNMME1+jfrElj6wNa43sT
jC28HtYwQMPOst7fH35X+Jenlzs+7tCdTOpXFlBCIoumxGurAE6hhIpKtTZm5tY/
lls0jkjiHXAqle5toeAq5cQZiHvutmzHunv/87S3Q8JJJmQTvOXHwLeTWzRrw9Rq
WSRx4bvDD4dRuVmJ0uM+a60a2/ldaXYmmYpsV2rryYCJyJRBe7U2xjlsEUB0IOmK
r8GGpzdw6k97SyHPCrpxdgt+z3Xw4tRYqq3UzbKlGZ4MnxlRBWo=
=Jk7a
-----END PGP SIGNATURE-----

--mq632jsi4qpatstj--
