Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743389;
	b=Alo9ax62uYUE5ZB1Dqg8MKteD6TK1y32ztRU49j3Up+EMcyP3Zm7TTWYTo8CpkQsC2SD
	 VbktCchgTfF54evZvoE/wAYjYxSiFBLC2MRUz5M6fWatrAU+FuLPt5TbRTo/w8Z79a+U3
	 EnHDOqBA1CntV84NS1+8Ro+MNUhJ5VLDxawwTWZ5yUAa+fQWgW9MymyZcFZPFSugL1V+u
	 B2keI824VRsAxiJzfuWtyR9c/Xlvfn26xS2eva/xn2PzmKhoSsqDCnsjBq236U032Mm6+
	 kHsYvQDy3mWgPASDdzSrxBoj3wE0GsBqG83mHaF9KRmznnVCXuvpMdrZkPY8JP45HcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743389;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Mime-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Public-Key-URL:
	 X-homepage;
	bh=VUQAU0AwZuyEvpPi3cDJ9GwBIuGMDtpYWf6QP2rHuhM=;
	b=D3CEWee6xivg9Zr7tE92MK5zSRNNgCCGJKAfPX/5kMciigfOmheQAzGIcghyFeqGTGF0
	 mKP1x9fVLctB9aY35+Cb4U5izJTO4SXSl9lAi2VCGoCLeblAqAHxA22MjNOv6ekPUGUSY
	 DNbOd6gPqeKiH//TzhASUjW3qH3j/l3yu5qp8X/Zm7QE5iPdXxWr7PDv7VLSKLku3sRts
	 lN1QXwIIltNODDJ9Z2ZovB93ZKXwGLX+ABYuYQivWx3ZuuAS+qzP4QM1mPxYK6SoyUfSX
	 XZouTVlrnBMpY1itlYh2dcJoSRXg0fEUdsrabPd2+Y70sve+TwV/FjmACRaztscmm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=XH4yGXLJ;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E489D606A31A
	for <linux-man@vger.kernel.org>; Sun, 20 Dec 2026 05:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E489D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=XH4yGXLJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1797743386;
	bh=VUQAU0AwZuyEvpPi3cDJ9GwBIuGMDtpYWf6QP2rHuhM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XH4yGXLJWEYfAZ10Gt/OVJCI/Ryc7XRrwn5gfv84i4Xv3Kvg1uoT4F1QZrOOrj0bH
	 T2Zd2fJJAfUnte/ZvV2Qz+ORX/hBJ8TQtGB455/EAnswrBmSZ3k4DCyZ5Fd/LttAnh
	 GpDHI2Nhu6dB4dK5DDimwhGb8y2DWsuJ1EEKtejSrPAwAKM4bdUxRekZ9noXIwQbey
	 yCu7/qhkttCzp84rKRnQV8aFK0xEQLlPgHZGdQUqtN6PLS/CUwJdT53JYbOAw7xh7W
	 DEmmLvSi2c40e2ixcAlPbHin5TrKzAvvzHgIlyb8ST5xFJi88MP5nmhzVRe2BT5TgY
	 YqpnwT+/hEWdA==
Original-Subject: Re: Issue in man page fclose.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002005B.000000006B27631A.00276674; Sun, 20 Dec 2026 05:09:46 +0000
Date: Sun, 20 Dec 2026 05:09:46 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: Alejandro Colomar <alx+linux-man@kernel.org>,
  "Dr. Tobias Quathamer" <toddy@debian.org>
Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Subject: Re: Issue in man page fclose.3
Message-ID: <aydjGrl1xssg69Ca@meinfjell.helgefjelltest.de>
References: <awricU6E_acJaqio@meinfjell.helgefjelltest.de>
 <ayboiqHZRRo05bFu@devuan>
 <aybphvtt4sW6PGYs@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256; protocol="application/pgp-signature"; boundary="=_meinfjell-2582132-1797743386-0001-2"
Content-Disposition: inline
In-Reply-To: <aybphvtt4sW6PGYs@devuan>
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

This is a MIME-formatted message.  If you see this text it means that your
E-mail software does not support MIME-formatted messages.

--=_meinfjell-2582132-1797743386-0001-2
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Alex,
hello Tobias,
Am Sat, Dec 19, 2026 at 09:33:46PM +0100 schrieb Alejandro Colomar:
> > Date: 2026-12-19 21:28:53+0100
> > From: Alejandro Colomar <alx+linux-man@kernel.org>
> >
> > Hi Helge,
> >=20
> > > Date: 2026-11-28 14:17:21+0000
> > > From: Helge Kreutzmann <debian@helgefjell.de>
> > >
> > > Without further ado, the following was found:
> > >=20
> > > Issue:    behaviour =E2=86=92 behavior  (according man-pages(7) ameri=
can English is used)

=E2=80=A6

> > > "The behaviour of B<fclose>()  is undefined if the I<stream> paramete=
r is an "
> > > "illegal pointer, or is a descriptor already passed to a previous inv=
ocation "
> > > "of B<fclose>()."
>=20
> I don't see this text in the project, and it has never existed, so
> I suspect it's Debian-specific text.

Yes, it is Debian sepcific.

Tobias, can you fix it you should I open a formal bug report?

Greetings

          Helge
--=20
      Dr. Helge Kreutzmann                     debian@helgefjell.de
           Dipl.-Phys.                   http://www.helgefjell.de/debian.php
        64bit GNU powered                     gpg signed mail preferred

--=_meinfjell-2582132-1797743386-0001-2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEbZZfteMW0gNUynuwQbqlJmgq5nAFAmsnYxoACgkQQbqlJmgq
5nATyRAAri/avW3/aG3mVUarMekSVn+HnmekiHBsmBZuyz+XQGQKKlVxf+nbEVD3
fNEpdQoABMSKcRhAY53WiZNSMspctZXLQZL89K+KTfgHSaNgru/Mnj3ihnHu2dq1
Jz8EA3e+TUJA1FPVX8wpkAI7yxpyZOMwsZP3QjD9oOeALyf3mQ0xoItBhFQYwIxu
JuAKqle0CfjMbxpWkdA1Q+3nQL2OKHn7dj2aHA2JNpwBq2ZD8UEvlQcSqqqtQR6I
81hKsuzYg3NMgD7z/8hzCRHb0qukbX9Qw2GaZ3BS5xJav3OelSxoHjV2q5yqA7fv
7necNdES6vvYLHOeXMXzQqj23jRvSLBwtnRJAl3hZXeU3O766e/9GSe4MAt8wY2k
4WUDg7DMMlqQHcCamoGgdjNm99yZNPQ5RG5gy/XdMZMHB0VQKDL32rTm3ycfg0KA
zwL8ZgiCUAQM9bgpvRN8v5DLXcr+AIXr8t7X5IDDbBkep/dpmh70OlvMTgvK/1/o
pOtQQ88Ff2PFE2niqH54Bh3V69dIJVQFFCShs5yHS88f8Gkr/ZzGMMt3uC8RrTV8
/nOnY97mq+l2jwjLLz8JhMH23ctCtlQgxXnyTt+Am7SjAXsb2ZaXN76HmL7Or46+
GvePoecomLau9igSJgxYtUpzqXdAmK8M0pMdUPRJPnlXmxqZgkM=
=ya5X
-----END PGP SIGNATURE-----

--=_meinfjell-2582132-1797743386-0001-2--
