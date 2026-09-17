# Fireside SDK for iOS

Run a Fireside Interview inside your own iOS app.

The SDK ships as a signed binary framework. No Fireside source code goes into your
app.

## Add it

In Xcode, **File → Add Package Dependencies**, then paste this repository's URL:

```
https://github.com/fireside-hq/fireside-ios-sdk
```

Pick the version your Fireside representative gives you. Your app must target
**iOS 15 or newer**.

## Use it

All three calls run on the main actor, so call them from main-actor code.

```swift
import FiresideSDK

@MainActor
func startInterview() async {
    // Once, when your app starts.
    Fireside.initialize(apiKey: "<your key>")

    // Before any interview can open. Pass an opaque id, never an email, phone, or name.
    Fireside.identify(userId: "<your own opaque user reference>")

    // Opens the interview, and waits for the participant to finish or close it.
    let result = await Fireside.present(studyId: "<study id>")
}
```

Your editor shows the exact signature and every argument, with its limits.

## Before it will work

### Send your bundle identifier to Fireside — do this first

**Your key works only from the app ids that are on it. Only Fireside can add an
app id.** "Register" means Fireside puts your app id on the list of app ids
stored on your key. There is no web page where you can do this yourself. Send
your ids to your Fireside representative. Then wait until they tell you the ids
are on your key. Ask them how long that usually takes.

Two things here are easy to get wrong:

- **Each platform needs its own registration.** You may use the same id on
  Android and on iOS. That still counts as two registrations. Send the id once
  for each platform you ship.
- **Each build variant is a different id.** A build variant is one build of your
  app, like debug or staging. If a variant adds a suffix such as `.debug` or
  `.staging`, its id is not the id you registered. Send us every id you ship.

If the id of the running app is not on your key, the build still works. Nothing
looks wrong. But the SDK makes one call of its own when you start it, and that
call checks your key and your app id together. The server answers that call with
an HTTP **403** error. Your code never sees it. What you do see is this: every
later call to `present` and `fetchInterviewStatuses` gives back an **integration
error**.

A wrong key gives you the **same** integration error. So does a key that Fireside
turned off. The only difference is that the server answers with a 401 error, not
a 403. You cannot see that either.

So the error does not tell you which problem you have. Do this: first check the
app id of the exact build variant you are running. If that id is right, then
check the key.

### Your two keys

**Fireside gives you two keys, not one.** One key starts with `test_`. The other
starts with `live_`. The same two keys work on Android and on iOS.

Use the **`test_`** key in your debug builds. Use the **`live_`** key in your
release builds.

Both keys reach the same Fireside servers. The difference is where your interview
data is kept. Data that arrives with a `test_` key is stored apart from your real
data, so your testing does not mix into your real numbers.

### Camera and microphone text

An interview records the person, so your app must carry both
`NSCameraUsageDescription` and `NSMicrophoneUsageDescription` in its `Info.plist`.
The SDK ships neither. If either string is missing, iOS ends the app the moment the
interview asks for that permission.

You write the text yourself. It is what the person reads in the permission prompt,
so say who is recording and why.

## Privacy and legal

Please talk to your Fireside representative about the Fireside SDK's privacy,
legal, and data collection.

## Limits

### Limits on what you pass in

If you pass a bad value, the SDK does not throw an error. It ignores the value.
Then it keeps running.

For almost every row below, the Fireside SDK writes nothing to its own log, on
any platform, in any build. A blank user id is the one exception. The SDK does
write a line about it. You see that line only while your own app is a
**development build**, which means a build you run yourself from Xcode, Android
Studio or a debugger. On iOS a TestFlight build counts too, because Apple leaves
a development profile inside it. A build your users download from the App Store
or Google Play shows nothing, so they never see it.

So for the other rows the only sign you get is what the next call gives back.
That is almost always an integration error, which means "your setup is wrong".
Handle that error in your code. Do not assume it cannot happen.

For some rows below you get no sign at all. That is why it is worth reading them
before you call:

| Value | Limit | What happens past it |
|---|---|---|
| The user id you pass to `identify` | **128 bytes** (a UUID is 36) | The SDK drops the id. It does **not** cut it short. It also clears any id you set before. After that, every call to `present` or `fetchInterviewStatuses` gives back an integration error. It is the same as if you never called `identify`. |
| The user id you pass to `identify` | must not be blank | An empty id, or an id that is only spaces, is dropped the same way. It is never stored, and it clears any id you set before. Every later call to `present` or `fetchInterviewStatuses` gives back an integration error, exactly as if you never called `identify`. Pass a real id before you call `present`. |
| The keys of the `present` params map | `fs_ctx` and `live` are **reserved**, which means the SDK owns them. Any key the SDK already puts in the interview web address is reserved too | The SDK removes that key. It writes nothing about it. The interview never gets that key. `fs_ctx` is a key the SDK sets itself, and it holds the SDK's own data. `live` is a key the SDK never sets, but the interview page reads `?live=1`, so your app must not add it. Put your own prefix in front of your own keys, like `utm_source` or `acme_cohort`. Then you will never hit a reserved key. |
| The API key you start the SDK with | must be a real key, and not empty | The Fireside server never accepts an empty key or a wrong key. Nothing throws. Instead, every call to `present` or `fetchInterviewStatuses` gives back an integration error. |

You can start the SDK only once while your app is running. If you call it a
second time with a different key, nothing happens. You get no error.

There is one other kind of mistake, and the SDK reports it the same way: calling
`present` or `fetchInterviewStatuses` before `identify`. It is not in the table
above.

You see the blank-id line and this one only while your own app is a **development
build**. A store release build of your app shows nothing, so your users never
see it either.

## Licence

See `LICENSE` in this repository.
