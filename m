Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310289;
	b=5YqAFyuePo/xS7yD7M5XgSHwG/QQAyVESkiPJZ6LAglPfUDvYUnQ8rHJwTiXj8eo3A3x
	 Lgip8k07RoBuRDMXN8G2oKXm1XsdITVhz3RvK+IQT2NIz3BpH/Yi4jVefTwkrbqNjklc+
	 UrisK/VASh/wpwMNEJiSALjqaURizcVcCr996Q+Cm2OdW1aeAQQrnTkUPz/QhJLxJ6NIl
	 VxMV8NJnpZONjO0KV8wOtj/NJzTZP8nP+4COyAr5QLujEkN940VWHzAkBUiKuMDk1PqXr
	 KTFLy6DxWDjnQCpjHtDGf5FJaL7bG8LDHZum/S66eluLZfrIs2lN8cv5P2b5kHIJDjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310289;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tyQ5Oe7Q1+bY4cE8Vi2q1/q2zq8Dj4rQdgcoh5EGZyo=;
	b=r/K5iubq98VLGOwNpYFdvCVqVYDrVHiQFybHEu58Wk3GsJI764h+NRsNfnMDet2Gm4YO
	 kbrCC7Ss7O8jxpg74eLSHAvtqlkFc3H07a4E1nz+nEajzI33VologgzdG2/d2VdfkdVT/
	 PZoBlsOkwt0bX5KaksWMPpJkIy74/FtY7zI7JOOAZwPjEgqU+ILQc/4ClhMje13Vgim6H
	 e5fE+iJe8czP4/5BlkVaY005fPw8zvDwMgHeL5asrc7u/xTAUydRDaVHIjHp43xbX5mkS
	 osHSTBC5wrpo6+yNSEjd0sV1eYYJU1oVcz1MGBOO7QAUtKW7c/wCfjp2eO2UDOJSV4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P69daKDc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B209F606A322
	for <linux-man@vger.kernel.org>; Thu,  3 Dec 2026 15:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P69daKDc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E5161F00898;
	Thu,  3 Dec 2026 15:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310288;
	bh=tyQ5Oe7Q1+bY4cE8Vi2q1/q2zq8Dj4rQdgcoh5EGZyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P69daKDcUSy6MHrKBhH0h6fsV1LX5vSarNN5vaw5xO9xGHZm3ydfopPFJpp0sRfg7
	 y2kRaydIHmwMxUejbb96FD1MMTxocUiCZ5zV0i9R5YhnNcdutFjiBb4qlWSsQYfoxd
	 DimWNYeFiAYIS/xPdCpVPJCPX6OzljS9HT9feYTvwHKM2OWuhLDk2pLKFx9f7H9wci
	 9r1U+ugzIhEqnz8sfZNnO2fJux1OMbFepn+j19Mo9NKCSYqICASwlClrRyOj33h9nD
	 a/qNlgNnwG2jQzOuFwCv8rARWW0A+30hbYc5fLgmvQrcNJs0y3maOZu3SOJHQxaYTd
	 2kWyokujFT40Q==
Date: Thu, 3 Dec 2026 16:04:44 +0100
From: Alejandro Colomar <alx@kernel.org>
To: Yannick Le Pennec <yannick.lepennec@live.fr>
Cc: "linux-man@vger.kernel.org" <linux-man@vger.kernel.org>
Subject: Re: [PATCH v1 0/3] man/man2const: Document fcntls F_DUPFD_QUERY,
 F_CREATED_QUERY
Message-ID: <axGEoiH7XA21djtx@devuan>
References: <AS2PR02MB973752AF8D9D44AE6CB2DB629B9F2@AS2PR02MB9737.eurprd02.prod.outlook.com>
 <au8XYpm0YiqKNUmG@debian>
 <188cbea3d0c8510582d4052d39ed21914e66dd55.camel@live.fr>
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
	protocol="application/pgp-signature"; boundary="uey7xsyqwqp6u5zg"
Content-Disposition: inline
In-Reply-To: <188cbea3d0c8510582d4052d39ed21914e66dd55.camel@live.fr>


--uey7xsyqwqp6u5zg
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: Yannick Le Pennec <yannick.lepennec@live.fr>
Cc: "linux-man@vger.kernel.org" <linux-man@vger.kernel.org>
Subject: Re: [PATCH v1 0/3] man/man2const: Document fcntls F_DUPFD_QUERY,
 F_CREATED_QUERY
Message-ID: <axGEoiH7XA21djtx@devuan>
References: <AS2PR02MB973752AF8D9D44AE6CB2DB629B9F2@AS2PR02MB9737.eurprd02.prod.outlook.com>
 <au8XYpm0YiqKNUmG@debian>
 <188cbea3d0c8510582d4052d39ed21914e66dd55.camel@live.fr>
MIME-Version: 1.0
In-Reply-To: <188cbea3d0c8510582d4052d39ed21914e66dd55.camel@live.fr>

Hi Yannick,

> Date: 2026-12-03 14:36:43+0000
> From: Yannick Le Pennec <yannick.lepennec@live.fr>
>
> > Hi Yannick,
> >=20
> > Thanks!  I've applied the 3 patches, with some amendments.
> >=20
> >=20
> > Have a lovely day!
> > Alex
>=20
> Hello Alejandro,
>=20
> I was wondering why I hadn't received a reply from you in a while and jus=
t so
> happened to check the mailing list in the browser: it turns out I haven't
> received *any* of the emails you sent (not even in spam), including the o=
ne
> quoted above (which I had to download as mbox to reply to). I have not the
> slightest idea of how Microsoft is managing such an impressive feat as a
> trillion dollar company, particularly now that "software is solved", but =
clearly
> I need to change email providers.

Yup, I received a few notices that the email wasn't being delievered,
and didn't know how to contact you.  Here's part of one of them:

	From: MAILER-DAEMON@tor.source.kernel.org (Mail Delivery System)
	Subject: Undelivered Mail Returned to Sender
	To: alx@kernel.org
	Auto-Submitted: auto-replied
	MIME-Version: 1.0
	Content-Type: multipart/report; report-type=3Ddelivery-status;
		boundary=3D"063BA60A52.1792840735/tor.source.kernel.org"
	Content-Transfer-Encoding: 8bit
	Message-Id: <20261024111855.EDBEA60A75@tor.source.kernel.org>
	X-TUID: yDrH6UcJ7UuC

	This is a MIME-encapsulated message.

	--063BA60A52.1792840735/tor.source.kernel.org
	Content-Description: Notification
	Content-Type: text/plain; charset=3Dutf-8
	Content-Transfer-Encoding: 8bit

	This is the mail system at host tor.source.kernel.org.

	I'm sorry to have to inform you that your message could not
	be delivered to one or more recipients. It's attached below.

	For further assistance, please send mail to postmaster.

	If you do so, please include this problem report. You can
	delete your own text from the attached returned message.

			   The mail system

	<yannick.lepennec@live.fr>: host eur.olc.protection.outlook.com[52.101.103=
=2E168]
	    said: 550 5.7.1 Unfortunately, messages from [172.105.4.254] weren't s=
ent.
	    Please contact your Internet service provider since part of their netw=
ork
	    is on our block list (S3140). You can also refer your provider to
	    http://mail.live.com/mail/troubleshooting.aspx#errors. [Name=3DProtocol
	    Filter Agent][AGT=3DPFA][MxId=3D11BE623B77146601]
	    [MI3PEPF0000855E.eurprd05.prod.outlook.com 2026-10-24T11:18:55.917Z
	    08DF311DBC399C01] (in reply to MAIL FROM command)

>=20
> Thanks for the fixes,

You're welcome!

> and sorry about the accidental silence.

No problem.


Have a lovely day!
Alex

>=20
> Cheers,
>=20
> Yannick



--=20
<https://www.alejandro-colomar.es>

--uey7xsyqwqp6u5zg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsRhQYACgkQ64mZXMKQ
wqkFdw/9HVikfOkM0U9xSZzj/3zgG2TldaNBRv0TVcXWdVlEdRcp+tPQWp0PGjRx
TPu9qeYirjeqcVGa7FFuqaU2nnwvaSUiEzdwO++sG28+qhJAi0cAPSjJkuTenpmb
d+v2E0VJ4SQbkqCGcaiA+0ttEtqCfI1EFuYHp5SuyZDBZMKQhARHqawownpHIbiG
qH38LwtcVILzNUMCYaLe6YNSyauKymTsVuH41lxod+I91/AsLpHaKofRdA6EbZTC
qFHkVp4La1CxKcfMhDgXTCU6r7aq/Wu+H+3BSEohLsQtbidqa1gsrSegOb+0rekX
xQ7OTfgc78pMifvFLgaVHeLce6bAtZS155An62lmMweFMEr5twUD9lMPfDz++48u
uBJwgBsYWpf4lM3Yv11F6tzPWlLLl//098HDV60u6aF3ynpWd/Mjq8V8uLdScY0x
YJwII1AMhwQo6hoVB4+91HeTw0IvvVaLSUmR6fDunVyjeZFePE7JnDe+InMTHFN6
Im+PpY0UjSszAfPK6zVH6V4GCeyNWJi+M6xgScDXIN4V9MIr4kzHxxozoq4ea9cY
+zrrdIGBkvXsq1jZG5JG+LGW3EZkCwq4UPkXxxecekItcIxFcwcGPFnjwbIe5GPJ
chyo30vAfmOURT7blT4a3w4VL+URr+jZHt2U+h+wGdnEj5BS6kw=
=SbRG
-----END PGP SIGNATURE-----

--uey7xsyqwqp6u5zg--
