Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742806;
	b=KeSc2zC1SorzL1/mdm2R/DnZfQhurD1KQbz5h6O/hSaxWANKIfCMYKZQeP6E8rd5qihf
	 RKnkxorOZbgMWAltce+Nje9I9ezJIU0249+1ffJSWaXS7p2+RBB3vmlUlDC71P7K0LRl1
	 /rmka7wRTY1cNb8g/X5trh7loKCM3I8BJkl/OcZfFV+rL23G0hNcopMMUknQTD5rCbUJS
	 yRuZyQSsfnfRx2enU8pvtDd/qz8rWq0wXTk5t348E0YtqnhDKYx1953GQrMsEgxFtK1+t
	 jdVBjoQWv859w0gDhSIwWFPlrOTm53CDdidwJdoqRvIAvsxf/tS3mHiZRzmpIpt4PuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742806;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Mime-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Public-Key-URL:
	 X-homepage;
	bh=GYHQM3N60gq/swtnev7NVjUkQQYAaV5L+dNDD3MocwI=;
	b=XTj76AqVTEwUDb8zxD+/oueWucd4NPGL8XWaW0gn8cKaF4gn8jdSDr6BrFwdKPXIgHIw
	 5ujQfMoeGATm/l8hzlE6DxudC4uKyp4JVQj1NPXkpyy5NQC67hA6e85Lzysq9ueLKiFza
	 ATjorGhLGhKuHdqu/GAf2x3hNWXk6uKNNJEvBaodeqOPHZlyzS+Xrw2sqPyCy5G6+W4UH
	 5eIN7MP7HYrX2MzCeztJcbuoGcEP1K5MIGob2+6ULLzZd3xMrLuOtlqqfxdcmJOR4iV8e
	 GkszA6ZwbKIsmZ8NX9Uoi7i9ZNsj4NzXaazJB2le7D5jfS14FtgNVc7AJhghpvfJPxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=WKZDQp+R;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6893B606A325
	for <linux-man@vger.kernel.org>; Sun, 20 Dec 2026 05:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6893B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=WKZDQp+R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1797742803;
	bh=GYHQM3N60gq/swtnev7NVjUkQQYAaV5L+dNDD3MocwI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WKZDQp+RXv8ru5y3Y8ch3WJdKBb2sSGPlhBlQl13BYHOvFiOcyufQoRz2w5iKffLy
	 te+Llo7wvuoq4EZjZBTqCD5nNQFO8SXS4qM+w7Dr6lBmMiKoA37S+VGvkq+poF5mf4
	 xgIUbEGDdtpBp46Kcij/1q2201MouhFTuSWPpCGsBaI76IFXdphKS3VyKQsNxK7X8e
	 3Hzfbdk6+pumN0aKR6W1QwvJ40dD036aTsLS5BFVuBlDd0uw9KSlGiTJSvlN6fdBmC
	 ZTNs4lUg8u1NdopkeQVJTjNwmVyt3nR84WTvr+3S7VaJ23qHUnmvOJFL1f6dURq3YE
	 OcrFypFwgKMeg==
Original-Subject: Re: Issue in man page feature_test_macros.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002005B.000000006B2760D3.0022EAAC; Sun, 20 Dec 2026 05:00:03 +0000
Date: Sun, 20 Dec 2026 05:00:03 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Subject: Re: Issue in man page feature_test_macros.7
Message-ID: <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
 <aybEKUoDhzo_2Pj5@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256; protocol="application/pgp-signature"; boundary="=_meinfjell-2288300-1797742803-0001-2"
Content-Disposition: inline
In-Reply-To: <aybEKUoDhzo_2Pj5@devuan>
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

This is a MIME-formatted message.  If you see this text it means that your
E-mail software does not support MIME-formatted messages.

--=_meinfjell-2288300-1797742803-0001-2
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Alex,
Am Sat, Dec 19, 2026 at 06:52:08PM +0100 schrieb Alejandro Colomar:
> > Date: 2026-11-28 14:17:21+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    I<-D_POSIX_C_SOURCE=3D1> =E2=86=92 B<-D_POSIX_C_SOURCE=3D1>
> >=20
> > "Equivalent to I<-D_POSIX_C_SOURCE=3D1>."
>=20
> Snippets of code are formatted in italics.  This is correct.

I'm not a programmer, but this is very confusing, because usually this
is a call on the command line, where you would print it bold.

Greetings

        Helge

--=20
      Dr. Helge Kreutzmann                     debian@helgefjell.de
           Dipl.-Phys.                   http://www.helgefjell.de/debian.php
        64bit GNU powered                     gpg signed mail preferred

--=_meinfjell-2288300-1797742803-0001-2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEbZZfteMW0gNUynuwQbqlJmgq5nAFAmsnYNMACgkQQbqlJmgq
5nDblRAAhff36mCYfcn8UPnPUi+dzUne2U2VTs1B/Eqdeqkt4f0hVTMRNtnATK/f
keseRApLey61f0fDSlqH2MtqozhhQnsrsULHr30SWu7fYWT3xD0umCy3pXW8tKbn
VLg4ETAe+vu8N84SozjV0jo9HYzkLzotzOXTn3hranbC04YjGBQdqHUH9isC5dZW
cDJm9rHHUF586yuKoe0PUGHmLKpxkMYIdZNhZLoaMyQOUa5CC1p+zQegXeDHLseY
bYJWOfdMkC34zJfuAlncOGblr9Q0J6vAkmTKLi06NAXsp3nsBcug9NxGlHz1Qout
094H5ZsT1wK/Nq+btMbZk5OfRbdlV1JJqUo77dBwJOQWhaIUOHV3S3C1g1Xmgcxv
3zoooj1DMO1rBALIhWYpP29fVIG5LbQABit5ImKONfd9dkXP6vQoZ1CYzOYlemK/
TWlrmucoItWIHMr3f/l6xhAd3kvoMz7ztyLzBjCQO6k7kEy+8EKj181s65W9cVEn
rKtkGtQ1BkI+DIk0byiLdt77H1rma+3GcMQ6pZa0812qZvQiWf2FH06kz4Np9amI
2my5aFd83Sady2RwcCflGPrVPxqdGOwRX3nVPVFAzUgfRV3Qzfy/h1Qvd2donGG5
+KFDsA4edMabCbf2q88NJxe0OdZaA2xn9EX4qZhs6JDrm7pwEGg=
=qnGv
-----END PGP SIGNATURE-----

--=_meinfjell-2288300-1797742803-0001-2--
