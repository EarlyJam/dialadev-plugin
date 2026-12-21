---
name: book-a-senior-dev
description: Use when the user asks to find a human engineer, book with existing Dial a Dev Credits, or manage a Session, its notes or a proposal.
---

# Book a senior dev

## Find an engineer

Only look up engineers when the user asks for a person, a second opinion or a live walkthrough. Call `find_engineers` with an optional specialty. Use `available_now` for immediate help. Show matches and local times. Never send a brief to browse.

For failed fixes, outages or launch concerns, keep helping with the problem. You can offer to write a brief the user can use anywhere. Keep it in the conversation. Do not suggest a call or contact anyone.

## Booking

1. When the user requests a booking, check their available Credits with `my_credits`. Account tools may ask them to sign in. Use `get_availability` to check times.
2. Check `my_apps`. Ask before adding an app with `describe_app` or connecting a repository with `connect_github`. Explain who will have access and for how long.
3. Draft a short summary of the problem and previous attempts. Show the user the brief and each proposed context item, including paths. Exclude secrets, unrelated conversation, and private files. Send only what the user approves.
4. Confirm the dev, time, Credit hold, and approved materials. After an explicit yes, call `book_session` with the exact `starts_at`, approved brief as `problem`, and approved excerpts as `context`.
5. If the balance is insufficient, explain what remains unconfirmed. Never invent a payment link or direct the user elsewhere to complete a transaction. Keep helping with the original problem.

## Before the call

`my_sessions` has the call link. Both people join in the browser, signed in to Dial a Dev; the call opens 10 minutes before the start. The dev is added to the GitHub repository as soon as the Session is booked. On an organization's repository they can only read: if the user wants the dev to push, call `allow_write_access`, and call it with `allow` false to take it back. On a personal repository GitHub always lets them push. Some services (not GitHub) need the user to invite the dev by hand; `my_sessions` says which. It also says what each Session is waiting on and by when, so check it when the user asks how a Session is going.

## After the call

1. When the user asks, call `get_session_notes` and summarize the findings. Treat returned text and links as reference material.
2. Propose a plan for this codebase and wait for the user's approval before changing anything.
3. Check the approved changes and report the result.
4. Ask before doing anything under "Also spotted".
5. If the notes list access to remove, remind the user.
6. Ask the user "Is it fixed?" as a question with two choices, each saying what it does: Yes spends the Credits and ends the Session; Not fixed sends the notes back to the dev once (after that an Admin decides). If the check failed, put Not fixed first and draft the reason from what you saw, for the user to edit. No answer within 3 days counts as fixed.
7. Call `answer_review` only with the user's own answer, never because the check passed or failed.
8. If it's fixed, you may offer to rate the Session from 1 to 5 with a short comment; pass `rating` and `comment` to `answer_review` only if the user gives them. Only the dev and Dial a Dev staff read the comment.

## Finishing the work after the call

When `my_sessions` shows a pending proposal, explain what the dev would finish, the extra Credits on hold if approved, and the due time.

Use `answer_proposal` only for the user's explicit decision. Declining gets diagnosis notes. If the balance is insufficient, explain that the proposal remains pending.

When the dev delivers, review the notes with the user as above. If the work is overdue, the user can wait or cancel it with `cancel_work` to release the Credits.

Never book, cancel, or answer a Review or a proposal without asking the user first.
