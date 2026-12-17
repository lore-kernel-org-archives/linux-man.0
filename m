Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473570;
	b=ntD2Wl08XATC6muQ74/L5++GIKehgK334W+b1GhAHpDCortfsaWr/YVxIw4rEENBvh5r
	 It1mRWoIaE6SlC72c01WvY7ATSFibjErqWQlgF62RsTMvm/wxDqVzKmAifW1mjJW7dOv7
	 FwivTKY3yWUZx0i+kQ8oEOsEelBNo1STyJIUOc8ebBOWLq/Ee39F43+jfJykNKaTL5f87
	 qkLxykr+X/jrgw0tZKS9dOcT3o9FlXqFtZ0gDhGhfGh1bkLrdnDvhJJRanHipN7zyfT1C
	 jeRKvGB1mSblgJ9OgsQrswCgpGnkjsKRzn/oxzE3FWEZAmZySMUC9myrme6Ck0U4BeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473570;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JdflXSrNldtnSexMnnfMCFfj7WopnXRH6TZREjSPPpQ=;
	b=Yab1w2ClHXv87uR2tkn96RGmZVbt2xtmLpy/n3F02mqvMWSjgxIENFjdkcqvllDpaRWa
	 JEYJAiBrgeMEof0DxvGC+NvVaA4DI0FiMe3W3C2ycSeSLU1Tiozj8paRECnRakVgE8ByA
	 aQnCU+3pr5WRIJ1KC0xytOAJda1iVVhfW9Nfwgv7QH96lm5YptnXID0xms24gAFluezRJ
	 kqZMVkW4xndDA768jhJCx9wlfPg+WtFE5keZInfD1EPaETmTeBwscsdO1Hjr4BoW5SYM6
	 sSlJjpQS6+6pTpy/mNR7V8QFcCLN6vM52Wx/Eojh4sUEUQ8ubs4mg8OgRldJt4gUBBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+5EzJ3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8D1606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 02:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+5EzJ3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0B71F00936;
	Thu, 17 Dec 2026 02:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797473570;
	bh=JdflXSrNldtnSexMnnfMCFfj7WopnXRH6TZREjSPPpQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k+5EzJ3c31ftyhj0dAldMFYWhcH+kJ0zGm677cNbEn8cuorkRxVYmlVamisuzeQqI
	 5FBLCYZ73K/Ezvb34fLV15Ro6PCtCXnGcoSktY0EntwEUaE3T6xv9fq+8rjvuJKaKM
	 udJZjWtXEXIOEwwhXPhtI2x91ZcN0N+fFswz9dbG1+fYyNp3vaqIbEsnOmLna8Jxa8
	 8NTSlKwZoSujWRyM2uxc/TNBZDkLGDhISFyNC29DbANIdwXb4ajJCTkgxGrR4ycVR1
	 1cnbg3A108p4TvolPuVAphXs0Llm7mWlI3vk8u9ZkxaX+qmVFTwXOCMDouvcT9W9Td
	 ziXUExVqydJgA==
Date: Thu, 17 Dec 2026 03:12:47 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_UNALIGN.2const
Message-ID: <ayNFGO_1woQmr8jw@devuan>
References: <awridii6tcjqG4tb@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="sgb6k3lda6prxcau"
Content-Disposition: inline
In-Reply-To: <awridii6tcjqG4tb@meinfjell.helgefjelltest.de>


--sgb6k3lda6prxcau
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page PR_SET_UNALIGN.2const
Message-ID: <ayNFGO_1woQmr8jw@devuan>
References: <awridii6tcjqG4tb@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awridii6tcjqG4tb@meinfjell.helgefjelltest.de>

> Date: 2026-11-28 14:17:26+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    I<arg2> =E2=86=92 I<flag> ?

Fixed; thanks!

>=20
> "Set unaligned access control bits to I<arg2>."
>=20
> msgstr "Setzt die Steuerbits f=C3=BCr nicht ausgerichteten Zugriff auf I<=
Arg2>."
>=20

--=20
<https://www.alejandro-colomar.es>

--sgb6k3lda6prxcau
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjRR4ACgkQ64mZXMKQ
wqnRxw/+OVY9SMTUAClfvlEta/hI5uSjy/VV+W2TFlg1I6v4ChC3Lh/EodnDtedn
ZQku1PEX4pg3i5lSzw+C2V6RzjiDHyIfHENuW0+PifFZotoLGcpXBcymtbcZyisr
VS9rOVhCmM7zdU8eWRRZGeIomEVzytEvqcOgP353Cz/JC/QkFqIw8ZL6TnoE75cy
jTf7KY7HgtDPWjNRcV+0LB4W48A0O+5SF/DmgqeMojbpQ9nCDP4mZWZ7UfLJOKaT
YIRkZX4vUA4/1Nr7Aj57EUequpstW04yf3MfOEV/S4yQZvRkmnecUCqHt/4sTmmf
lMqxDUC9Zk7ZCjd50rFeui/yw/Bo/Xigdc5LklfMzEKLQZeFfKsO8fsacYX32Y/u
endyA1vtjSV7rWF0VS78dA8q+TIKGlqalCczVnFzts17BQHt1lvhmx+2ndS6Q6j6
LsJKlnJoI7w6VgQ0e2cSjcCbF9yDE4t0y9r8kh4gLFrXGKTnIwKQyZcIUpQUPvvy
wYopWbPmG0W9jAGt1qp00TSfPPUoxQve7630wYoW/rCconqn8eubU/AkDAOHqxIm
ZXq0C+lkKqpwbY9ZJ4JzCFuw6S2PnAiXhQJG0I0NaB58jkAkmwSC3tRt/m4pBaqm
LqsUISU0WIdGsDwErYgBLUhHmnnuzZXJyMwcAUWvOIg/e2+yAPM=
=yfiI
-----END PGP SIGNATURE-----

--sgb6k3lda6prxcau--
