Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955075;
	b=1uLLVPXKxWuBITenjgxsHDt5Dpf05ExCp7Z+NtTtolyfIATvI7DUHmQXLI6whEfolSLr
	 1rLpdGHs8soDEtpe5wPWUpIki5yRstCY/aqGUrqsruifxG+sCfqUKgi7VVKKPJhpIvdMH
	 Qgyyh9GcRXnStRhvet4HwxfzrUFbuuV4D2VGHIzLrAkPn7rSGp/KvAfYcEluW8St8lIf8
	 aNqKoBATStixvIyYQpyOk4HqPpKpoCTW1eP2k+EyvimO59+Tct+aP+0X59N7yiinnOB4o
	 PDViq9o7H6nusgib+6Apr+PROl9FenpWvjRE4JsL4gV/Ynru1p6LlJax1s1lE2BNGIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955075;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Mime-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Public-Key-URL:
	 X-homepage;
	bh=g/9+vPGKkZiEm0xY/XsWbcGjyz8lhgTcUbBDPZtNsno=;
	b=aC/9kErXF3ss1FXNNRNu261z3Ks1bIr5pMUHmMJ/UtRCTeOJusfV9CM/d5VHtxpTdF20
	 /VKdW4SQt9QbYDUEkmPdA9qDWiCU89lxRGtFyiFEA8J3sagkxKp2SPoh/ZG/0CyC6jsoh
	 lb+gAzZ1wZvIQ6LbqRwiQ332p4hBbe2iX8nICo/JGhsCLNYf1VvJlgoM1yFOTbuZKuAzf
	 e7PHbYnb1YVKBgGTZO+ik6vRUx2Fc8OSAQyu9AZQSpBgBrd/z12lmlIwoVIz0eKzuClKg
	 1mhcVEaEkxK6FJbTg38eauxVsw4BfGGuhnbNCIxzbhlRTHURcrpkPFkjPWuK+H6X0xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=LgG0jloh;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDD8606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 12:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDD8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=LgG0jloh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795955074;
	bh=g/9+vPGKkZiEm0xY/XsWbcGjyz8lhgTcUbBDPZtNsno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LgG0jlohP3PnavKI8KPNkvUBIWvR2uBJZhtDaTRLpaKk+oJfyM232krrl/kzp30C2
	 UKFQ1wVdD21JYCoqrpF5/V4UwIRMnY5B8MZGV6bOCk8loBXxpOxz0octwVOj/zOV3M
	 WkArhu7SQ7dee+CVIYThJ1KfGT3cdVskvi61mVOZIIRZSgdMmSunmdkUeBqiWwauZp
	 vAF8D/WOENWBY+0uQs0aBW3JJ2k9n1zrOmMTO8W+KsGKSwEq7FANouz6dBjaSYgnAP
	 EVpcaIkVfoVYp/TwYYjS0WQdmNjySjNcz5g03U+khtZMoZtEqEhdDfNAdNIrrCG+dg
	 znwb5nB9bYyPw==
Original-Subject: Re: Issue in man page console_codes.4
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000200B6.000000006B0C1982.001E3D6A; Sun, 29 Nov 2026 12:24:34 +0000
Date: Sun, 29 Nov 2026 12:24:34 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page console_codes.4
Message-ID: <awwZgm9CX0XwBPnn@meinfjell.helgefjelltest.de>
References: <awriedmGUDnezqv3@meinfjell.helgefjelltest.de>
 <awwIhT0O62HjK5SR@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256; protocol="application/pgp-signature"; boundary="=_meinfjell-1981802-1795955074-0001-2"
Content-Disposition: inline
In-Reply-To: <awwIhT0O62HjK5SR@devuan>
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

This is a MIME-formatted message.  If you see this text it means that your
E-mail software does not support MIME-formatted messages.

--=_meinfjell-1981802-1795955074-0001-2
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Alex,
thanks for handling.

Am Sun, Nov 29, 2026 at 12:12:51PM +0100 schrieb Alejandro Colomar:
> Hi Helge,
>=20
> > Date: 2026-11-28 14:17:29+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    I<vttest> =E2=86=92 B<vttest>(1)
> >=20
> > "The I<vttest> program"
>=20
> Already fixed since 25967fd2b5a0 (2025-12-26; "man/: ffix"), contained
> in man-pages-6.17.

Indeed, my fault.

Greetings

         Helge

--=20
      Dr. Helge Kreutzmann                     debian@helgefjell.de
           Dipl.-Phys.                   http://www.helgefjell.de/debian.php
        64bit GNU powered                     gpg signed mail preferred

--=_meinfjell-1981802-1795955074-0001-2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEbZZfteMW0gNUynuwQbqlJmgq5nAFAmsMGYIACgkQQbqlJmgq
5nAotA/8DBVxRPc+e6VUOmxkAjUy5QLik2AEqAvF/zsFD8wPrplDjHvWDyWZxQge
8WfdQFqYI/CDCIkmAXnejfeSv9+9BJ/r1vlpy6R0uP78a8ZNmRz7gUfXpX/lyO8F
czPaTHhd1M3SI7fjulDvk79pPgp3Ih9B9uGZBhVGnbnliVhJ8kUxJJWUerxSNn8+
rPFqfy5AZEbqbaWI6dBoAIhmoVBiGBUOrZ4qgeOXFrTRybJCBkBHsnATp+gHHtMy
t9RoJv/5B/sekGyVOmtkpm9i6vcyfnic5bfIJm5NBogb145vT3O4MMNxJS7KJkYp
7SXQSxqf3K57Drh3+R9353M0Z9HfHFFsb9JEAoOoYX4kPbTVTsl6KI/fn79ceW9G
b4DCkztBbNjeC8wG3QWTnn19VUz5LUl3wwunKRlWY1VcVlx9UZcDaKMnmqrLHN1A
9+k91sOrPOXWk4skljnzCqC2P08TL+jrJj5a52rb/povS3YIqW/ncAKXSsnc2vO4
1bhgVP2mV0Nx0+AJcpRbbiSfNy5HlTAZjX6JNi/0oGze+MoztQyXT2nM6CyIjW+k
2ZUBudZ8+tplQ3149VNURcSRt0dD3RbShI1TNYML+mhTtNsh9FrqwPW+YXmUwHQ3
YjurtEQ86wzdmNdu2g91A6JS1fva+qMBmHphcDSDohTGwEhytDk=
=sdhU
-----END PGP SIGNATURE-----

--=_meinfjell-1981802-1795955074-0001-2--
