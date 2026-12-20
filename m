Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742233;
	b=Ocq0z9U2pgLQFzwLw154hxNt8TpEd/vMGLeakVoUi8MLsQLwnK0cNDwgEpy8OuFJJMYr
	 DM1TuSJmLG4R5XuY7XNkZPMjW8ycogSQgY8bujxRXAn+BGk2qc1pIG7v5V6hopeLO+a9+
	 MCYeFwowYY+PI8DbdRSdDIxUeyFcnhSPWze6a7jNImbOXA/Q7++9puRkVYDmPUJZoYhPq
	 ej8K7QkIwRIiwI1okZcuT2M/psPegJ2uA2d9luIDAnUj0OmXpIeQylJ4RfjGovTsq9/t1
	 +5Bj3xkRxNeZxGxeyNI82TQUUygNJp2au0Is/9ComcRjXtutrAKR6SAeBllQpqs4lxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742233;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:Mime-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Public-Key-URL:
	 X-homepage;
	bh=J6JWwb/9TH+gizmPMJ/VadkYiq9i+ji2LeRUG6S3mno=;
	b=Zve8dW8OTqVpiH8esX8ei7sOlh9ZPIeVp437A9x8l7E70Uz2BA0NN2M+90EYN39yznxK
	 sjxB2+aFp6a0mHDDv9u4CN1JfiT0DwwFczLX+J5wZMK8H3cy8WORnO80vg8CG+Uxsz25X
	 4XdoTHbQKXBM/+x01lioZCFAkI4WMWv9RAaI6BQJ4uNBtT6ivzXaqWxu7HZNMRK4dRIHy
	 oK1gjJJtJZgngDyQPKTDq/bi1yoFAJ0GYmc8HfGEf6QYliyBdxjgAPSQus68C3ZgVKRlL
	 Lvy8vtQTqo+DUCu2VPn27QaLsslZyYeztdEqb8GiOZZ+LOkk/QKP/BRru6o3N05UCeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=sHAEFOXp;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71644606A31A
	for <linux-man@vger.kernel.org>; Sun, 20 Dec 2026 04:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71644606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=sHAEFOXp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1797742224;
	bh=J6JWwb/9TH+gizmPMJ/VadkYiq9i+ji2LeRUG6S3mno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=sHAEFOXpaLRXzD200YZfk8P1M6HS+ZzvRhXVPyt2PsMybPj6xinkj7r1lfN/4h+xw
	 6MUbhz0qlUq/gwh5Sxadg1ZpNDqlbwXPdrvWN3RJql3kE/ui6X+lmWmWPK/KQRpJzi
	 Ypehg7HKEsDY+9OsRSLEyjLKMwTC2U0ILNmluYL9WJR+7FzHnx42zD/aWuyviK+7cQ
	 s5GznwPFNrbNxfFtzI7Kk3+MOPf0VVeQRZ2Vo8Hd2y/obcbO6eKtKPHBzet27arGLA
	 zhv6+/vFttymflhOux/0Kc2TS7mDZySsDz33Cn44ymea2UoS+swgmXeHuBEf8QhjO9
	 SEcVMQsg6SBgw==
Original-Subject: Re: Issue in man page printf.h.3head
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002005B.000000006B275E90.001E6B4B; Sun, 20 Dec 2026 04:50:24 +0000
Date: Sun, 20 Dec 2026 04:50:24 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: alx@kernel.org, mario.blaettermann@gmail.com,
  linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <aydekKOhCk57d5kX@meinfjell.helgefjelltest.de>
References: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>
 <ayNLCRP7bs6j_5_7@devuan>
 <ayQKkT55JUD66cmw@meinfjell.helgefjelltest.de>
 <ayWs4XKDG91eBVXr@devuan>
 <ayaJnH7smW6KiE74@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256; protocol="application/pgp-signature"; boundary="=_meinfjell-1993547-1797742224-0001-2"
Content-Disposition: inline
In-Reply-To: <ayaJnH7smW6KiE74@devuan>
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

This is a MIME-formatted message.  If you see this text it means that your
E-mail software does not support MIME-formatted messages.

--=_meinfjell-1993547-1797742224-0001-2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Alex,
Am Sat, Dec 19, 2026 at 02:43:01PM +0100 schrieb Alejandro Colomar:
> > Date: 2026-12-18 23:04:33+0100
> > From: Alejandro Colomar <alx+linux-man@kernel.org>
> >
> [...]
> > > > > Issue:    Is it possible to split the Code into separte parts?
> > > > >           Would help (translation) maintenance.
> > > >=20
> > > > If you clarify how you would separate it, yeah, we can do it.
> > >=20
> > > Some years ago, long code listings were several paragraphs in our po
> > > files, I'm not sure how this was realised in groff, though.
>=20
> I had an idea of what the problem is.  I'll split this into one
> paragraph per function.

That is great.

And yes, there are two things from the translator side:

a) We want to translate comments and output stings (e.g. in printf).

b) When the code is updated, e.g. a header file is changed, then
   having this in several paragraphs is very helpful, because the
   translation "update" is very easy.

   If it is all in one paragraph, then translators need to review if
   there are any other changes (which is cumbersome for long source
   code).


Thanks

        Helge

--=20
      Dr. Helge Kreutzmann                     debian@helgefjell.de
           Dipl.-Phys.                   http://www.helgefjell.de/debian.php
        64bit GNU powered                     gpg signed mail preferred

--=_meinfjell-1993547-1797742224-0001-2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEbZZfteMW0gNUynuwQbqlJmgq5nAFAmsnXogACgkQQbqlJmgq
5nA2Xw//aQS8p7wwXzFAMm0YJXpSingOpaRQUszhm1zeNIKn6mGiKg28AyyafRhR
P9GZID4RPFceY3Dvc+h/rHXRGsl1q98OtbBlPMDwaWWnrh9e+wFQ8tILqGVYVgww
VWSJ0ttOUHDq56b1fsRVgvMvOvUNXDZRCvKJ3/WzHkuuUlKZhxuiIJahnTcaV7Z1
vPvNrF3pXlBvqEYXc2c1t1yWYsDHMBtsL+rFDyHPgdy8sOnqwFEr2lLIWYrDeRvJ
Wezh0fce2hTBUmj2uSXvxVqEKVDBYQ1/ZEo2Pnoazq4L9jIPrGWU00Amc/VoVfwC
+272sY1LZ+PKdvltTMWYFH6LuVGeP8QJ4WDmmCUrNGIavo08g8cZB39xg/RsFe0P
P5WJUli9JK3l8e3F0RfYMq/meufO71IpXjW+HyLw/HhJ6vwU6xDwQ66H96uxmOpN
Wmt1q2YRQIrV5MB5z0Sf4nE2mt6f16gcIaBnGtwyHTyyekn5qU1HjuOqT6PbIAWp
MAmJ4lvCAve+v8uP+XwGdPolUGzXxhM7omUEOZCM7lG73ynV+J4OMOf4dVdbmtlB
RO66ycKm9H7qazOcHLyC/vc6jDWaCWh+azcon7tRH/wnRqPoAnvqr9+2rpRL8JGg
bfRkZvEO3xSyx+f/tAr10JNn00Rfj6nyVl5nR5Sdj1YUsE/CV7Q=
=8FAr
-----END PGP SIGNATURE-----

--=_meinfjell-1993547-1797742224-0001-2--
