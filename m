Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473360;
	b=3DoYTm2lLxkYUMNBSD3GUCkVvezNpSVft35Vy88h8AwSdg7rMQPe4pBRJ61M8i4K6O4Q
	 umbvOSv1wY2FbyjUqAgu4aW1Lj+CwJdEESh+NXSF7sbY+5EAgjFqejKX54XJ5ZY4uY4md
	 j/iVCbpoCLQLnX3IeF5CAG/OEFXN6q09uazuW3xPNGZ3MXQse1QIuWT2DVvqkEDwhOC66
	 cFsEfluLVRe4xBfzJ4lyG+MFbpEZegXG5PcDglIoReKv0HKbcEJiKNeBnV0HqRoMfUibp
	 BSAHek0kW0H+KEFpkrJwirrYZislerjsu7jW5ZkDHAM9Vzjj2pzFX6q9nRE8q/LObpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473360;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Kh43ekYNPOvqb8CweHPf8+szhzNc/hmB+JXB9tF4AsU=;
	b=j4xF4QwExOQB5owRy5W4AgbE6kXgViwN+FWRjA84KdSB17DsZmLAq//Fk0zk1wuXzOoz
	 PG2qS548+LFu8VncvVi7np0kr4MJ6TIlZIB7ZcJPFc/CPSMgQaHemVNzX6T442v/0diDT
	 j7dpeomcDUxmFrTloWwPqvfusDsohErsS3tOCnHVNciBqJrB03QRUpOUnpDNph+gM1wIw
	 X1XDgDNnQRImU9mOCU0BtNP9a3fmBVvcV6JnkYt2lE0SDrV8WVTKUqTiX9Y3f64Nk9wTj
	 KbhJoQIhVmbxhFX6hh+/0GFVEhL87p0WG2GONvH+0tWC6kO56bKr46Whbcfr+agO9ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXGIBzEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD646606A322
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXGIBzEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BAFA1F01564;
	Thu, 17 Dec 2026 02:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797473360;
	bh=Kh43ekYNPOvqb8CweHPf8+szhzNc/hmB+JXB9tF4AsU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aXGIBzEFDDo09RavrdufxM3basX0QZrm0Rl90l0rBGW3V8RVknIaslSWTwj/bS/gx
	 iOzdEyp9InGlCbNzAaR9hIZAfthQWIZhjJt29vrsieixKR7rnurtMVww8xFR8dLFyj
	 /j51nJr2KAWleymA3A4O6zgc71GI3aXh4YlT96PT48jCTtRFKDR99K4iZM5ahauKqw
	 uP+qnYCqfmSaGr1WOBAdbP/S/L+huSOx7xHwHPNM1BxEwgBTBFi4v+1h7N23qC/jL8
	 gSawsGboBTcbyrqUWT8HOnXNmXknT0dnu3+UgK+55+UIX6nHpobqu/hN3ZC50B+v/z
	 E0/2xtpe1fK7w==
Date: Thu, 17 Dec 2026 03:09:17 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SVE_SET_VL.2const
Message-ID: <ayNEBjr9bFkte-Dj@devuan>
References: <awrid9udZFpe8TTA@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="kgchmewvm2k2x4lk"
Content-Disposition: inline
In-Reply-To: <awrid9udZFpe8TTA@meinfjell.helgefjelltest.de>


--kgchmewvm2k2x4lk
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SVE_SET_VL.2const
Message-ID: <ayNEBjr9bFkte-Dj@devuan>
References: <awrid9udZFpe8TTA@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awrid9udZFpe8TTA@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:27+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    kernel source file =E2=86=92 kernel documentation file

I've applied a different fix:

	For more information, see I<linux.git/Documentation/.../sve.rst>.


Cheers,
Alex

>=20
> "For more information, see the kernel source file I<Documentation/arch/ar=
m64/"
> "sve.rst>."
>=20

--=20
<https://www.alejandro-colomar.es>

--kgchmewvm2k2x4lk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjREcACgkQ64mZXMKQ
wqkF6w//TKJQ4HHNCxORCLrFiva67Ww2cybfao6H96sp3exEC/aFsIk4PwkweojR
gk+cFkUl+IjSTvEZZClWwqAcPHKoHFh9j0T7xkOFPAhVWWDBu+VESJXqNw8gTW8H
QCrbVQBMp0tbh6S1Qx1e8bQB3H5YeA0dnwL2RFz2It7uF7dfAoPL/uiSQpRrl9df
kuuuaYYE7O7woHOgxhjUMWXbOb1xZl4DfECGysg7Y8e57K11eAItgONKZESX3beY
wuLC7xMksz8Wt4DePhxyCq7yIvIGk8syYum3sMkfCSPoGgDKlBS1l3LF/uOK9IpN
sDIiar0DMZsv3YY/l/w2y5k7MFGIutMgydiozP2Wxxv4T/m0PFeef+JyuVet65un
ltoKesC+yiBgKSyMHaf1+F1KBuPq2/KMnJORB6lSl/Qno0plK+RuSukrBmq6UsBg
httM2mJ5pnl/srGtaf0+nglEdUtCehUBeIy3jaqF0c0fQXcwnUd5hG+RGTubH/oc
Fw3tURAUyb8Pa8xgtX0+6VIhM6jcoi1g1HUn0XOnnO5bPQ0JKSwkEpXM66h0rgSG
a0jx2NQaSf24UR8sXsUnvJgzgCOe4mf1vD9m7sHkdsVr23S0t/dThXTUIUzGZvZc
mmLQFizevdHBEUx0muHwa5vzPkafGZkNFDTQozviWHK8RBOzsQ8=
=aS2O
-----END PGP SIGNATURE-----

--kgchmewvm2k2x4lk--
