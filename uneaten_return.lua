local P = {}

function P.init(env)
end

function P.fini(env)
end

function P.func(key, env)
	local context = env.engine.context
	local repr = key:repr()
	local commit_text = context:get_commit_text()

	if repr == "Return" and commit_text then
		context:commit()
	end

	return 2
end

return P
