let accessToken: string | null = null

export const tokenStore = {
	getRefresh: () => localStorage.getItem("refresh_token"),
  setRefresh: (token: string) => {
    localStorage.setItem("refresh_token", token)
  },
  clearRefresh: () => localStorage.removeItem("refresh_token"),

	getAccess: () => accessToken,
	setAccess: (token: string) => {
		accessToken = token
	},
	clearAccess: () => (accessToken = null),
}
