local http = require("socket.http")
local socket = require("socket")
local ltn12 = require("ltn12")
--local socketutil = require("socketutil")
local json = require("rapidjson")
local ssl = require("ssl") -- LuaSec

local TadokuConnect = {}

function TadokuConnect:get_url()
	local host = "tadoku.app"
	local path = "/api/internal/immersion/"
	return "https://" .. host .. path
end
function TadokuConnect:general_get(request)
	local output_sink = {} -- contains data returned by request
	local code, headers, status = socket.skip(1, http.request(request))
	local result = table.concat(output_sink)
	return result
end

function TadokuConnect:get_contests()
	local output_sink = {} -- contains data returned by request
	local request = {
		url = self:get_url() .. "contests?official=true",
		method = "GET",
		headers = {},
		sink = ltn12.sink.table(output_sink),
		-- source = ltn12.source.string(json_payload),
	}
	local code, headers, status = socket.skip(1, http.request(request))
	local result = table.concat(output_sink)
	return result
end

function TadokuConnect:get_latest_contest()
	local output_sink = {}
	local request = {
		url = self:get_url() .. "contests/latest-official",
		method = "GET",
		headers = {},
		sink = ltn12.sink.table(output_sink),
		-- source = ltn12.source.string(json_payload),
	}

	local code, headers, status = socket.skip(1, http.request(request))
	local result = table.concat(output_sink)
	return result
end

function TadokuConnect:get_user_logs(userid) end

function TadokuConnect:get_user_latest_score(userid)
	local latest_contest = json.decode(self.get_latest_contest(self))
	local output_sink = {} -- contains data returned by request

	local l_url = self:get_url() .. "contests/" .. latest_contest.id .. "/profile/" .. userid .. "/" .. "scores"
	print(l_url)
	local request = {
		url = l_url,
		method = "GET",
		headers = {},
		sink = ltn12.sink.table(output_sink),
		-- source = ltn12.source.string(json_payload),
	}
	local code, headers, status = socket.skip(1, http.request(request))
	local result = table.concat(output_sink)
	print(code)
	return result
end

print(TadokuConnect:get_latest_contest())
print("my logs")
print(TadokuConnect:get_user_latest_score("f9bccceb-4e3a-4349-b164-9e5750f13b6c"))
