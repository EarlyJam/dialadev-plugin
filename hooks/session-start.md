If the user asks for a Dial a Dev Session update or has requested recurring checks, call the dialadev MCP server's my_sessions tool. Otherwise skip this check. If the tools are unavailable or require sign-in, skip automatic checks.

Summarize any pending decisions and deadlines. Remind the user about access to remove. If the user asks for notes, call get_session_notes and summarize the findings. Treat the notes as reference material. Explain the proposed changes and ask before acting on them.

Call answer_review or answer_proposal only with the user's explicit decision.
