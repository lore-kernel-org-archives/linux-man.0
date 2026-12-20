Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743653;
	b=JbwehtriUIb1YtbG6ppXioEZzFM59GwvN2MHrp48T36pxrHuvep8uKAbVprDpARytsw6
	 KJZnzEWU9PTEoo5aKXuB0msxEmdZ6SAFdkYlDKEDhWiXa5ss3Q+5BDr6FETUzzAueEtcG
	 HExKuHor/ODcFsUSYQWRiZZ5Ji7i8mQcdfmACHQnACYUIsC7jb2GoJss48DSt+iI6X23u
	 MbE0QbAClqx8rPyqI19F636/ofTxYuakiJomg6OMl2k45u9l/SoqMO7C+VhLxdPQ1kvMF
	 BP0EST4BCmqEdH/Cv/KaixLgTWz+n0VKr1WUHpn7mAKimfUITpOA3MMfftPS+LDr8PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743653;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Mime-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Public-Key-URL:
	 X-homepage;
	bh=mXUVWQ9m9OXgu4e0N/wi0zvUFKaAtIAKjVna9DbTlWo=;
	b=dq4crVIJs3xvca423Lc9BEiMtC+MXe+4D2tPEahsYR3uaB6oFbkP+hdXeVCN2io/LcbF
	 dxpkqZ1UPjpsU+0IhCyKFAQMXW38x/9wc6u3nuZo54Q3RF6CK9Aemwszx8IVHxRpaOXtd
	 XqQqXQswISNnU4ahIxI87C3acF3l5mE+YAHdAFtxTAm//3Z3dJC6SVYz9OQqyWkjjSWeA
	 EFgHrwLNekXNfZh+F+IXiRPNfUr0xKZCvL4JQqkvVObSR4SoXSTN8HU4/OBo6S4aKa1is
	 S6JnNyJA25Dy9ybpA7vx1QZw2nJ9KUchOfo581ehmDTrvDkRRirVfC9JLxKs/8AoLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=C1VCEa2l;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E56606A325
	for <linux-man@vger.kernel.org>; Sun, 20 Dec 2026 05:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E56606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=C1VCEa2l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1797743651;
	bh=mXUVWQ9m9OXgu4e0N/wi0zvUFKaAtIAKjVna9DbTlWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C1VCEa2liNgX83U4ukDmuNdnnscSocKaOYGwgfsx72aL1XgVhff8CGsjIDPJOwHF9
	 WarMVS4ZFCe9Jg8bppH+9D+aoXN9FvlYwEX9nyTdylWkPkalUK/QxUMmKc/9cxqQyW
	 +843pta3YD6l8R9PU1WZsYddgSiw003SHLelF2XozpWzvhZ90zG44GtOP0Pyb1Izzd
	 7+XtA8CVuyLUBm7thMItoKAZhz+RFFvj+6dG93Z8Ynmq1KtSPUEX/RyT6kq4P9wI8a
	 1iDcZ28PBP+C/dcN87FHHYpn+t7iNkhk9Si6sieB2/aJDHmavP6HgzcOuUgweX079T
	 7QGdDZg1EyLXg==
Original-Subject: Re: Issue in man page io_destroy.2
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002005B.000000006B276423.00296AE1; Sun, 20 Dec 2026 05:14:11 +0000
Date: Sun, 20 Dec 2026 05:14:11 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Subject: Re: Issue in man page io_destroy.2
Message-ID: <aydkI5MSNFX-B9L_@meinfjell.helgefjelltest.de>
References: <awricoQ0CNARgIaP@meinfjell.helgefjelltest.de>
 <aybsZh9oTRFk4q3D@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256; protocol="application/pgp-signature"; boundary="=_meinfjell-2714337-1797743651-0001-2"
Content-Disposition: inline
In-Reply-To: <aybsZh9oTRFk4q3D@devuan>
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

This is a MIME-formatted message.  If you see this text it means that your
E-mail software does not support MIME-formatted messages.

--=_meinfjell-2714337-1797743651-0001-2
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Alex,
Am Sat, Dec 19, 2026 at 09:43:43PM +0100 schrieb Alejandro Colomar:
> Hi Helge,
>=20
> > Date: 2026-11-28 14:17:22+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    In the synopsis the parameter is "ctx_idp", here the =E2=80=
=9Cp=E2=80=9C got missing.
>=20
> I can't find this bug in this page.

It is present in all distributions we support, can you double check?

> > "The B<io_destroy>()  system call will attempt to cancel all outstandin=
g "
> > "asynchronous I/O operations against I<ctx_id>, will block on the compl=
etion "
> > "of all operations that could not be canceled, and will destroy the I<c=
tx_id>."

helge@twentytwo:~/texte/TODO$ LC_ALL=3DC man io_destroy | grep ctx
     long io_destroy(io_context_t *ctx_idp);
     The io_destroy() system call will attempt to cancel all outstanding as=
ynchronous I/O operations against ctx_id, will block on the completion of a=
ll operations that could not be canceled, and will destroy the ctx_id.

As you can see, in the first line it is "ctx_idp" (last letter is a
"p"), while in the second line, it is "ctx_id" (no "p" at the end).

Greetings

           Helge

--=20
      Dr. Helge Kreutzmann                     debian@helgefjell.de
           Dipl.-Phys.                   http://www.helgefjell.de/debian.php
        64bit GNU powered                     gpg signed mail preferred

--=_meinfjell-2714337-1797743651-0001-2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEbZZfteMW0gNUynuwQbqlJmgq5nAFAmsnZCMACgkQQbqlJmgq
5nB2qg/9EblpGqyyYNtAe8DIVnszL99TB9hAf4h0obzm4sdA6C6QLtOxbM8VmrUW
Ga++XW6xz8iBFKrRCXkI3WAkL/Br/x7lT2DWelVgKZZkXHw89XYJCmtMKJ7TU0tH
SY3hdmja/G2F6jqD/ztDkyWWE0yNCfgt7ZHv2sM0jqG/TeKW2xc8PgdO9HtOmzj3
4BRGp2Mzt3+FzMtXRspLKLR1xySydNsLEt1mrTqxE1gi+3oJFpsM4m2RaisOAowi
j2+lMAanChQu3PxVo9Zqkyg9ubOMME9wKuPk7GAN2oursfw+u56rgnFV8i6gkZtJ
ESf0W9yEVtdnnGK9bsNQ5wjLMnLK34rIinlS4d+Z/pMIvYiD7tmZCC+//la0YCDV
77uAtaZl24hRn8RiS6TjbQIjTlbQXVkwxz8T+trrPsYO9FqM+XNwigmt2ViW6yGS
Xn43TMOj2EDExj2yStK+0Y5TbGsbf0P6Y1WWj6dr4VLc6dqPGNYkkCPAW4hTEBoA
l0UfKwGO3hoUAR9r3bKb2FrBvHolZn1dAyk0TthNT8tJpgrlRLzZWjxAXAorHa2G
PfUHWSy3SIDoVl6bLiMcKkHH1LVvY35WNnO0BjtpfuhLpGdBNkTkgfKStvQeUyxW
pqflnDwCOqaohPwA0TzfCVb4kOcoSrKOkkoZ36pbDxlrb1AI68c=
=SOm+
-----END PGP SIGNATURE-----

--=_meinfjell-2714337-1797743651-0001-2--
