Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952041;
	b=Mw1R9fKUZapvgsmd7W1YdoM3r616/UMq1NK5jySlLQEmciPvpllE66OSpFw10TlJIDTn
	 yIxyzFSdmoeHVCQGPPGotH4H/iO4HABvYAxQuomDAGWGabmmCEapCFkl/SWz6Q4gxkhxH
	 Fzha9AVYQ8pqtSWhfvJtDvtV/3k0Yg4RFUhPBTyK/fIGd8/8+gCUJmtnk5UQ75sLiurYr
	 B3F/VTBaRNcoGHJlQsyDt71ynNzrpJuIKP3kWKlWZVqbM86F/k4um9ZKZ13fP+Zb/id+a
	 Q3XH2TAGtXOTVIgl3/6Abaz0fb+dDY/JjpOud2onqGHxAQ0RVUBOdhj31KPKr/YwINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952041;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d572vMxqshawlQ88STUFjxMWUKCfVxRaMkcV29XevD8=;
	b=QB9AXq/T59kSiRJiQ5J5XuklWU3lSyE50SFztEDo2JET/9gdTCMhnz41YV1BBUeC+ofO
	 DQRw7/tGS/lvi1PmCacDYVPVzyx4c7Pt6YVs+LkW4rMGqK/Yf1fGPFjZS9gi7olhtKaL1
	 ndLeQYvcOjY/tVGArUK8inLUtc82ZIKOH9q0/gnlg+vWfKkCPH+3wyxwxJfNZfM2dNRb2
	 NyvSmvjNhax6hwJrfX2kkRn4HrKmNAUvjrJlub88m9LdpbhGBZAWSwyJEE0ijP6cH7aUx
	 sp1XCcmxv3m7JL/bf3G8QyVZUp2aD44PhTXZlaB0Zp3YpSZ2p8cc6tqv9RUkdk1uxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWW4e42W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAE0606A31C
	for <linux-man@vger.kernel.org>; Sun, 29 Nov 2026 11:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWW4e42W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6AA31F00898;
	Sun, 29 Nov 2026 11:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795952040;
	bh=d572vMxqshawlQ88STUFjxMWUKCfVxRaMkcV29XevD8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CWW4e42WEQadlAsK05d4cv0dXw3F25cn7fX+LDxOZXDM6e9sNXOQeSwUXsXyj4I8P
	 OaLsisHpcxyw/BX+HA6feYR6Cb+PjlH+o2esC+im9F6E5ZHpPHs5KGoFsTGABmqo3Y
	 3Ih87jPVzAHPytLpWi9fw9FJYEhlY8001zkVZLEkW91jgun2RTRxeVcxQAjeS01Cp1
	 uclHb3pg+tLj+XUtxLLbqbqgXtC1mEVeMsNN20hW6NCZdAtANFmAPhUswl78v4z8rd
	 GYaoMrqHeuJAVVP6xLZ8VmIhzRsPQpuHQb8VpxhjLqusRExyy4BTV0rjXTa5n/1+EE
	 QjNlKjOdO166A==
Date: Sun, 29 Nov 2026 12:33:57 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page strlcpy.3
Message-ID: <awwNERqzETlYK-Mo@devuan>
References: <awrieBZoWGkUZ9An@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="w7bq6q54bgoh7zwa"
Content-Disposition: inline
In-Reply-To: <awrieBZoWGkUZ9An@meinfjell.helgefjelltest.de>


--w7bq6q54bgoh7zwa
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page strlcpy.3
Message-ID: <awwNERqzETlYK-Mo@devuan>
References: <awrieBZoWGkUZ9An@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrieBZoWGkUZ9An@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:28+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    Is section 9 correct here?

It is correct.  Chapter 9 was added in man-pages-6.19.

> (I cannot locate this man page in Debian atm)

Perhaps there's a bug in the packaging of manpages-dev.


Cheers,
Alex

>=20
> "B<strscpy>(9)  is a better function for copying with truncation, as it "
> "doesn't have that issue.  It's not provided by libc, so users should wri=
te "
> "their own implementation."
>=20

--=20
<https://www.alejandro-colomar.es>

--w7bq6q54bgoh7zwa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsMDaUACgkQ64mZXMKQ
wqkPDQ/+NfzHtEkiYt2z00mgknD5iMNwjxxLyG+NGB6ku5pD2lSjXilNTcxDhAIp
UqLjNqspJY5Ppp3k3GuLvCaFMs1Hc/cuBmCsZibN4qBNAQh4isX/Gy0eC1NltJDt
NqV4W2K1DousmBG2orB26l7FOD1ddQWCuIvtV1c0i7eTbCNV+L+RpMF3fmIaISTw
STDBN8GmUuvOSxEsCaQaxVQjNjPu0UkjMliA6pGPh6FYe6LNcM0BdWtU8uXu5+oX
03xQH6vD4WvN1HnLnJMPYsK7SaquUj6qWCTze5yTUDtP5FZ4JD6V7tREz8dmg+vC
flNjzYLqRAFLgExMa6dJPD+xnn7qkkDqsUQ91Rdc86K7qbXPNTa+6/+WaQAHQtuN
qHtLK3uJrZaZu4qRWtTXBQtWiBo47lbtdcRYy7VZioXHGW+mEihNV6zoVJxHKsgJ
mTtphBGygw3ygDaFteEtPtlXkuB6JhKG4LBH3O+iveUXz8Ty9EjGPOJOdjBgt88G
sCl8aMCmzAniBB9g7rDHRnxiOG8+PwWONfxqzPq/u9P57Krek0i1/Qo7heh+HtGs
1V6wtD4xTSGq+ZcIOYgvByGAYB3UP/Jrdza/xmtaNy3ALh2MNhp8WsVsv26811/e
UbeH09wFGobdp26cjtuWhY3thSUHjPxsN9/yLCI6wabng1ds5EU=
=Eu/h
-----END PGP SIGNATURE-----

--w7bq6q54bgoh7zwa--
