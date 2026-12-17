Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467672;
	b=N/DB2Qw419UhpT7IGdHa+97kvyIHELluAwtI7wohnt5lkPQsq4kpbyMMzfTtD+vfHmYn
	 AjhWGE6lrcxpUHi9RCxQnMG1NTe0h2jmTuLeDrHRoh4yjqP2g6Rvf6A+VbqZePov5Q0CB
	 Y+nGCMNEQroUwby9+MMzlZMRozNtac3Fzahclo0D8vfc8jTIgrYa14QTDUAuWAar/PtNT
	 T2wSpjZU/+1pZpjaL4ri499E1OpLsgG0otJESgVX6vPYB6ytoSI0nnxWDToxPrFHGKiUN
	 LAFnXltzm28e2EGf0NfAyF2X+fVXHYVQBKTU/hAgvMCOaILV6UEAeVyPigbBNSGijcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467672;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qEyNDfG9ddZiH+GSIr+a5y2fwKKBO1upHkHXG5MD+PI=;
	b=CWXUUhvvtx+3ED6R3BiqyWd4P4UDMKnQefk+gOXV74FrEC+BG6bRzbXRxKcVEyGYcqxJ
	 /aKz6MSMQRp9FlAfFPV8RGmrqBm3k6yQ/GUbX7eDeeh584x/zStq0eIuu2YiYWYQN35zn
	 /r97jtQSv4uNELiI7Qg5JofCLoEMT8cc1JPP6V3Qw4ECnBGDKZEmbnp2vD61/+eUqJv3t
	 9IFUeOaiHLXNrcxMDPXZ5A7CMkOIrRqxXfTU38WHMzDgzikeLvlOmkurqH7lvlOyHrJrM
	 9l082JENIkLPOhyHDxSoc2hVPAzskCZ5AFyjwbTpqRDdDXWUuB69FNCnNVp7kupXikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjWBPX3v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD1D606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 00:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjWBPX3v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C32611F00936;
	Thu, 17 Dec 2026 00:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467671;
	bh=qEyNDfG9ddZiH+GSIr+a5y2fwKKBO1upHkHXG5MD+PI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UjWBPX3vWz+lu6Pjjq2FdXaMgCCJLFDuYWz2ej4wH5DFTZnSgMnRwD8QJLB2gFRbS
	 8s15ggwx6RN5qBEHNqSzXFfO5pZkUUhbAEAAS/VGzay3y1bsa8/jSjF8Jqxg4MrLOU
	 ql9of4NF1hNSvPy9H9j7FWheZYOlI5exUUbApjsdbh4yVybK72OpcYgKU08nGnbxfC
	 zJgVZvmSA5b2Ay1Obha+tSzJn4GuFWLzBx6kg3bIDpTB8tu6YsagZ65g5ifACX6G+I
	 C34hCokLCt+DfCrcmB+Rn0gIt0EnWlNMYFt8y4R6puY/zmI1lVihCcsjC/4v8X7ZXH
	 SW2ax9MmDTzAQ==
Date: Thu, 17 Dec 2026 01:34:28 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: ALIREZA MD <alirezamasih1383@gmail.com>
Cc: alx@kernel.org, linux-man@vger.kernel.org
Subject: Re: [RFC] namespaces.7: clarify ambiguous wording about visibility
 of changes Hi Alejandro,
Message-ID: <ayMt9f_P_eqbPvpu@devuan>
References: <CAEVcp+Q=5FhqAu+3NoRDAgW-D=JhJ4KzPMsVuma+cGHzvsBHPg@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="tnj3l7s2c6pia5q4"
Content-Disposition: inline
In-Reply-To: <CAEVcp+Q=5FhqAu+3NoRDAgW-D=JhJ4KzPMsVuma+cGHzvsBHPg@mail.gmail.com>


--tnj3l7s2c6pia5q4
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: ALIREZA MD <alirezamasih1383@gmail.com>
Cc: alx@kernel.org, linux-man@vger.kernel.org
Subject: Re: [RFC] namespaces.7: clarify ambiguous wording about visibility
 of changes Hi Alejandro,
Message-ID: <ayMt9f_P_eqbPvpu@devuan>
References: <CAEVcp+Q=5FhqAu+3NoRDAgW-D=JhJ4KzPMsVuma+cGHzvsBHPg@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAEVcp+Q=5FhqAu+3NoRDAgW-D=JhJ4KzPMsVuma+cGHzvsBHPg@mail.gmail.com>

Hi Alireza,

> Date: 2026-12-04 21:54:21+0330
> From: ALIREZA MD <alirezamasih1383@gmail.com>
>
> Hi Alejandro,
>=20
> While reviewing namespaces(7), I noticed a potential ambiguity in the
> description:
>=20
>     "Changes to the global resource are visible to other processes
>      that are members of the namespace, but are invisible to other
>      processes."
>=20
> The phrase "the global resource" here is ambiguous: it could be read
> as the underlying global system resource (which is not what processes
> actually modify) or the isolated instance they share within the
> namespace.
>=20
> A clearer phrasing would be:
>=20
>     "Changes made by processes within the same namespace are visible
>      to other processes in that namespace, but are invisible to
>      processes outside it."
>=20
> This avoids the apparent tension with the preceding sentence about
> "isolated instance" and makes the scope of visibility explicit.
>=20
> I'm happy to submit this as a formal patch if the wording is
> acceptable. Please let me know.

The wording sounds good.  Please send a patch.


Have a lovely night!
Alex

>=20
> Best regards,
> Alireza Masih
>=20

--=20
<https://www.alejandro-colomar.es>

--tnj3l7s2c6pia5q4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjLhQACgkQ64mZXMKQ
wql0ExAArJFv//5QufzY73BI55eaaP4erpRV4kX/0asgJGuF9YkXKc4hmzTJg/E2
+WAHze0V7DTGN8gkAV6tEGWigpu+UwnYXsn3U0Qaxl/BHfdp2rD4+RkqT0Fxu9q0
G7gE0HKKESSNUMUFUWQVbeWkpK44gtEiqsa3iEThEBOGDvoRb+NY6va5nXehQVyT
eG846ZKs7mMwkowYAVDaQW6EzpVrheMtQ0yIe89o2LbgLgX+Dgl9kbhv3hcgG0Io
utASQf+GUU4FfyzMPiY8f3BGXGmuq0/IysnrGYzxVJ6Ajd882b4LPI1YJZHf6n5V
zQeKgfahQTQfBGtoO7uLTLsEoWTWHsAAAxlq3T9qjJUXI9MBbdhuuxfrcCtXGP58
YGh0LOfm55Q7bIZneVupY1ayzyQQqQG/rH6W1W3rTBI0J53H4ZytQ6ztv2OEwgWl
/M8amvan+BtuOiTV4ukpVDNLCdWrfzzmJbtltYjF0hsKI8JguMz1w9g/Yu3tI66Q
VJyQe73exUTqsBRlERICYlA+4M6Nvq76SY+kZyRPcurGVdaeB/DMySiwLSal4P1g
CHXo1L6L34n5iealoM+hReRKBSbVARyV/ngpxgYg5wrafi1FQ31KUatktiisy+8Z
BjVsvZtvv6yKZzmMqCed5/9fvhOQsoBe1sfZsaRk1l2Hoq52T/A=
=U233
-----END PGP SIGNATURE-----

--tnj3l7s2c6pia5q4--
