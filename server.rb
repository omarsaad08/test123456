require 'oauth2'

callback = "https://tribunal-certificates-sign-borders.trycloudflare.com/"
app_id = "ab2ca289d146629f9a6488181f68d3d619fd9fc48b003df95e5c47ab495db059"

secret = "8f346a723f599fe705eb369dfe44e4c83739625bc82797554824fa1b13a29ebb"
client = OAuth2::Client.new(app_id, secret, site: "https://authorization-ptl-3af42d27cec2-7cea28cc6e44.libcurl.so/")
puts client.auth_code.authorize_url(redirect_uri: callback)
exit

code="[CODE]"
access = client.auth_code.get_token(code, redirect_uri: callback)
access.get("/api/user").parsed

puts access.token