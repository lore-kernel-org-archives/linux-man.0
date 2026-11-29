Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955311;
	b=azCxvzY2gdJJ1QRutUJNc+K5ZW/AaoCdhHLu8wq/hLxZp4lSJbXMHjAzizFdPOU7eFWJ
	 6mP8oEOkrKwKVHCIqaoo/va0RpkVoUm0cCZKWg/qr+aY1IG/QrjAf3MQaszjwvHhUFGRd
	 2jL1X0y/BwIFFX/1DsHPhxeveKlUU+IUiMxp3vEUXtG1TQhFuLhDiIIamf+NTvT261rcy
	 hSNRxHXYu5myj6cyeRIqOIrm3n1f57XO48A6Fq4XV8K41+b4shA4UX/hi3nkT44gIcT6F
	 GykcwbClYrNkKNZOP2GKWXQY+56s2fnofRkZpoh7XA0qRKd1Fi3ie9xZN3VKpnI0KAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955311;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Mime-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Public-Key-URL:
	 X-homepage;
	bh=kSa8yHBX3lqHOCtNHhFbzjGqlK2jViFgE173PjUy7Wg=;
	b=DrSpmPVKdhLhD69n7NC9xfXsj/sr5Ut/3xGH1hR1S61sLVJ00T6ZDmXhl63xp41YJdQW
	 sz6L9AFz/YKoG59AnsgezncdhiPK30k9LzQ3roQSHMUNL9LHIl2BOTU4W/8/XXufUZPGx
	 fOOb4r92Gmoh13DV3w60LD/PRfXlti/izUi94taQAKte0mbg9ztm0eoXao7CS9j2Ykux3
	 6VOHqh8okoq2H1t0rc2aLe1I7dGqJTU0LXhLglRX8xwkOgQXJm5+lHtX6dqgTHs290cL3
	 qxp+6Am0zFk418WaipzU2+Gz/nmHvLNtd7/7KqIXMKrNKdz+FilOg3r5cXT7aCtTFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=RRIc34fR;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039BE606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 12:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039BE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=RRIc34fR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795955309;
	bh=kSa8yHBX3lqHOCtNHhFbzjGqlK2jViFgE173PjUy7Wg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RRIc34fROzpgsL0jOJFyX2VCNcX3XWYJpUAiPK1qR+4Jq+nIBTKWVnXmSNhQYL379
	 pZTDJa1OTKNq3cggai3RMQ+Kv3b97FgX1UT4E3FA7mgstwLfTFPnFjcySn5LQIyE7Y
	 ToiV5joowDnDAfe05lw6XBJ+6VRXy8YS5Bpr0K/QzTqWakrT/dakWfwhYuPUZTgc6X
	 ji5idIwyLvvBVrF83X9p3lpMP0XVeCB1NWMtOVGCxD+dJmTh9FW22MvHOhuJRWMdPh
	 9lZdTGmLZbk1N4gAOeISrzZhYVfSrjovQiBFnZ4Cpaz6U6YAT+kMS5O7xg7TH63nsq
	 kslQfe5LeOk2g==
Original-Subject: Re: Issue in man page strlcpy.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000200B6.000000006B0C1A6C.001E3DF5; Sun, 29 Nov 2026 12:28:28 +0000
Date: Sun, 29 Nov 2026 12:28:28 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page strlcpy.3
Message-ID: <awwabLkgAZJopq--@meinfjell.helgefjelltest.de>
References: <awrieBZoWGkUZ9An@meinfjell.helgefjelltest.de>
 <awwNERqzETlYK-Mo@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256; protocol="application/pgp-signature"; boundary="=_meinfjell-1981941-1795955308-0001-2"
Content-Disposition: inline
In-Reply-To: <awwNERqzETlYK-Mo@devuan>
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

This is a MIME-formatted message.  If you see this text it means that your
E-mail software does not support MIME-formatted messages.

--=_meinfjell-1981941-1795955308-0001-2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Alex,
Am Sun, Nov 29, 2026 at 12:33:57PM +0100 schrieb Alejandro Colomar:
> > Date: 2026-11-28 14:17:28+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    Is section 9 correct here?
>=20
> It is correct.  Chapter 9 was added in man-pages-6.19.
>=20
> > (I cannot locate this man page in Debian atm)
>=20
> Perhaps there's a bug in the packaging of manpages-dev.

Ok, I report the problem there.

Btw., man9 used to be kernel internals (at least until a few years
ago), is this section repurposed now?

Greetings

          Helge

--=20
      Dr. Helge Kreutzmann                     debian@helgefjell.de
           Dipl.-Phys.                   http://www.helgefjell.de/debian.php
        64bit GNU powered                     gpg signed mail preferred

--=_meinfjell-1981941-1795955308-0001-2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEbZZfteMW0gNUynuwQbqlJmgq5nAFAmsMGmwACgkQQbqlJmgq
5nDZVA//YrfIcBY30f967P7cv9tHhJZMmiUekjZSxjYKeTXDwQHnukyIWBYjuvN3
dlvv8phCl0qY8EfgJCO3RNKaK4i5h9n6ixEctJtcHCjA9mnJBeVhmE6Dg87xsD8M
KTeFUnwpWmYEmsdkm1mGmZOPEZeEFL+pJ3K1jexo3/Q+LgUhZIf/geXBa7TYmLpT
Il7PANm0oi0p3CLN0zwe6kOTtHt+qR8G+xzrz+/7r575VVqIj8uBeo3EmpzqeL6G
h3u09AcbB2TqwqD7rJqfj8ivt2ZOJiat5KRy8WtC/r7E1shiXm0Thd5ptoCg3ZJO
Yq3ulF4gRg0VXfQUT/OvnLuT4I17AXID+qYzYhe+f1EGwgIL+MMk7JYkF9mF72W/
np08SIQci7or6rCFPUUXiSbbvDLiAn6GvZQKMSSKKVKis2FSs6/vZaISS0BjDOyi
F7DiWbOoeWZm3W0zBuvDVJI5WYJuM+/7VI51Ti1pLiEiJgP6dqV51IlqOZSwEdcY
KEQ3z5dpVlHY05OXzBu71/PLJIt43Rduq/pFyChyul29olzJ8wseL0GUJFMsJ33/
g8yLICoyHMKKjKa/Ckr9dL//MTaRVRPrRKV6T6WnvJmlNgJrfTnEq+x6I0RduZZq
NMsr5W7Q/CZYyNqBQ5ZIxAQIMTxrBMUMvL1KaR9p67+ZKq4DetU=
=PqhS
-----END PGP SIGNATURE-----

--=_meinfjell-1981941-1795955308-0001-2--
