Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951872;
	b=qomGQ2Qw7vKJljZYkO6KZmLJYUixkSmdjAfSYUQv7lRu83LcfvCAGGfmL7tlgOZqPJxk
	 W5CA/bRAyd7kXJnnXNzo7n2vN3mvr6FAqBuvaZANanLhZldLsGSesfbdQ1yMhmpMitCar
	 Emf2JqbW2imfNpcEWzO1caisvYk2+Qds+hcO3WQtzgS7967nb1s+kWhx2Dj7c5FjQi/RA
	 wFAKG9hB95pJ2oUmkYSrzmDXYeaBxTVlvVCeWphsyjEl+voXuLqlcgHZufF6aSyrKnKLx
	 BNBhjg4cCmOBP0vglhW9YfLYAN+xSD6tV/zX69Zc3GBabIcAoeHmpBdXlaDu0az47LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951872;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bu7eb5YB34RQD50CFDfkImVeFTm8MsE+mWbobgGZ0Mg=;
	b=s1QhqKmbvZhM3YIrKwyqLo7VXGhaD068IgCno18OVm242/ABTMqF6jxZz/7EdRbV1Ft/
	 IonMlGk19gbR9RS6mqz0VrtE4cMHbsXbit06l/NT4tkXKx8P3FxdYTAo7ThoN64H5NIea
	 AWmYC/60FBXHpgz32KZt4Xh1GMah7kqYM+2kRRXc+JW2coPtTKB8vjr9qg2X2mqZXNDTb
	 jJCSmGN1JohK2UjWPVO/k6oMXHAhPPvBPu+X33ti+1nVYlYD2alTDl0s6O2yIHuN0Wexd
	 KqcqBVWkUevM/m+tj3U0kypt8rGVAoCCyZkjA/au5bO9sUnlXmimD/zkaK6C/i584FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLNBaAhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC67A606A323
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLNBaAhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832791F00897;
	Sun, 29 Nov 2026 11:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795951872;
	bh=Bu7eb5YB34RQD50CFDfkImVeFTm8MsE+mWbobgGZ0Mg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RLNBaAhnr1qYYiY8i+heeh7e0xlWbjnNJU2TNtNPclyzZVTs22j6vhwnha4hA2cZf
	 97cxfvdsZkKJlWFjRK3BfxQ00WVGYH1t+Fz89GmIPafB/ysPZu3kRhXAdPAkF0cyBG
	 sm72EMqCkAEBOL8ekbRQ3BwY4s+o1SxCuEYntj7KQvjRtLj1WnET1MHF9kWIKKdTH1
	 FDmWaH2pQJ6yOeSUHemnTgNl/nm/YGtBoGb23jfQrwsbl5wLNQ5wU145zEH+cNufo8
	 7iQQg94khbFPuhPVpFe10Y0mAHNLxwC/2LGUxUgjOCESCRp7YfKg4fvx66zOoMRfGD
	 rj/lXnoTdPePw==
Date: Sun, 29 Nov 2026 12:31:09 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page strcasestr.3
Message-ID: <awwM8JGZqAqgV184@devuan>
References: <awrieJdomalDtn_N@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="6py33uahjubnmnrl"
Content-Disposition: inline
In-Reply-To: <awrieJdomalDtn_N@meinfjell.helgefjelltest.de>


--6py33uahjubnmnrl
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page strcasestr.3
Message-ID: <awwM8JGZqAqgV184@devuan>
References: <awrieJdomalDtn_N@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieJdomalDtn_N@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:28+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    B<strstr>() =E2=86=92 B<strstr>(3)

Fixed; thanks!

>=20
> "B<strcasestr>()  is like B<strstr>(), but ignores the case of both argum=
ents."
>=20

--=20
<https://www.alejandro-colomar.es>

--6py33uahjubnmnrl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMDP0ACgkQ64mZXMKQ
wqkA8g//S3xaoMXMH+GVL/EnK986nAnreoJ6SfRfKOcLNl5jt/SxF+GeBg7JYNhS
mfJy64TrXrdKsDH2Kx3gYCdBbYlsVRmU1WLU+03IrLiIVS9Q9vHKeYf/qxydrM+x
preQ+jXxb20QApqTWh012MMbfrEsfFK1Uc+cApqVy75Ao7fdQ5g0185yAhBs5yf9
H7IOtkbcL87VEjYJU0CQswCjCxW/+iELwM1TyUH+Cif2ccoajKETu/z4lp6wakf/
WSA+PxpvCI2BK0LhuPPyNIxmX04w6QEJRUds0n/zUODMCdI8bcUNRizMutiKeU7z
1Gy/ib+LcdMFbY7D+RESRDYIVFyOdvXcu2GE0C39ElNPj1tyPcnj5Ny/cmxnowl/
ziegpy3Z4C6sWR2ddqgfZJwENXIBgv/IFT8KWuahAQMkDZ3x78fYPUW3EaOxlWfX
mhTngEtmOb7jhAq3JFroCdxaa+ZAjgp5/YAGCuXfNZFhkDIdSswqYTa1AH4Mr31n
8qEMX8aUsSqn8EzhfS49bY/PsgqWpTp4AFNgHp2YRM/uY3e8kmrSTmYIEQWL6fDD
L3V7uHtjZkf4AGQ3A4csOSytvHnHSEPOz0dpXohoTlf8lm78RUWzo6eQ2rL7pI79
15Jop2XblBHZ3G4zB2SsdmcIloW8+BGgLYqVKPxTpUOmj2hd3FE=
=A9I3
-----END PGP SIGNATURE-----

--6py33uahjubnmnrl--
