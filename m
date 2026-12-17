Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474511;
	b=OUFMPwjsUNJsUiaeYElmL5LvueY99980CCus2Kj1BX3AhxblTC/ofQ+Y9b4yXt4ORi6N
	 u9/KrFx54hkSyt3Fe+/SXul4EmAPAWgwV1X7BGswetaSfm5LJN2Do9PfifTp7sMsai2iv
	 BP8/R/SwhTTbzpNLn3VS38AaCCCM5MOSLENc671wzVx/xJ62kViKOMyRC/4S6Q7dVVNQZ
	 xzq7T3nOQUE3NAM2/DX42QoetEN8Sks5I6nhpwkJXzYfb8rl+OJxtdLIyuvKa1XxQkQSe
	 7vKMniDlAulVrDxzJ2wbSndFTiSTTjgP/bamL3dlIcHZM+8L2RxfpnwKzn3d1RXwfIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474511;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hV+NWYvtCXod3+54B+cAMspPo3Dhkini/7JGvX+aXCU=;
	b=AieH2nuHpZQMkjYpgEZP4DnfwPgFI5WpdwAM4iorXiC2WUWVxB5LjJfzxnFJZsv9ep/u
	 QA3XIln65znjjoQ1XCLqIobUzC6mSADWYNtCSy+qS7wj2Tk9O/83M0dx6CbjdM41l/JZg
	 /gqGvNX1jfK8Jcal+kLeLuTYzl0wyLyzSNrrzJHfcclxKnytGceszEjgqJaQ2DowbxEEa
	 r+zelCDTc/ufdhnAqFaCgTkWsXE6ppDqO5H0FFG8R8wyFoFbJnYzUTtJdeFujjwVz9ycX
	 HtQas3Y03vGRKg6NbilWJaVs1J8y/iAt79v0pIi981ZmUWEtZ4jH7peCn481Qht8nHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8ZkULIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B928606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8ZkULIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFEC11F00936;
	Thu, 17 Dec 2026 02:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474510;
	bh=hV+NWYvtCXod3+54B+cAMspPo3Dhkini/7JGvX+aXCU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V8ZkULIN5kA7VQkYp2uQ4/m0PRlfnWtmCLGKprfZ7ACqfkdtAEdeqIwVI9TFekoUJ
	 HZpxWXMJUdbotY55hN3lvE6QANDKpjqniBpX+tmBMeGK3QxOay/TC8EPCLwKdqjuP1
	 88nFuibHob27btVGOjGtVYVd9WWsFIjPWtqYYXx3wmVqk2p0UQ+k9FuS9NVfSqraZw
	 eAdLpnf3huVNaj1j19ZZQ2dwXKbd5vOlZk9MHMSn1M65fTQ7r86il3e7w9IqDjXgpx
	 00vyYReXmoOq0TqxTypjprECEnZPZ9JpaRXQfaJ0x6KWfRbW4j3fYG08KNoO0z6qol
	 MattCz3FIKFmg==
Date: Thu, 17 Dec 2026 03:28:27 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_FP_MODE.2const
Message-ID: <ayNIvL5diOs2My1E@devuan>
References: <awridR4DdvJOykxR@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="g6bv2fm2kviusvp4"
Content-Disposition: inline
In-Reply-To: <awridR4DdvJOykxR@meinfjell.helgefjelltest.de>


--g6bv2fm2kviusvp4
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_FP_MODE.2const
Message-ID: <ayNIvL5diOs2My1E@devuan>
References: <awridR4DdvJOykxR@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridR4DdvJOykxR@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:25+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    with compatible =E2=86=92 which is compatible

Actually: which is compatible with

Fixed; thanks!

>=20
> "Enable emulation of 32-bit floating-point mode.  When this mode is enabl=
ed, "
> "it emulates 32-bit floating-point operations by raising a reserved-"
> "instruction exception on every instruction that uses 32-bit formats and =
the "
> "kernel then handles the instruction in software.  (The problem lies in t=
he "
> "discrepancy of handling odd-numbered registers which are the high 32 bit=
s of "
> "64-bit registers with even numbers in B<FR=3D0> mode and the lower 32-bi=
t "
> "parts of odd-numbered 64-bit registers in B<FR=3D1> mode.)  Enabling thi=
s bit "
> "is necessary when code with the O32 FP32 ABI should operate with code wi=
th "
> "compatible the O32 FPXX or O32 FP64A ABIs (which require B<FR=3D1> FPU m=
ode) "
> "or when it is executed on newer hardware (MIPS R6 onwards)  which lacks "
> "B<FR=3D0> mode support when a binary with the FP32 ABI is used."
>=20

--=20
<https://www.alejandro-colomar.es>

--g6bv2fm2kviusvp4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjSMsACgkQ64mZXMKQ
wqlVzw//TcfctRDLmQNXYaR7Bw5W1fZid04ZKURQx7myBF1lz32fCDQebJRBR8aY
cLzModirGtYlYK9lHxTc8y9w0YeO9TG7AsesnweMhb2Q3igXtRVApO54Oa43aNVt
2fUs7ov4oxpd0VYs7B0FNhRrRh8cqhCrbUIy6H/dS9KZfy563FaeK+WxqVYn4RVg
sFVEdk1Ky2tV2hxxS4FRhZI0umQyw0UlzTR0l1PpzidnxC6D04Qw+YmZvoEFFAHO
PKIgMrSeb7wd7ct3942tbbwSh97PwMlnB8p8WSBAFLMFb9rJumNxAurAb6/C6+ZM
CEgVgHxq1xcLNBqX+/247xdPpZ9/dIsMMIebW/zxYrB9SGrYolVCSTtBn2UJKdln
9yzfny2UNJ76wFcBKiKIt8KPA1wO84yFzd+NIMC5i7m/XxP9Kia/7O+D1132qySf
RXqS/daegkLRCrpLyPb1HlgvqO8a5NfVYZIBe8FoSTSPZ62QviAllaMkvzB8GM0V
VpPr5uwYpfDwx5rUA4CVIr9bc9JDCmrUkxA+tpDCTjqxbW0SPsgWy3MBbh65MZVW
btTDpRbg1Eb0ZQAXZ3J9Ugl/IkKj0tCuwfKSPONfU8XS0QKVGshvRhSCJI6bJo/I
sq1rvyrHOat7iYToOTdg8nnv34Sm0BccH2xJRej6y+2QNmCMa5I=
=8kVm
-----END PGP SIGNATURE-----

--g6bv2fm2kviusvp4--
