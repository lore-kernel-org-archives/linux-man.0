Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712672;
	b=HwY25qj3lmaE2ZzuTMhRfqth3QRfDEVwau+V5V1NkA58+ES+0ixHCu7X07PsoLOGGCWF
	 T4BOuBKkksdy6EpkpknDQanC9JMn2xaV2arF5gAcc7lue3xh7/1M7Eou+1bRrFWXGX4Fc
	 2AktAMzTNFcDBjd88wLmSTLEZePnRuVv4P9iQP5JlGgfqrN0p5bwvENbqlrVO2ymoBEzM
	 WGNbZ80VOazQtWixLmp3BCMSV41ghJkQoBKw1svZUT0riyXlX1NkbTnxahIpONNGYI5wR
	 6pasoOuCcY4+vN/XVQC0KNN8sHDE+YhnOuHOBY9r0YbGilW2hIebD8fxDHOg+Q+kMkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712672;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=slI11PE3BqlD1+HwojPLO7VLnhxhVcRhljTzHxCfNNg=;
	b=BSrv66GNQ4ksetOzbbHnwXExN33IFs6NtFZlaruB7TeLbd+5E+U4+ZxYze9fNdHmZqmF
	 sk9Z55WKZBa+K4nOpNbqVf0co3RSpyHiq86lL+Mdv/pFG/kneij6ULwmAI8stUtYeogKN
	 zIXBj8RJmlGdyJVlAtqbfFuS+stLzW0HWPf0Z8JFo5xLp2SEY9NTvVunApcTtuv55UreN
	 m8c1y3ND3DsWJmhKYbMU4RC8igp9sK7PkMyZ8EBajSHe9FhBRn5Op2k9wFb86GazIdNbB
	 wxvZOC0oiz4l2cwP6/j3Tgy/91czPv9J92Phz9p73/HYiq0a27uR5lMw+kUlP1spu+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR18Fpwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F3F606A333
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR18Fpwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E8081F000DD;
	Sat, 19 Dec 2026 20:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712672;
	bh=slI11PE3BqlD1+HwojPLO7VLnhxhVcRhljTzHxCfNNg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VR18FpwfFkGPCJ54rqUML1V2MLnlOakCrxeK2vhfhcDhaRkveNs7kOdWaAosbc9hl
	 t8zbvDXCUhNqWa3/vvCOfZKSiWSwYzYhLT3vGVUJVWSmkRkXnAf92vVYanNYHe5Lot
	 lZjPLV1ZRABqTo1u1cT3u2VwVl/pG90z8T0EpaZ/Zm1R+mwfPUh509sE/fgiiNur77
	 NVejV1SnwPLpyDMY0JZ+k0g1G99DMA+3fUOTs+EmsXWAoioWOCPBBSx2Q4a4dBge1v
	 +yaPyCr4nc24A7BOImy/7qub9NdRt2Lb3W83Q4+gLzPQVJSHI5/ibe39psFR2MbSdT
	 0MIIVTUsMg4Zg==
Date: Sat, 19 Dec 2026 21:37:49 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page hostname.7
Message-ID: <aybrE5e-eqKDVrmv@devuan>
References: <awricigiWEUvuqpB@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="z37xjtsjijn5mfpo"
Content-Disposition: inline
In-Reply-To: <awricigiWEUvuqpB@meinfjell.helgefjelltest.de>


--z37xjtsjijn5mfpo
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page hostname.7
Message-ID: <aybrE5e-eqKDVrmv@devuan>
References: <awricigiWEUvuqpB@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricigiWEUvuqpB@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:22+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    http =E2=86=92 https

Updated; thanks!

>=20
> "E<.UR http:\\://www.ietf.org\\:/rfc\\:/rfc1123.txt> IETF RFC\\ 1123 E<.U=
E>"
>=20
> "E<.UR http:\\://www.ietf.org\\:/rfc\\:/rfc1178.txt> IETF RFC\\ 1178 E<.U=
E>"
>=20

--=20
<https://www.alejandro-colomar.es>

--z37xjtsjijn5mfpo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm6xwACgkQ64mZXMKQ
wql+ghAAu85rRW+4jiPDTCgYF1mu4j/sutXN/ZrXY5gCI+begJF5jsbC1+9D4GoQ
1jyM7uU55mIRdTbmSde4vZ2qyWppzyKMsduAHmfjIKUP/hEvf/bp6wfQ5cA9l6vy
Hzv0kLESR1v5YWEPMwO1i/tWF3yHO6oH8w3EyhCCTCpQonhdb0TV/KmauEJ/rwTt
p6ZC6AUjlqLODXwVdlfC2vh7y57Q+ado37/WeJjWCxVnT3NJZPiYRGfHt6mCX3nI
X/9GMKWsLKPIKkCl/cvfc9gcT3Ep4+/iQ3LXQ4Fd11qbECAmDzPaPZd4Rc+l/SKS
6DYl75qgFXbKr1Hh7AW69ntob5z6uUS+wPuoACRda6lIc3QWGIUXOdIiHuvLJuGD
3A+Zsvz8kPMLyg9ooJ8JlWJ1Z2HrXVXIE4JZ4DCnw8vfBK1PRR8nDnEoRC7OAIQY
UuSs3ecKSwnXjyPApugkMWxlTuYZHd39YFe63zrJJ0SjHe+i/r0wZKLfnsaDarUZ
cJMQr5MDSUviuE5FAjaHrGPg4D8lGb/gAQESjjwpIrjf5oXTVeCg+j4RHUwGNkLA
ConKDNR4a7oD6U2bpx+IB/UIukJ5dvy3X9Qt6AMp3V8Endg8MCVvP481k4boyHqk
LCewpmXXvD38UuCJuQPw8dp1cFjJl066qnObYzi18/1y3jvutJg=
=vwJw
-----END PGP SIGNATURE-----

--z37xjtsjijn5mfpo--
