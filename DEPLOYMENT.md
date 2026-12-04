# FogMap deployment (HTML frontend + PHP/MySQL backend)

The browser UI is `index.html` with JavaScript in `assets/js/static-app.js`. It sends same-origin JSON requests to `api.php`. GitHub is used as the source repository; a PHP-capable web host runs the frontend, API, and MySQL database together.

## Requirements

- PHP 8.0 or later with PDO and `pdo_mysql`
- PHP file uploads enabled
- PHP `upload_max_filesize` set to at least `2M` and `post_max_size` greater than `2M`
- MySQL compatible with `database/schema.sql`
- HTTPS enabled on the public site

## Deploy

1. Create a MySQL database and user in the hosting control panel.
2. Configure these environment variables in the host's PHP settings:
   - `FOGMAP_DB_HOST`
   - `FOGMAP_DB_NAME`
   - `FOGMAP_DB_USER`
   - `FOGMAP_DB_PASS`
3. In phpMyAdmin, select the new database and import `database/schema.sql`. It creates all application tables, including manual barangay risk statuses, and seeds Carrascal's 14 barangays and road network; it does not create demo users or fake cases.
4. Upload the repository files to the host's web directory. Configure PHP environment variables before opening the site.
5. Register your first personnel account from the app. In phpMyAdmin, promote that account to Administrator by running the following statement with its email:

   ```sql
   UPDATE users SET role = 'Administrator' WHERE email = 'your-admin-email@example.com';
   ```

6. Open the site. `index.php` redirects to the HTML frontend, which communicates with `api.php` on the same host.
7. Use Git to keep the repository as your source and deploy updates to the PHP host through its Git integration or your normal deployment workflow.

The existing `install.php` is a legacy demo installer that drops and recreates tables and seeds demo accounts and cases. **Do not run it on a database you need to preserve.** Remove it from the public web directory. For an existing installation, back up the database, then import `database/schema.sql` to add any missing tables such as `user_profiles`, `user_profile_photos`, and `barangay_risk_status`; it does not replace existing cases or user accounts.

MHO and RHU personnel can submit a Safe/Risky status and optional note for each barangay. Administrators can review those reports and recorded disease counts on the Admin Dashboard. Manual reports do not modify K-Means hotspot classifications.

## Security

- Do not commit production database passwords. Configure them as environment variables on the PHP host.
- Keep HTTPS enabled so PHP session cookies are protected in transit.
- The PHP API checks the active login session, CSRF token, and role permissions on server requests.
- Professional photos are limited to 2 MB and stored in MySQL; the photo endpoint requires the owner's active login session.
- Public registration is limited to MHO and RHU personnel. Administrator accounts are created by an authenticated administrator.
- Keep database exports/backups on the hosting provider or another private backup location; do not commit real case records to GitHub.
- GitHub Pages cannot run PHP; it is not the deployment host for this version.
