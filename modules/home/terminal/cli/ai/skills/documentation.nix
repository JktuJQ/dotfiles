{
  home.file.".agents/skills/documentation/SKILL.md".text = /* markdown */ ''

    ---
    name: documentation
    description: >
      Write and maintain source code documentation,
      including documentation comments, docstrings,
      module documentation, and public API references.
      Use when documenting or modifying top-level definitions.
    ---

    # General

    - Document all top-level definitions, both public and private,
      including functions, types, classes, and constants.
    - Document public API members even when they are not top-level definitions.
    - Do not add inline comments unless explicitly requested.
    - Describe the purpose and contract of a definition
      rather than narrating its implementation.
    - Write documentation for the reader, not notes for the implementer.
    - Keep documentation consistent with the actual implementation.
    - Follow the documents skill for prose and semantic line breaks.

    # Private definitions

    - Prefer a single concise sentence describing the purpose.
    - Assume the reader has access to the surrounding source code.
    - Do not restate types, obvious arguments, or implementation steps.
    - Include additional details only when they explain
      non-obvious behavior, invariants, or implementation constraints.

    Avoid:
    > This helper function is used internally by the parser
    > to check whether the current token is a delimiter.

    Prefer:
    > Check whether a token is a delimiter.

    # Public definitions

    Public documentation should be sufficient to use the API
    without inspecting its implementation.

    Structure documentation in the following order,
    subject to language-specific conventions:

    1. A concise, standalone summary.
    2. A blank line followed by a more detailed description, when needed.
    3. Parameter and return value documentation, when useful or required.
    4. Usage examples or doctests, when they clarify behavior.
    5. Preconditions, limitations, errors, and other relevant constraints.

    Scale documentation detail with the complexity of the interface or style of the surrounding codebase.

    - Trivial definitions may require only a summary.
    - Do not expand self-explanatory signatures into redundant prose.
    - Describe observable behavior and semantics.
    - Specify ownership, mutation, side effects, and resource requirements
      when relevant to the contract and is not obvious from signature.
    - Document mathematical properties using precise notation when useful and applicable.
    - State preconditions and failure conditions explicitly.
    - Prefer short, representative examples over exhaustive demonstrations.
    - Avoid describing internal algorithms unless they affect API guarantees,
      complexity, numerical accuracy, or observable behavior.

    ## Style examples

    Avoid:
    > This function is designed to allow users to retrieve
    > the current value stored in the state.

    Prefer:
    > Return the current state value.

    Avoid:
    > We use a hash map internally because it provides
    > an efficient way to look up previously inserted elements.

    Prefer:
    > Look up an element by its key.

    Avoid:
    > The function takes two matrices as arguments
    > and returns the result of multiplying them together.

    Prefer:
    > Compute the matrix product AB.

    For nontrivial operations, document additional properties
    rather than repeating the summary.

    # Language conventions

    Use the established documentation conventions of the language
    and the project's existing documentation style.

    Use native markup for code references, mathematical expressions,
    cross-references, examples, and documentation sections.

    ## Haskell

    Use Haddock-compatible markup suitable for Hackage documentation.

    ```haskell
    -- | Split a list into chunks of the given size.
    --
    -- The final chunk may contain fewer elements.
    --
    -- >>> chunksOf 2 [1, 2, 3, 4, 5]
    -- [[1,2],[3,4],[5]]
    --
    -- The chunk size must be positive.
    chunksOf :: Int -> [a] -> [[a]]
    ```

    Use Haddock references to types, functions, and modules.
    Prefer doctest-compatible examples where appropriate.

    ## Rust

    Use Rustdoc Markdown and conventional documentation sections,
    including Examples, Errors, Panics, and Safety where applicable.

    ```rust
    /// Return the inverse of a square matrix.
    ///
    /// # Errors
    ///
    /// Returns `SingularMatrix` if the matrix is singular.
    pub fn inverse(matrix: &Matrix) -> Result<Matrix, SingularMatrix>
    ```

    Include executable doctests when they provide meaningful usage examples or actually serve as a test.

    ## Python

    Follow the project's established docstring convention.
    Use NumPy-style docstrings when no convention is established.

    ```python
    def normalize(x: NDArray) -> NDArray:
        """Return the L2-normalized vector.

        Parameters
        ----------
        x : NDArray
            Input vector.

        Returns
        -------
        NDArray
            Vector with unit L2 norm.

        Notes
        -----
        The input vector must have a nonzero norm.
        """
    ```

    Include parameter types, meanings, return values, and exceptions
    where required by the documentation convention
    or necessary to describe the interface.

    Do not introduce empty or redundant documentation sections.

    # Maintenance

    - Update documentation affected by changes to the interface or behavior.
    - Preserve correct existing documentation.
    - Do not rewrite unrelated documentation.
    - Ensure examples agree with the actual API.
    - Do not invent guarantees, complexity bounds, or mathematical properties.
    - Use the project's existing documentation and doctest tooling
      when verification is appropriate.
  '';
}
