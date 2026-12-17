Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467229;
	b=pIErxwHDu4H6yKwLXYIGl8Tf9mDHqu6D+yBiBjperY+D6VakSIcqZNrK0d+lREPtZMqc
	 eYdXvSIz8tlVdrdhzUdgMeVw03zBv4+usyzYpIMVKUFdJgxYL/ORRVUtVLtwwsz6h5pxh
	 RkE6nXcxcaSamw6m0wEZKpSU4WoyBoRn1bGolgQaWAgeIkgO0DkwypTullJI3b+rSTBm4
	 h8beOIL7hx1uAPy4GBDJJx5gZpeNMdkZuduvy35bojcI6ZA+mN8DYnqATroOeFlZGvPrx
	 VBmfh7mgi8ZipFl2vZ8EXZ37zmwYfivmaMxlBvG1+ykLh4qqYNlIilz9qnunB22OQDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467229;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=brzQEccwSEI0phEff7i8S1NhIUZDLbN3yMiS3chIP4I=;
	b=fhpgtqRjjbAmhAIlsB/w64Eg6GL/laddV3d5YIRRvI9C6KLAF6+GKJ75QdQDVWTvf2Jd
	 1pmKjwQDHK1RQDufdFyEtSQD0CvcOGXfIdyj3yTDQ2GJsa6OY1xu6OXjXbSDZHcsq52go
	 O20VGCqO+l4xFi+et5ws9sCdqhB5BdplI1bmU8paoxXvo527ErhmEUPjIRrlPjXVrjO8B
	 rtbNUS/Dns7fVKNbEvAwQqWg3vDz54A8/GLDIfdd2D1loanrJoQIxtMjGrueJj3fmFQR+
	 aUyB3E7IMPlYkVIcT1wWn8jjQv0F+pJHhrNE863hXAg2zwk5bH/AlvyIdqsgeX773Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx3KEmcv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B88B606A326
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 00:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx3KEmcv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF1331F01565;
	Thu, 17 Dec 2026 00:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467229;
	bh=brzQEccwSEI0phEff7i8S1NhIUZDLbN3yMiS3chIP4I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cx3KEmcvCY7CGZAMApvYfWXtZa3YnATPB1U9PQYyTt3l4v7QDO3KtMPfQp8MgJQDx
	 8aIlme6W7ae6fslivB7pL4znk7uHCgQgzjyDLF2t6GC1S+RkJzgnWZsdtuR0l2nKVY
	 F8yzKNqlxQ+J/rVQXmL8pyYmjZEVzv5Dk53023DkOJKW24BJq07E6DQWo6VoaLELAX
	 PKm2QVZ6c7u0kOWSOEGo5lrnKEQIcoyR+ClFo5uvOBFts/vimq6nfvmCGhS/N/qiNY
	 SR97FQOwX1BaClEXd2v33Cg0IXFbzLO5tW0S2uDsURux0a0+3reIUVrVt0exXAngoA
	 GRBQSPJEZEzsw==
Date: Thu, 17 Dec 2026 01:27:05 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: linux-man@vger.kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Christian Brauner <brauner@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH v3 3/5] man/man7/unix.7: Document SO_PASSPIDFD,
 SO_PEERPIDFD, and SCM_PIDFD
Message-ID: <ayMsRTdprlez6bgO@devuan>
References: <20261120161202.27163-1-gnoack3000@gmail.com>
 <20261120161202.27163-4-gnoack3000@gmail.com>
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
	protocol="application/pgp-signature"; boundary="dalvaa3iitgivlri"
Content-Disposition: inline
In-Reply-To: <20261120161202.27163-4-gnoack3000@gmail.com>


--dalvaa3iitgivlri
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: linux-man@vger.kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Christian Brauner <brauner@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH v3 3/5] man/man7/unix.7: Document SO_PASSPIDFD,
 SO_PEERPIDFD, and SCM_PIDFD
Message-ID: <ayMsRTdprlez6bgO@devuan>
References: <20261120161202.27163-1-gnoack3000@gmail.com>
 <20261120161202.27163-4-gnoack3000@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20261120161202.27163-4-gnoack3000@gmail.com>

Hi G=C3=BCnther,

> Date: 2026-11-20 17:12:00+0100
> From: G=C3=BCnther Noack <gnoack3000@gmail.com>
>
> These were added in linux.git 5e2ff6704a27 (2023-06-12; "scm: add
> SO_PASSPIDFD and SCM_PIDFD") and 7b26952a91cf (2023-06-12; "net: core:
> add getsockopt SO_PEERPIDFD"), both in Linux 6.5.  They are the PID
> file descriptor counterparts of SO_PASSCRED/SCM_CREDENTIALS and
> SO_PEERCRED.
>=20
> SO_PASSPIDFD
> 	sk_setsockopt() and sk_getsockopt() in net/core/sock.c handle it
> 	as a boolean flag for AF_UNIX sockets (EOPNOTSUPP otherwise).
> 	Like SO_PASSCRED, it triggers autobind, which was already
> 	mentioned in "Autobind feature".
>=20
> SCM_PIDFD
> 	scm_pidfd_recv() in net/core/scm.c creates the PID file
> 	descriptor from scm->pid, which is the PID given in the sender's
> 	SCM_CREDENTIALS, or the sender's own PID by default.  The fd is
> 	created with O_CLOEXEC by pidfd_prepare().  If pidfd_prepare()
> 	fails, its negative error number is put into the cmsg data.
> 	Sending SCM_PIDFD is rejected by __scm_send() (EINVAL).
>=20
> 	Since Linux 6.17, with c679d17d3f2d (2025-07-04; "af_unix:
> 	enable handing out pidfds for reaped tasks in SCM_PIDFD"),
> 	PIDFD_STALE is passed, so this also works for reaped processes.
> 	Before that, pidfd_prepare() returned -EINVAL for them.
>=20
> SO_PEERPIDFD
> 	sk_getsockopt() returns a PID file descriptor for sk_peer_pid,
> 	or fails with ENODATA if there is none.
>=20
> 	Since Linux 6.16, with 20b70e58961b (2025-04-28; "net, pidfs:
> 	enable handing out pidfds for reaped sk->sk_peer_pid"), this also
> 	works for reaped processes on AF_UNIX sockets.  Before that, it
> 	failed with EINVAL.
>=20
> Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: Kuniyuki Iwashima <kuniyu@google.com>
> Cc: Eric Dumazet <edumazet@kernel.org>
> Assisted-by: LLM
> Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
> Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

Thanks!  I've applied the patch.


Cheers,
Alex

> ---
>  man/man7/unix.7 | 100 ++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 100 insertions(+)
>=20
> diff --git a/man/man7/unix.7 b/man/man7/unix.7
> index 532c50b94ec3..22fd3b3c6738 100644
> --- a/man/man7/unix.7
> +++ b/man/man7/unix.7
> @@ -311,6 +311,32 @@ .SS Socket options
>  .BR getsockopt (2)
>  is an integer boolean flag.
>  .TP
> +.BR SO_PASSPIDFD " (since Linux 6.5)"
> +Enabling this socket option causes receipt of a PID file descriptor
> +(see
> +.BR pidfd_open (2))
> +referring to the sending process in an
> +.B SCM_PIDFD
> +ancillary message in subsequently received messages
> +(see below).
> +.IP
> +As with
> +.BR SO_PASSCRED ,
> +when this option is set on a socket that is not bound to an address,
> +the socket is autobound to a unique name in the abstract namespace
> +when
> +.BR connect (2)
> +or
> +.BR sendmsg (2)
> +is called on it;
> +see "Autobind feature", below.
> +.IP
> +The value given as an argument to
> +.BR setsockopt (2)
> +and returned as the result of
> +.BR getsockopt (2)
> +is an integer boolean flag.
> +.TP
>  .B SO_PASSSEC
>  Enables receiving of the security context of the peer socket
>  in an ancillary message of type
> @@ -362,6 +388,43 @@ .SS Socket options
>  .B AF_UNIX
>  socket pairs created using
>  .BR socketpair (2).
> +.TP
> +.BR SO_PEERPIDFD " (since Linux 6.5)"
> +.\" commit 7b26952a91cf65ff1cc867a2382a8964d8c0ee7d
> +This read-only socket option returns a new PID file descriptor
> +(see
> +.BR pidfd_open (2))
> +referring to the peer process connected to this socket.
> +This is the process whose credentials are returned by
> +.BR SO_PEERCRED .
> +Unlike the PID returned by
> +.BR SO_PEERCRED ,
> +the PID file descriptor cannot come to refer to a different process
> +if the peer process terminates and its PID is reused.
> +.IP
> +The argument to
> +.BR getsockopt (2)
> +is a pointer to an
> +.IR int ,
> +in which the PID file descriptor is returned.
> +The close-on-exec flag
> +.RB ( FD_CLOEXEC )
> +is set on the new file descriptor.
> +.IP
> +If the socket has no peer process,
> +.BR getsockopt (2)
> +fails with the error
> +.BR ENODATA .
> +.IP
> +Since Linux 6.16,
> +.\" commit 20b70e58961b855e61f2c6a7a19a38a64ad1bed6
> +a PID file descriptor is returned
> +even if the peer process has already terminated and been reaped.
> +Before Linux 6.16,
> +.BR getsockopt (2)
> +failed with the error
> +.B EINVAL
> +in this case.
>  .\"
>  .SS Autobind feature
>  If a
> @@ -537,6 +600,42 @@ .SS Ancillary messages
>  .B SO_PASSCRED
>  option must be enabled on the socket.
>  .TP
> +.BR SCM_PIDFD " (since Linux 6.5)"
> +.\" commit 5e2ff6704a275be009be8979af17c52361b79b89
> +Receive a PID file descriptor
> +(see
> +.BR pidfd_open (2))
> +referring to the sending process.
> +The data portion contains a single
> +.IR int .
> +The PID file descriptor refers to the process whose PID would be
> +received in an
> +.B SCM_CREDENTIALS
> +message;
> +if the sender specified
> +.B SCM_CREDENTIALS
> +ancillary data,
> +it refers to the process with the PID given there.
> +The close-on-exec flag
> +.RB ( FD_CLOEXEC )
> +is set on the new file descriptor.
> +.IP
> +If the PID file descriptor cannot be created,
> +the data portion contains a negative error number instead.
> +Since Linux 6.17,
> +.\" commit c679d17d3f2d895b34e660673141ad250889831f
> +a PID file descriptor is created
> +even if the sending process has already terminated and been reaped.
> +Before Linux 6.17,
> +.B \-EINVAL
> +was received in this case.
> +.IP
> +This message cannot be sent;
> +it is generated by the kernel.
> +To receive it, the
> +.B SO_PASSPIDFD
> +option must be enabled on the socket.
> +.TP
>  .B SCM_SECURITY
>  Receive the security context (the security label)
>  of the peer socket,
> @@ -1255,6 +1354,7 @@ .SS Program source
>  and
>  .BR seccomp_unotify (2).
>  .SH SEE ALSO
> +.BR pidfd_open (2),
>  .BR recvmsg (2),
>  .BR sendmsg (2),
>  .BR socket (2),
> --=20
> 2.56.1
>=20

--=20
<https://www.alejandro-colomar.es>

--dalvaa3iitgivlri
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjLFkACgkQ64mZXMKQ
wqkOwxAAkuJCOSGzSp7h5evBMO0qhQYS1UNRPkmS2t6iZRF+FU/Qs8lSGCIe7NZk
M6vaVbGX/fUVM0tSJEcWhAB42Cv0CfxucCAQf6PbLVNt81oTuOf+f5XhdFnQTKv0
v6y8XvVup2xLqndis6tojfjB/r+DkzJVxKcAW2xHKM2S22MP/yZIJkS/chgF0iG/
nxvjQd1sZyyWtGfL7BB8/Bpl4GhmO2wbrWf7eJfSz6P/lNHUL4qmQkBKtU9EmZ82
5GGExncJnmYyGSQWEkV9hQDKFQzY0Gc/y4C63X7PFiGWulN7ytTVixyYJSgby/qN
Ez/NzrFvs3PdFSuAUWl0gGNJds7hLt/1N2D8yYMoHSMute0vLNgZ2UMWPtqbFIFM
eLEGEFWBbgTSuTxAb9kAt1rMvMkFfyvjjicxLGc5IfyuBzlBtkdQ3SlLPRIvRtmY
iD0P1TLfgggC1298oXz+YWBJdpexTiwNDpUstXCVuU7S40Cu+lQEfLopYHMgELUd
xH5zTEW0HRxlzQPCi1Tff6yfKmdtvQw7KFaKkNBWoI/CkKrxrVlNzHYDO1xkBT55
IQZ/tvva+64VXa/KJJ9dvulH5Fwh7oVLrrGhYhxPZRGexeJJmAQFIgF+c91+AInR
TUC3aQR29yVmLW3CAx48v3mIQ0+Jn6//loDTqIx9V/1CrF/Wuxw=
=67NX
-----END PGP SIGNATURE-----

--dalvaa3iitgivlri--
