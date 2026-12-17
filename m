Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524123;
	b=lZWEZkuHETuhYWHI6y3QGrgN/fF2t8PuA5OYwLFkqZlhH6hCihpiynXHlELAfvcMIm2I
	 CTVd2ouZnGoXA4xpLIop1pAk08u3+59yEpVkyz+3Iyei7i/IaBAZT25gjIeKVRRrBQR1c
	 15RD1XRfXDC6qjUJnmGXxsuAKQ5VbBWtqS6n7iuS9stQIZwk7xa5trKS2IQROJYlJKbS9
	 BYEFxzuNZdPLaWpVPaDacqampBAr70+WbNm7RpAhyfvcvaZ0EfnJwALoCplFy5YAHqfq/
	 clBoEi7e2nw76WGHe6bvNvxwvQcgj7VJ/wJ+It9ifeLPiDcHc5huZRAgUyBSMRQ9MEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524123;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Mime-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Public-Key-URL:
	 X-homepage;
	bh=M7WW4RQUKvLZoz/T8mqL88FSIncNj4Rzg7SVu6NhxZE=;
	b=C9loJifouZojXVeUf7rlKDZ41jC9Dmj+aKgEmSws9ZcLBsW4PYXltatvBbUKPo87kqu6
	 3bA1K7N2oUr9AXAcZtqeuu9xAd8p7e9b3kJ9g7muwIitx50xlz/BNqqvgh0U0IX9nCfn+
	 BrvDnn8AgWve6E+YdRSf+PEdfQQ/08mI0XyR/HCxZ3CDC3434dVn3OzUA6zjTmHuGamb2
	 ql3l2YOO/V51zHGY1r5mp0Z5MizpKELJ71wjdKGWRm5cWuChUbCCkWeP3jPrOuuEKUFC2
	 SKKhUUmFGzDB7SkM4t3PMzf2PcD2X+k0S/UGVrrSwvg7qFcNjdy2po+CGCPwiBM5Few==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=RLvheo0O;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33013606A329
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 16:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33013606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=RLvheo0O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1797524113;
	bh=M7WW4RQUKvLZoz/T8mqL88FSIncNj4Rzg7SVu6NhxZE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RLvheo0OZOcWETB+aq1m0LnUn0mv7OBViVI+V8WcDN2T8qTLcp59rnXurHNirFHkR
	 Hd6TMyrvOh5DQUqGIzm+ttkjeDeQP2lpkMtcFejCNATTmW4ClUwY74CPkUYDyXWDcx
	 nKukMUvrs9Ot4yjQIG2+b/TFurC5yrfWMxlqH7wAKAgdkwQj5fcEyK68yVhkq739ri
	 cvGAVUhNSo4kNat5CwArpri74hhJ6vpprNVFqyJ/zFKY97durtqFcy3WDN6A3QoA6z
	 Dq1w9Jg7FPOc6pCyo9ykRH6ICsQ3OyOJPVhEKtqKxS3oxxvHVf5Virwv81rSp8hews
	 zdc143xWiKn5A==
Original-Subject: Re: Issue in man page printf.h.3head
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000201C1.000000006B240A91.003BFA50; Thu, 17 Dec 2026 16:15:13 +0000
Date: Thu, 17 Dec 2026 16:15:13 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayQKkT55JUD66cmw@meinfjell.helgefjelltest.de>
References: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>
 <ayNLCRP7bs6j_5_7@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256; protocol="application/pgp-signature"; boundary="=_meinfjell-3930704-1797524113-0001-2"
Content-Disposition: inline
In-Reply-To: <ayNLCRP7bs6j_5_7@devuan>
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

This is a MIME-formatted message.  If you see this text it means that your
E-mail software does not support MIME-formatted messages.

--=_meinfjell-3930704-1797524113-0001-2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Alex,
Am Thu, Dec 17, 2026 at 03:38:35AM +0100 schrieb Alejandro Colomar:
> Hi Helge,
>=20
> > Date: 2026-11-28 14:17:24+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    Is it possible to split the Code into separte parts? Would he=
lp (translation) maintenance.
>=20
> If you clarify how you would separate it, yeah, we can do it.

Some years ago, long code listings were several paragraphs in our po
files, I'm not sure how this was realised in groff, though.

I perfectly understand if this is low priority.

Greetings

          Helge

--=20
      Dr. Helge Kreutzmann                     debian@helgefjell.de
           Dipl.-Phys.                   http://www.helgefjell.de/debian.php
        64bit GNU powered                     gpg signed mail preferred

--=_meinfjell-3930704-1797524113-0001-2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEbZZfteMW0gNUynuwQbqlJmgq5nAFAmskCpEACgkQQbqlJmgq
5nCBNA/9GNSXdM2dQWLhv3AVV2AI1LkDv1f0tP91lh0wm0Z3RAYPnLxzRU32mzGX
dtsPmWftZc3fwDYwFbrvRSyWaHOeNv1yzLV54/T2Zl5ugP9vTxVnUsUhQYYUAM+e
j8WViUGb5Jd7dJxU5EEonawmFjlQbnSrXPDb/bGoWatDDc+OFuu7flwc4l1vdrYn
/CaZRgKidIbziyDYDSXKBgMz4QDJ3uelrVdF22BLVGCc37+YrWPKnTH8ukQZ6gl7
IfR/7R0UJ+nXv9U2/r0CukQodFNFvd+k7xYiS5TZzQGmHWSg+Yl2otDZGKr8huK4
8v6uPYcsB8wEHlLBEQBg2jDA/N7W8Y/gGwfKYvlU7gMDohbY5ZyS11PcRiGTW2nQ
1C+PmiBzVg5I+QtegYweIWUUYvWvvKtEQ8xOcC/1G7BzH3Rn2eDLGwUXghDl9k4K
PHqVHUZvHmLRgrsdX/WCM3/r+BL7Xm6LGCKP8SF8l9faq7w7h2nzI+aT2yrmSW0l
oHV7U405ESG2ihqX2K857OtjQK2Qfa3jwpY1zVipeNHbXIW7KxTMZkQbcVi4tbHP
GPKNe85r1ktFgYDh0x3FKi9fRKF4xVgEBJ979FRARp7oJ/kCgDzMrLoCQjhlBdKJ
kkNIInVsuzsrdUw62TwMB0NIaz8iAjhPmF2bizrs/3PtwQ8g3fY=
=J/ve
-----END PGP SIGNATURE-----

--=_meinfjell-3930704-1797524113-0001-2--
