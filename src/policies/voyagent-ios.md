## Voyagent for iPhone and iPad

_Last updated: December 12, 2026_

Voyagent is a travel organizer published by SquarePegIT. This policy explains what the app does with your information. It is published at https://squarepegit.com/privacy/voyagent/. In short: **your trips, documents and expenses live on your devices and in your own iCloud account, where we can't see them. Our server only handles what you send it for a feature you use (reading a confirmation, live flight status, a shared trip link), keeps as little as it can, and never sells or shares it for advertising.**

### What stays on your devices and in your iCloud

Your trips, bookings, travel documents, receipts, expenses, packing lists, chats with Ask Voyagent and settings are saved on your iPhone or iPad. If iCloud is on, Apple syncs them to your other devices through your private iCloud database. That database belongs to your Apple Account: we have no access to it. Travel documents can be locked with Face ID, which iOS handles; Voyagent never sees your face data.

### Your Voyagent account

There is no sign-up. The first time Voyagent opens, it creates a random account number and a security key on your device and saves them in your iCloud Keychain. Our server stores that random number, the public half of the key (so it can check that requests really come from your app), your private forwarding address, push notification tokens for your devices, and a daily count of AI requests used for fair-use limits. We never ask for your name, email address or phone number.

### Features that send information to our server

These only happen when you use the feature.

- **Forwarding confirmations by email (Pro).** When you forward an email to your private Voyagent address, it is received by our email provider, Mailgun, and passed to our server. The server reads the email's text with an AI model to find bookings and receipts, then holds the result until your app collects it. Once your app has it, the server deletes the email text and result. Emails sent to your address by anyone else are handled the same way, so only share the address with people you trust.
- **Importing a PDF, photo or text, and receipt scanning (Pro).** What you share is sent to our server and read by an AI model to pull out the booking or receipt details. Files are uploaded to private storage that only our server can reach, and the model receives a link that expires after 10 minutes.
- **Ask Voyagent and AI planning (Pro).** Your question, the recent conversation and the details of the trip you're asking about (places, dates, times and bookings) are sent to an AI model to write the answer.
- **Cover photos.** When you create a trip, Voyagent sends its destination name to our server, which looks up a freely licensed photo on Wikipedia and Wikimedia Commons. Only the place name is sent.
- **Live flight status (Pro).** Voyagent sends the airline, flight number, date, departure airport and seat of flights you follow. Our server checks them with AeroDataBox, our flight data provider, and sends updates to your devices through Apple's push service. We stop checking once the flight is over or when you stop following it.
- **Sharing a trip (Pro).** When you share a trip, a copy of the trip's itinerary is stored on our server and shown at a web address (trips.squarepegit.com) that anyone with the link can open. It stays current until you stop sharing, which deletes it from our server.

### AI processing

AI features use large language models provided through Base44, the platform that runs our server. Your content is sent only to produce your result. We don't use it to train models, and we don't keep it apart from what's described above.

### Purchases

Voyagent Pro subscriptions are handled by Apple through the App Store. We never see your payment details. To unlock Pro features, the app sends our server the signed purchase record Apple gives it (product, purchase and expiry dates, and a transaction number), so the server can confirm with Apple that your subscription is active.

### Services we use

- **Apple:** iCloud sync, Keychain, push notifications, maps and place search, App Store purchases.
- **Base44:** hosts our server and its database, and provides the AI models.
- **Mailgun:** receives forwarded emails.
- **AeroDataBox:** live flight data.
- **Wikipedia and Wikimedia Commons:** cover photos.

Each handles data under its own privacy policy. None of them receives your information for advertising.

### What we don't do

- No ads, and no tracking across other companies' apps or websites.
- No analytics or profiling of our own.
- We don't sell or share your information.

### Children

Voyagent isn't directed at children under 13 and we don't knowingly collect personal information from them. If you believe a child has used Voyagent in a way that concerns you, email us.

### Removing your data

- **Trips and everything in them:** delete them in Voyagent. To remove the iCloud copy too, go to iOS Settings › your name › iCloud › Manage Account Storage › Voyagent and delete the data.
- **Shared trips:** stop sharing in the trip's share options. This deletes the server copy right away.
- **Everything on our server:** email us from any address with your Voyagent forwarding address (in Settings), and we'll delete your account record, followed flights, shared trips and any uploaded files within 30 days.

### Changes and contact

If this policy changes, the new version will be posted at https://squarepegit.com/privacy/voyagent/ with a new date. Questions: email **support@squarepegit.com**.
