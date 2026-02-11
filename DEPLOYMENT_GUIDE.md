# Hosting Guide for sterix.io

Since your website is built with static HTML and CSS, the easiest, fastest, and most cost-effective way to host it is using a modern static site host like **Netlify** or **Vercel**.

These services are free for personal/small business sites, automatically provide SSL (HTTPS), and are very fast.

Here is a step-by-step guide to hosting your site using **Netlify** and connecting it to your **Porkbun** domain.

## Prerequisite
Make sure your website folder (`sterix-website`) contains:
- `index.html`
- `impressum.html`
- `style.css`
- `profile_joris.jpeg`

## Step 1: Deploy to Netlify (Drag & Drop)
1.  Go to [Netlify.com](https://www.netlify.com/) and sign up for a free account.
2.  Once logged in, go to the **Sites** tab in the dashboard.
3.  You will see a box that says "Drag and drop your site output folder here".
4.  Drag your entire `sterix-website` folder from your computer into that box.
5.  Netlify will upload your site and give you a random URL (e.g., `rad-sunflower-123456.netlify.app`). Click it to verify your site works!

## Step 2: Configure Your Domain
1.  In your Netlify dashboard, click **"Domain settings"** (or "Set up a custom domain").
2.  Click **"Add custom domain"**.
3.  Enter your domain: `sterix.io`.
4.  Click **Verify**.
5.  Click **Add domain**.

## Step 3: Point Porkbun to Netlify
Netlify will now tell you to configure your DNS. The easiest method is to change your **Nameservers**.

1.  In Netlify, look for a section called **"Check DNS configuration"** or **"Set up Netlify DNS"**.
2.  Netlify will provide you with 4 nameservers. They look like this:
    *   `dns1.p01.nsone.net`
    *   `dns2.p01.nsone.net`
    *   `dns3.p01.nsone.net`
    *   `dns4.p01.nsone.net`
    *(Note: Copy the specific ones Netlify gives you, not these examples)*
3.  Log in to your **Porkbun** account.
4.  Go to your **Domain Management** console.
5.  Find `sterix.io` and look for the **"Authoritative Nameservers"** setting (often just called "Nameservers").
6.  Edit the Nameservers and replace the default Porkbun ones with the 4 nameservers from Netlify.
7.  Save your changes in Porkbun.

## Step 4: Wait for Propagation
DNS changes can take anywhere from a few minutes to 24 hours to propagate around the world.
-   Once Netlify detects the change, it will automatically generate an SSL certificate for you (HTTPS).
-   Your site will then be live at `https://sterix.io`!

## Google Workspace Email Note
**Important:** If you are using Google Workspace for email (`info@sterix.io`), changing your Nameservers to Netlify means Netlify will manage your DNS.
-   Netlify is smart and usually copies your existing MX records (for email) automatically if they verify.
-   **However, verifying is key:** Before switching nameservers, ensure Netlify has imported your MX records (Google Workspace records).
-   If email stops working, you just need to log into Netlify and add the **Google Workspace MX records** in the Netlify DNS settings.
    -   **Type:** MX
    -   **Priority:** 1
    -   **Value:** `ASPMX.L.GOOGLE.COM`
    -   (And the other 4 Google MX records)

*Alternative:* If you prefer to keep your DNS at Porkbun, you can use **A Records** instead of Nameservers. Netlify provides a load balancer IP address (usually `75.2.60.5`) which you can set as an **A Record** (`@`) in Porkbun. Then set a **CNAME** for `www` pointing to your Netlify URL. This keeps your email settings at Porkbun untouched.
