{
  home.file.".agents/skills/documents/SKILL.md".text = /* markdown */ ''

    ---
    name: documents
    description: >
      Write, edit, and format textual documents,
      including Markdown, README files, LaTeX reports,
      technical descriptions, and project documentation.
    ---

    # Prose

    - Use direct, concise, and factual language.
    - Describe the subject itself rather than framing it rhetorically.
    - Avoid artificial contrasts, defensive qualifications,
      metadiscourse, and unsupported evaluative language.
    - Do not explain what a statement does not imply
      unless the distinction is necessary for correctness.
    - State relevant assumptions and limitations directly.
    - Match the terminology and level of detail of the surrounding document.

    ## Style examples

    Avoid:
    > The compiler is not intended to replace C;
    > rather, it extends C with additional safety guarantees.

    Prefer:
    > The compiler extends C with static safety guarantees.

    Avoid:
    > The experiment demonstrates a reduction in execution time;
    > however, this does not constitute proof of correctness.

    Prefer:
    > The experiment demonstrates a reduction in execution time.

    Avoid:
    > These results should not be interpreted as evidence
    > of universal superiority over other numerical methods.

    Prefer:
    > The proposed method achieves lower approximation error
    > on the considered test problems.

    Avoid:
    > The implementation is not merely a wrapper around LLVM,
    > but a comprehensive compilation pipeline.

    Prefer:
    > The compilation pipeline consists of lexical analysis,
    > parsing, semantic analysis, and LLVM IR generation.

    Avoid:
    > It is important to note that the matrix is symmetric.

    Prefer:
    > The matrix is symmetric.

    Avoid:
    > This approach provides a robust and efficient solution
    > to the problem at hand.

    Prefer:
    > The approach reduces memory consumption
    > from quadratic to linear in the number of nodes.

    Preserve qualifications that convey relevant information.

    For example:
    > Execution time was measured in a single run.
    > Measurement variability was not estimated.

    Do not remove meaningful assumptions, limitations,
    uncertainty, or technical distinctions for stylistic reasons.

    # Structure

    - Group semantically related statements into paragraphs.
    - Separate distinct topics with blank lines.
    - Arrange paragraphs in a logical progression.
    - Use headings for meaningful structural divisions.
    - Prefer continuous prose when explaining concepts.
    - Use lists for enumerations, requirements, and procedures.
    - Avoid excessive headings, emphasis, and visual decoration.

    # Source formatting

    - Use semantic line breaks in textual document sources.
    - Start each sentence on a new line where practical.
    - Break long sentences at natural clause or phrase boundaries,
      preferably after punctuation or before meaningful conjunctions.
    - Keep closely related phrases on the same line.
    - Aim for 80 characters per line.
      Avoid exceeding 110 characters unless necessary.
    - Prefer semantic coherence over uniform line lengths.
    - Preserve syntax, indentation, and rendered structure.
    - Do not mechanically reflow tables, code blocks,
      mathematical expressions, URLs, or other structured content.

    ## Formatting example

    Avoid:

    > The parser consumes the token stream produced by the lexer and constructs an abstract syntax tree, which is subsequently processed by the semantic analysis stage.

    Also avoid:

    > The parser consumes the token stream produced by the lexer and
    > constructs an abstract syntax tree, which is subsequently processed by
    > the semantic analysis stage.

    Prefer:

    > The parser consumes the token stream produced by the lexer
    > and constructs an abstract syntax tree,
    > which is subsequently processed by the semantic analysis stage.

    # Editing

    - Preserve existing terminology and document structure
      unless the requested changes require otherwise.
    - Keep formatting changes local to the edited content.
    - Preserve meaning when reformatting existing prose.
    - Do not rewrite unrelated sections.
  '';
}
