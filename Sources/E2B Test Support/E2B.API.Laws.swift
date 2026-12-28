public import E2B

extension E2B.API {
    public enum Laws {}
}

extension E2B.API.Laws {
    public static func reads(_ call: E2B.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: E2B.API.router)
    }
}
