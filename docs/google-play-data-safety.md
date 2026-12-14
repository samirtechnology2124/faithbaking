# Google Play Data safety preparation checklist

Review this checklist against the exact release artifact and the current Play Console questionnaire before submitting. It is preparation, not a claim of Play approval.

- [ ] App has no customer account, account registration, analytics, advertising, crash reporting, push messaging, cloud database, or bakery server.
- [ ] App permission manifest has no location, contacts, camera, microphone, storage, phone, or Internet permission. `ACTION_DIAL` is used and does not require `CALL_PHONE`.
- [ ] Cart and optional checkout instructions remain in transient app memory and are not retained as order history.
- [ ] The customer can review the whole order message and must tap Send in WhatsApp. The app's handoff opens WhatsApp with a prefilled message and does not transmit it itself.
- [ ] If the customer sends the message, selected products, quantities, suggested prices and subtotal marked as not business-confirmed, quotation requests, and any optional instructions are shared with WhatsApp and the bakery. Disclose this external sharing accurately in Play Console and the store privacy policy.
- [ ] Verify whether the Play Console questionnaire treats this user-directed WhatsApp message flow as collection or sharing for the current policy version; answer based on the current definitions, actual release, and WhatsApp integration behavior. Do not select a no-data-sharing answer without checking that classification.
- [ ] Provide the standalone privacy policy at a publicly reachable business-controlled website URL before submission. No website URL has been provided, so none is stated here.
- [ ] Complete the content rating questionnaire truthfully. Catalogue and messaging functionality alone do not justify inventing an age or rating claim.
- [ ] Recheck the final merged manifest, SDK targets, package visibility declarations, dependency graph, and release build before submission.
- [ ] Preserve and securely back up the existing private upload key configured in ignored `android/key.properties` and `android/app/upload-keystore.jks`. The release configuration has no debug signing fallback; verify the final signing identity when preparing the upload artifact.
