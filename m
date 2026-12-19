Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711874;
	b=hS4YnU+I8UjZA2ObZtD8KW91HDJd9nM2pkHtLESPIlmxNN4ndKErLj0iDzkQuSLKVSAO
	 KawTvlataMPfcHLLP+VcsQXXZ5J4Lkw5iy+cnLfUe9okv5oCVPztlXRQr0/Jf3fEsoqNn
	 Y2h05vJfMJddePm7D9eQ78ofhJnvWMHEvaouWFXSyfTFHb/ZJmBDdGAAoLbWsABu51tKT
	 m0O9bN4SOPvjvmwCOolbby/gFFGU13rjkZ8veISiuCULwK6ZK5Oxcd6IF6xLDDi0qjwyT
	 lpHB6oNGzgT8oYYf3P/Dgrht1Aompk/C7lXt/nsdr7o5Ga+m1Tri7DIjkEYhv/eL1gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711874;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y0XljYouAd7IXSDl0ygzsYLvgDfSHKKecr9Myyjl+D0=;
	b=dY4lyJbJIeg6fjHIBxUzjhugBRz1cLa/m7IfQeq7rzuj9A8U5iDjNKPTQGlfisDDkFrT
	 v5QB9KXPbEHep8JIhId2bVy9q4jkFGeE7jXZwZXRR/af73D44iBGe+s8csQ/MvehM2hcG
	 H8Yt0/kGMo7Hv900jfpfQrxqInxUXpysmiO3j5xvSCHo1lv3BrKpTvkr75dBOicI1lvBI
	 erF6aI5l2Ps3QQpwZvo9BXeZce5tOgf3SF8n3FpqZ4LgvxrekGssSnz4eUiZVeiSAcKnK
	 agWCh4c6jZhmgx1Zys4ahgsrJ8wOsT8xQ/rN6IRcfM6cLvTgaaDcErVi74cFtgm8UgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gi9OO3ix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4506C606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gi9OO3ix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECAD81F000D9;
	Sat, 19 Dec 2026 20:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711874;
	bh=Y0XljYouAd7IXSDl0ygzsYLvgDfSHKKecr9Myyjl+D0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gi9OO3ixNDVzh3ppdD2RR4/+j4QdubxrDbMqCsem0zNLPZXZCnttz2+wq+TJZS2B8
	 1n23BtVskJGzxOxmlQIRzDNk0xAEDeK23QAw26loTKsslDX1sLW/YkVrkvkKBCPAg+
	 RzkZuIh+4vkt8x7wfaW1Potl4tX6CvnR4rYCtiVSVMnSYn2jIlIkn5Gp8UL+7ipHdh
	 DnnP5XV3nmuIF3POJoz/zeKb3pdyHrQOaG46dM/BxEh2+jgKTtxv73KSUY7wkHKGNJ
	 ZA+BO5TO/yNH9W5EJQFfDXslKnap4W/0qQ5WQhQOx4w2D9TyZxPMc+bhVSvmOrmPAX
	 Fa+r7gSGPW11w==
Date: Sat, 19 Dec 2026 21:24:30 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page fmod.3
Message-ID: <aybn8D8cMrODPr8y@devuan>
References: <awricdBNlfG3QpgX@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="5pnnqwhr6blswffp"
Content-Disposition: inline
In-Reply-To: <awricdBNlfG3QpgX@meinfjell.helgefjelltest.de>


--5pnnqwhr6blswffp
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page fmod.3
Message-ID: <aybn8D8cMrODPr8y@devuan>
References: <awricdBNlfG3QpgX@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricdBNlfG3QpgX@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:21+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    372/360=3D1.xxxx =3D> n=3D1 and thus as result 372-1*360=3D12 W=
hy is this 348? Running this in a minimalistic c programm confirms the resu=
lt to be 12

Already fixed in
346bb648cc96 (2024-07-09; "fmod.3: EXAMPLES: Fix calculation").


Cheers,
Alex

>=20
> "The call I<fmod(372, 360)> returns 348."
>=20
> msgstr "Der Aufruf I<fmod(372, 360)> liefert 348 zur=C3=BCck."
>=20

--=20
<https://www.alejandro-colomar.es>

--5pnnqwhr6blswffp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm5/4ACgkQ64mZXMKQ
wqns8Q/+MlOi1Nn96trp4WIFgOChuC0e2/jHJNPrWyPw6/AXKEIp/osda0TXAGtr
tBlNgcYzWZdorz1orx+TMzIr8u+FmdE14A1CMuqZYmFmsQjOIKbaIq1QvUnwQ2dC
SW+VdnOtn2cFZaQCOfAHImhazHswaG5OlCFXGPFzzzx/p0oNKYzVW8VJMRsZRRcR
cIym9Wp79kkcaXraFKtIcTrPmS3XmxDlKd2lOJ81OapT5n2D2AgXrnnP2AKVVGhZ
7GVJBrNWxqhpBblm6pJZDirA7tuihq6s7XVmhJstH8uKqJ834H8IQTd750GhthQN
67rwZDJqGULXxDccg5u+wRFmajzc/TnlsRnpUWOa/e/o73dB6NsmPw8eBSMo4YLZ
rtQ03+mitWVJDGueZBHy+bYSQchhwhWcRL1ogl9S3AMgVzCxHjuyP3gl835bXpkV
1z343W3A1hF2lOyfsl347p9ROijjYrN7fR7xonHR5OYpF/NddlZqcB/1nC4aaoVc
yqi/HKTgg7MrpeMMRo730KNgrQFWDloiTP9JnNvyG64Me2S6DhN7Phqje7COi0yZ
dcwdH/zDARwY2qPXu2wtUudQhmfrtCYHhWPB2xNmIzqOH+QkQ/QNWRPMDBjLM2gv
thUwSDKFK830bAhfDTY0VzE0/cGVlmpkDLRzZCfu7Zg58SQBA8A=
=d3Bs
-----END PGP SIGNATURE-----

--5pnnqwhr6blswffp--
