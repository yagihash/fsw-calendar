package ghmint

issuer := "https://token.actions.githubusercontent.com"

permissions := {
	"contents": "write",
	"pull_requests": "write",
}

default allow := false

# Both the legacy and the immutable subject forms are accepted during the migration to immutable subject claims.
allow if {
	input.sub == "repo:yagihash/fsw-calendar:ref:refs/heads/main"
}

allow if {
	input.sub == "repo:yagihash@1553908/fsw-calendar@542891599:ref:refs/heads/main"
}
