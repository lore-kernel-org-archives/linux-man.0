Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514103;
	b=DWhyQkcLYVW141Thr1UmR2T0tZ9XEFTZ8SOEsM2Mk/GNOeuFB4rkEKIA16sqxzxxkPHX
	 dL1/+s5ukaaRFPnwfJ8CRwxtlv8WCIY12FiV1AC/tK/i6kzIucQ5Wdvhe5SoMvLU/pKsx
	 +5LX2ruI6PZ5ybIBLUbojt63p5mXEtBw44os6yHrbs2K38r1CZONoNthsSAW5HZTIzMey
	 NTZ/DsxXi44Gu6lC7pQyOqk+c7ZEkaW84VcA5wugIHkJAoF5x+BBBs4sJAmq3ZQzMr556
	 hStUrp/iDcYOkprj4BFGeGN0e7L5AWhfXWJz10Hs9Ase6z1zPAxRGRJAgVpJz/MFD4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514103;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vT68cU7I1oVSEY4L2LOHfvR2CEW6xeQG/QjHIhV4SJI=;
	b=xDS3QGOqwYzYXCOzI07iTGR5d7C4vXKxYzFBptu+XLSgAtidCJnKveTuAQ1ghtxAKiij
	 Yi5NE+C8jz0v5yFGSKvIhAU1u5BwC2YJiUzER8mFPcUKc/APblxm+dFH6EUpiljrGcdHv
	 cdjiYMbHnRKpHGDPiv3alskIg3WnCinJsErlBFk5rOPy6VUUqldqRbn2rzd6OD0xRpBRN
	 +j4uCZ6exHiKU9JcDzZGd98JiaIgX8Eomh+k71S1dfEGUk05j45LAXpzLGgLlyzH/rYOZ
	 PpfB+OCMdz2CotqjkFX5YNIR77xsgVMHQam8H1Mmg0WePhF5lGgO3YavBCme054bI0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWJ3e2js;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C322606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 13:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWJ3e2js
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8F21F01564;
	Thu, 17 Dec 2026 13:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514103;
	bh=vT68cU7I1oVSEY4L2LOHfvR2CEW6xeQG/QjHIhV4SJI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UWJ3e2jsls+Cc4Cw8JRsOsMS6DJGaH/Wej1ZJtoAJ8DyMU0eNI54ZixsBJhU+U1Ol
	 L1ChGyy3Gc5vaPaZzNwReLCtxyntS8R/UBoRRlhVy/gKUO+mNlB/XLOPGpKBRWEcQY
	 bSxuhstsiKXVQZmVURRkithHHmTYIYewaFZHPAkclkKoWS5Uv6zLyF6dSp+DsDdjGe
	 tSNT4jELcrQZVnV37Hcobt+8ikjvkev+gFB0Dvi3GPzaZGeRihZH2GUQFQtNfNkNV4
	 7+Go43MztpbPPS4pMBJPwPSfQRHrxju+m0QVFVpnk0TEKxwRtk7ascBZjnVmnTv1vO
	 iLA72j0Qf86bg==
Date: Thu, 17 Dec 2026 14:28:19 +0100
From: Alejandro Colomar <alx@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
Message-ID: <ayPimR8j9igAdJfM@devuan>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131314.m3lfzysjv24utkj6@illithid>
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
	protocol="application/pgp-signature"; boundary="ollcuj3sa7usxxcb"
Content-Disposition: inline
In-Reply-To: <20261217131314.m3lfzysjv24utkj6@illithid>


--ollcuj3sa7usxxcb
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
Message-ID: <ayPimR8j9igAdJfM@devuan>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131314.m3lfzysjv24utkj6@illithid>
MIME-Version: 1.0
In-Reply-To: <20261217131314.m3lfzysjv24utkj6@illithid>

Hi Branden,

> Date: 2026-12-17 07:13:14-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> Normalize whitespace between `BR` macro arguments.
>=20
> This fixes several instances of incorrect boldfacing of the man section
> (or "chapter"; contrast the within-page sectioning of the `SH` macro).
>=20
> Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>
> ---
>  man/man2/madvise.2                   | 6 +++---
>  man/man2/memfd_create.2              | 2 +-
>  man/man2const/FS_IOC_SETFLAGS.2const | 2 +-
>  3 files changed, 5 insertions(+), 5 deletions(-)
>=20
> diff --git a/man/man2/madvise.2 b/man/man2/madvise.2
> index 478b068e7..6f503e9d2 100644
> --- a/man/man2/madvise.2
> +++ b/man/man2/madvise.2
> @@ -619,7 +619,7 @@ .SS Linux-specific advice values
>  or
>  .BR VM_IO ,
>  or secret memory regions created using
> -.BR memfd_secret(2) .
> +.BR memfd_secret (2) .

This is wrong.  The space before '.' should be removed.


Have a lovely day!
Alex

>  .IP
>  Note that with
>  .BR MADV_POPULATE_READ ,
> @@ -668,7 +668,7 @@ .SS Linux-specific advice values
>  or
>  .BR VM_IO ,
>  or secret memory regions created using
> -.BR memfd_secret(2) .
> +.BR memfd_secret (2) .
>  .IP
>  Note that with
>  .BR MADV_POPULATE_WRITE ,
> @@ -903,7 +903,7 @@ .SH ERRORS
>  or
>  .BR VM_PFNMAP ,
>  or secret memory regions created using
> -.BR memfd_secret(2) .
> +.BR memfd_secret (2) .
>  .TP
>  .B EINVAL
>  .I advice
> diff --git a/man/man2/memfd_create.2 b/man/man2/memfd_create.2
> index 304db507b..bf8675f43 100644
> --- a/man/man2/memfd_create.2
> +++ b/man/man2/memfd_create.2
> @@ -231,7 +231,7 @@ .SH NOTES
>  In particular, it can be used as an alternative to creating files in
>  .I tmp
>  or as an alternative to using the
> -.BR  open (2)
> +.BR open (2)
>  .B O_TMPFILE
>  in cases where there is no intention to actually link the
>  resulting file into the filesystem.
> diff --git a/man/man2const/FS_IOC_SETFLAGS.2const b/man/man2const/FS_IOC_=
SETFLAGS.2const
> index 605ebd880..671bebae3 100644
> --- a/man/man2const/FS_IOC_SETFLAGS.2const
> +++ b/man/man2const/FS_IOC_SETFLAGS.2const
> @@ -73,7 +73,7 @@ .SH DESCRIPTION
>  .BR FS_DIRSYNC_FL " \[aq]D\[aq] (since Linux 2.6.0)"
>  Write directory changes synchronously to disk.
>  This flag provides semantics equivalent to the
> -.BR mount  (2)
> +.BR mount (2)
>  .B MS_DIRSYNC
>  option, but on a per-directory basis.
>  This flag can be applied only to directories.
> --=20
> 2.39.5



--=20
<https://www.alejandro-colomar.es>

--ollcuj3sa7usxxcb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsj43MACgkQ64mZXMKQ
wqmzKQ//U7MYYXevj4RZRr3JZoWeo/HOJrtrbvwKBJtHg+IdZmSqycwRmL4Vfj2E
9yDWB7qxSgkElTpoTb+IbaSwLzhewbTbuVTvgHfeZlQ4zag8gB572FQTbMtNl68Q
I4L7J3srL8Sq/rxshbJCpWUVgI2ubo/ZmrpccSqPuI3I58095rDr6F63CgQswT9K
53Ju6oUpZfdtwORsY9lCq8pCugTH6kq9EfhF0Wr4bjEeGaGR3XQxlr37k+8xhm9G
qyJ3w9IZ1HL8PHJ8n/5etp6FC+xUMaSKDvzyhd19AolwCZ7KObwQ6D1d/mNWwp5R
Ly52oKBMW7KW0rUhi1o31mmFzJn6oNuHiBQ7jG4/VshLG69CqxorBf9tfLqpauop
r9uIVLzj8M8/UC2hA+DwgrUgBfVP/yqCs7eVCbUuZkEuRnAa7Wr+IbwUu8QlUv3C
bBrfxg6x6NL9dk649q1cNqCXQBlpB/dHIMQp5N5Tv99qOFrdRRFwfFnhA/DUMeu5
iWrMK7lyR6gjRFN1YV7Xtl/7uATiLtHNNtmAgMflwUW2FhSheb0ukE0DgFtN0vpe
AuhYjBDUbGYb7ViijEdFYrIPSWndzrjk30mH3nLQrA/eyFfEELRrvz8QB1zGcfYv
ArP3nZben7OMoagW/KqDr6b1gh1wsZQkdIsyuomPSngdQyHI07M=
=rRex
-----END PGP SIGNATURE-----

--ollcuj3sa7usxxcb--
