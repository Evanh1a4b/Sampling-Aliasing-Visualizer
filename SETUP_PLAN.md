# Cloud development setup plan

## Current status

- The repository contains a README describing the planned Sampling / Aliasing Visualizer.
- The intended environment is MATLAB R2025b with App Designer.
- Application code, dependency declarations, and tests have not been added yet.
- GitHub read access was verified during cloud onboarding.
- MATLAB was not available in the inspected cloud environment, and no MATLAB licensing configuration was found.
- No application build or functional tests could be run.

## Next steps

1. Provide a licensed MATLAB R2025b installation suitable for the development environment. Configure credentials securely through environment settings, never in repository files.
2. Verify MATLAB starts successfully and that the environment supports the intended App Designer workflow.
3. Implement the visualizer described in README.md, keeping sampling calculations separate from plotting and UI callbacks.
4. Add numerical tests covering sampling above and below the Nyquist rate, signed alias frequencies, and phase-dependent behavior at the Nyquist boundary.
5. Run the numerical tests and exercise the application controls and plots.
6. Save tested installation and startup instructions in the cloud environment configuration once the workflow exists. Use the existing isolated checkout; do not create an additional Git worktree unless explicitly requested.

## Completion criteria

The application starts in the intended MATLAB environment, its numerical tests pass, its interactive behavior is checked, and reproducible setup and startup instructions are saved. The documentation-only checkout does not yet establish application readiness.
