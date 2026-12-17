Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=1wsHkEbeZTXt1aM5TMRBou439toGTW3XWH2/vHZvHEUuIcnWok1O5SpaZ73DgzfWJiNR
	 3cvtNDuJ6kW6nqSmFyww1reKTy/nimmqyV0P9ZGVcu5RhBtQd5gGAoZTyCeuK0g8qFK4q
	 VmH1/gl7LFXuR3Gga30QffAfzo/qNvhAeFSzG/SwqVpPGSe3hsSseGdjjWKjTtwUGoBAt
	 Isp6a5WGMn8KiLy/edwIrE21rY4gZnIZmZ5F1ARACcgBIn6bu22jVBeVvCFx6Kc6vf201
	 qt2jWJNxJl9g/cEcBUT2AJS671KqTGhfHdw9SM40cVHGRyDeLgM0CF4t0WMvuhGPABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e5b8T8+ENalhd9Ja7ZvDBsmG3Ie46ywwsdejwvQv1Zg=;
	b=rjZbU2XTAtwQLb53f8vxDb7uC7VhurahJGUAxhPhz3NZUYOXip3rDiUiAVN4trEJ8yQE
	 vxJ4S3XAR1YFDDAxETc3rYQAITFaJcszVcPFTNNvtgSFo7fol8o3KvOIwNIbRlBq9ENFw
	 LH9cuZ0iXlZOn8sj9ZniFH7/LuK8PETADy5ASeqX+Fakw/waWULL/Ym6112VTP7ie/72U
	 ra5Pe1IH9jSAL9cU6b3MP159QD0gYMqgffUWOUMLK0eh6Wdm4WROmfTWwBNzsOpOpSCtc
	 tDVCyqXQowW/1m/jzE0edw3yoSZoRO3aJGdwJCC2kM5JojpP/5fviq9qfcQ9211wXGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeTJGNKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737AF606A333
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeTJGNKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23341F000DA;
	Thu, 17 Dec 2026 16:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523250;
	bh=e5b8T8+ENalhd9Ja7ZvDBsmG3Ie46ywwsdejwvQv1Zg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HeTJGNKkn9zVilmqzUhMwUa933pa1Ms3b+6ZBZOsCBCLtr2OtZC5Y6d4wP7gh0GXk
	 T4eytr+A6whgspHli0ktpazhnZRdkSqoZ+9ELdCXTkscReUiALwcWsGecRmuRQZd3q
	 Jsc699gT4oG2B+DbPtmwQfuIbRniiKrwQpiPKwDRHiLOAE3EZPTeclAxW+WhHzqwff
	 +9uU90dW+XrTwoPi2uF0MRoH5AIYvIwTUD5zemyE14Rkx+svKkUxUMMONKc5NnhN34
	 +t5iQ0OttddcIqoBr2X2O3z2j4nlJPLYw9/n1sBrWGFzo1pAUEBRs+ZLiABTqRMdZr
	 VtKnJbW2FaryA==
Date: Thu, 17 Dec 2026 17:00:48 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Prepare for migration to MR macro
Message-ID: <ayQG8qZfAOu6Azgf@devuan>
References: <20261217155424.7hsjdkc54xjd6rg2@illithid>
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
	protocol="application/pgp-signature"; boundary="mkizskhrpdwvxbxc"
Content-Disposition: inline
In-Reply-To: <20261217155424.7hsjdkc54xjd6rg2@illithid>


--mkizskhrpdwvxbxc
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Prepare for migration to MR macro
Message-ID: <ayQG8qZfAOu6Azgf@devuan>
References: <20261217155424.7hsjdkc54xjd6rg2@illithid>
MIME-Version: 1.0
In-Reply-To: <20261217155424.7hsjdkc54xjd6rg2@illithid>

Hi Branden,

> Date: 2026-12-17 09:54:24-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> Drop prefixed hyphenation control escape sequences from man page cross
> references; the `MR` macro ensures that man page names are not
> automatically hyphenated.
>=20
> This change temporarily exposes the man page names to automatic
> hyphenation.
>=20
> Normalize whitespace between `BR` macro arguments.
>=20
> This fixes several instances of incorrect boldfacing of the man section
> (or "chapter", contrast the within-page sectioning of the `SH` macro).
>=20
> In madvise(2), this change temporarily wrongly sets in boldface the
> period after the man page cross references to memfd_secret(2).
> Migration to `MR` fixes this.
>=20
> Changes in v2:
>=20
> * Explain, in commit logs, temporary minor formatting regressions.  The
>   migration itself will resolve these.
>=20
> $ git shortlog origin..HEAD
> G. Branden Robinson (2):
>       man/*: Prepare for migration to MR macro (1/2)
>       man/*: Prepare for migration to MR macro (2/2)

Thanks!  I've applied patch 2/2.  Patch 1/2 doesn't apply cleanly; would
you mind rebasing?


Cheers,
Alex

>=20
> $ COLUMNS=3D72 git diff --stat origin
>  man/man1/git-bisect-rebase.1         | 12 ++++++------
>  man/man2/madvise.2                   |  6 +++---
>  man/man2/memfd_create.2              |  2 +-
>  man/man2/syscalls.2                  |  4 ++--
>  man/man2const/FS_IOC_SETFLAGS.2const |  2 +-
>  man/man3/pthread_setcancelstate.3    |  2 +-
>  man/man3/sigpause.3                  |  2 +-
>  man/man3/static_assert.3             |  4 ++--
>  man/man3head/printf.h.3head          |  8 ++++----
>  man/man5/ld.so.conf.5                |  2 +-
>  man/man5/tunables.conf.5             |  4 ++--
>  11 files changed, 24 insertions(+), 24 deletions(-)



--=20
<https://www.alejandro-colomar.es>

--mkizskhrpdwvxbxc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmskBy8ACgkQ64mZXMKQ
wqkunw/+J7lGJflsGRdNmqQdk+yTeGxaiL04qYTaFdrAVvhiUHVZtwOjSO3GSMV7
zzBVK963JOmvvhSFRMQh6902BfNsc++Kf+JfHJqSjh+6B0JQ99q6hS7DDmp76i7i
f10KIWbog/8P9rOwjj4W3NFkw1cr1jm3qu7CF3t5LTL8y1S1DJCmAvQIYvFotN+L
ne82hd8jUQmLw14emguuSKXcV9j+gpLuZISL9RQvrWa4EjAjE3vZb/6zZPJm6BPk
ByjnmaEgOqiq0tB2eOieXKZ1Meyrl3I+PLODyeBLRbCO64URYKCrLxPpM1OHiHMJ
PjGwJXQ/etjjjy+bVvhAj7h+Sq80wgVg+f4QDWT56IzAXVKahQhBBw2iSKfGqq8q
cQPgxkSu3o/VxDGk+DC4QGOyBQCtlmeggioREy/UnU7H+6Hdl8pzmqmbIXxK5542
00bWr7pj68bqt9XUE1KnMLiqpzHuafKDp83kSUMxXuQwmZ/cGcWRWd18tcAeYa1b
UQeXEQxF5l78qGsQbWIXkuC18WYBV+M0xv9kH+ziRVRQHY16FEfFtpMsv4rzwEFW
Ih89yMAHDlNJwqQlirEVzA0iIyohjPFM1d3Jbbbbb5JSFQPd3RFBO2WLNCQV59Pm
uh6u8cmcXmj34G3FVjjWGxp8gZ43d7ntoZEZhS1dlwHN32Yplqs=
=RR/w
-----END PGP SIGNATURE-----

--mkizskhrpdwvxbxc--
