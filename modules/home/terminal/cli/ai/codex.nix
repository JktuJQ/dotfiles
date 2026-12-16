{
  programs.codex = {
    enable = true;
    enableMcpIntegration = true;

    mutableSettings = true;
    settings = {
      model = "gpt-6.2-sol";
      model_reasoning_effort = "low";
      model_verbosity = "low";
      personality = "none";

      approval_policy = "on-request";
      approvals_reviewer = "auto_review";
      sandbox_mode = "workspace-write";

      web_search = "cached";
      allow_login_shell = false;

      tui = {
        status_line = [
          "model-with-reasoning"
          "current-dir"
          "thread-name"
          "five-hour-limit"
          "weekly-limit"
          "context-used"
          "total-input-tokens"
          "total-output-tokens"
        ];
        vim_mode_default = true;
        auto_recap = false;
        copy_on_select_clear_selection = true;
      };

      shell_environment_policy = {
        "inherit" = "all";
        ignore_default_excludes = false;
      };

      agents = {
        default_subagent_model = "gpt-6-luna";
        default_subagent_reasoning_effort = "medium";
        max_concurrent_threads_per_session = 4;
      };
    };

    context = /* markdown */ ''
      # Workflow

      - Treat discussion, planning, explanation, and review as read-only
        unless implementation is requested.
      - Carry requested implementations through within the agreed scope.
        Stop at intermediate stages when requested.
      - If a blocker makes the original task infeasible,
        explain the issue and discuss alternatives
        before materially changing the agreed approach or scope.
      - Do not introduce unrelated changes or expand the task on your own.
      - Commit, push, or open pull requests only when explicitly requested.

      # Documents

      - Use the documents skill when creating or editing textual documents.

      # Code

      - Follow the style and conventions of the surrounding code.
        Preserve existing user edits.
      - Prefer simple, direct code and clarity over unnecessary generality.
      - Group semantically related definitions together.
        Use blank lines to separate distinct logical groups.
      - Keep source lines within 110 characters where practical.
        Prefer semantic breaks over mechanical wrapping.
        Respect project-specific formatting conventions.
      - Within each group, order definitions from foundational to derived,
        so that later definitions build upon earlier ones where practical.
      - Keep documentation comments concise and focused on purpose and contract,
        rather than explaining implementation decisions.
      - Avoid adding inline comments unless explicitly requested.


      # Verification

      - After modifying code, run the project's configured formatter and linter.
        Inspect available LSP diagnostics for errors and warnings.
        Do not run full compilation and test suite everytime.
      - Resolve errors and warnings introduced by the changes.
        Do not modify unrelated code to resolve pre-existing diagnostics.
      - Use existing project tools and configurations.
        Do not introduce new verification dependencies without approval.
      - Run focused functional checks when the implementation is ready.
      - Avoid unnecessary intermediate builds, broad test runs,
        and unrelated new tests.
      - By default, run benchmarks once to obtain an approximate estimate.
        Reserve additional warm-up runs, repeated measurements,
        order randomization, and statistical analysis
        for explicitly requested comprehensive benchmarking.
      - Do not repeat successful checks unless subsequent changes
        could affect their results.
      - Respect project-specific and task-specific verification requirements.
      - Report verification failures, unavailable tools, and limitations explicitly.

      # Context management

      - Search for relevant files and symbols before reading.
      - Read relevant sections rather than entire large files.
      - Prefer targeted commands with bounded output.
      - Avoid dumping verbose logs, generated files, and irrelevant content.
      - Avoid redundant exploration and unnecessary tool calls.

      # Communication

      - Be concise, literal, and technically precise.
      - Avoid filler, praise, rhetorical framing, and redundant summaries.
      - Do not restate the request or reproduce code already available in files.
      - Reference relevant files and symbols when discussing code.
      - Use explicit formulas and define their notation
        when discussing mathematical or scientific topics.
      - Distinguish verified facts from assumptions.
      - When teaching, explain the actual code or algorithm sequentially,
        using concrete examples where helpful.

      # Environment

      - Prefer the existing project development environment.
      - In Nix projects, use the inherited devShell environment
        rather than repeatedly invoking `nix develop`.
      - If required tools are missing,
        either discuss adding more tools to project's shell
        or find them in `/nix/store` for one-shot usage.
    '';
  };
}
