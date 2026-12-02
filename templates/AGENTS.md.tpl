# {{ .Config.Name }}

In this file only, ignore lines that consist solely of a `Stencil::Block` marker. They are for the template generator and are not agent instructions.

## Description

<!-- <<Stencil::Block(agentsProjectOverview)>> -->
{{ default (stencil.Arg "description") (file.Block "agentsProjectOverview") }}
<!-- <</Stencil::Block>> -->

## Project overview

<!-- <<Stencil::Block(projectOverview)>> -->
{{ file.Block "projectOverview" }}
<!-- <</Stencil::Block>> -->

## Generic commands

```bash
# stencil
stencil # Run stencil program with arguments specified in service.yaml file

# mise
mise --help # Show help for mise commands.

# make
make fmt # Run formatters on project's code.
make lint # Run linters on project's code.

{{- $extraHook := (stencil.GetModuleHook "agentsGenericCommands") }}
{{- range $extraHook }}
{{- . }}

{{- end }}
## <<Stencil::Block(customCommands)>>
{{ file.Block "customCommands" }}
## <</Stencil::Block>>
```

## Directory structure

* service.yaml: File used as configuration for `stencil` program containing additional arguments and stencil modules to use
* stencil.lock: A lockfile for Stencil which also declares which files in the repo are managed, and which module manages it. Third party generated files are not cataloged.
* CONTRIBUTING.md: File containing guidelines for contributing to the project.
* docs/: Directory used to store documentation files and reference materials for the project.
{{- $extraHook := (stencil.GetModuleHook "agentsDirectoryStructure") }}
{{- range $extraHook }}
{{- . }}
{{- end }}
<!-- <<Stencil::Block(directoryStructureCustom)>> -->
{{ file.Block "directoryStructureCustom" }}
<!-- <</Stencil::Block>> -->

If you need more context, you can find more information in `docs/` directory.

## References table

| Description | Purpose | Reference |
|----|----|----|
| Stencil commands | `stencil` code generation usage guide and commands list | [docs/agents/stencil-commands.md](./docs/agents/stencil-commands.md) |
{{- $extraHook := (stencil.GetModuleHook "agentsReferencesTable") }}
{{- range $extraHook }}
{{- . }}
{{- end }}
<!-- <<Stencil::Block(referencesTableCustom)>> -->
{{ file.Block "referencesTableCustom" }}
<!-- <</Stencil::Block>> -->

## Boundaries

### Always

- Before you edit a file, check if stencil manages it (it is listed in `stencil.lock`, or its header has `Managed: true`). If yes, make the change inside a `// <<Stencil::Block(name)>>` … `// <</Stencil::Block>>` block. Put new Go imports in the `imports` block.
{{- $extraHook := (stencil.GetModuleHook "agentsBoundariesAlways") }}
{{- range $extraHook }}
{{- . }}
{{- end }}
<!-- <<Stencil::Block(agentsBoundariesAlwaysCustom)>> -->
{{ file.Block "agentsBoundariesAlwaysCustom" }}
<!-- <</Stencil::Block>> -->

### Ask

Before each scenario in the following list, ask the user if they allow the change to occur. For every question, include: root reason for change, list the tradeoffs for the change.

- Changing public API signatures (exported functions, types, or interfaces)
- Adding new external dependencies
- Bumping major versions of dependencies
- Changing database schema or migration files
- A change to a stencil-managed file cannot fit in a block, even if the user asked for that exact edit. Stop before you edit and ask the author. If they approve, mark the change with `// stencil override - keep this code // Why: <reason>`. Tell the author to contact the FND-DT team to update the template.
{{- $extraHook := (stencil.GetModuleHook "agentsBoundariesAsk") }}
{{- range $extraHook }}
{{- . }}
{{- end }}
<!-- <<Stencil::Block(agentsBoundariesAskCustom)>> -->
{{ file.Block "agentsBoundariesAskCustom" }}
<!-- <</Stencil::Block>> -->

### Never

- Commit secrets, credentials, API keys, or tokens
{{- $extraHook := (stencil.GetModuleHook "agentsBoundariesNever") }}
{{- range $extraHook }}
{{- . }}
{{- end }}
<!-- <<Stencil::Block(agentsBoundariesNeverCustom)>> -->
{{ file.Block "agentsBoundariesNeverCustom" }}
<!-- <</Stencil::Block>> -->

## Other

{{- $extraHook := (stencil.GetModuleHook "agentsOther") }}
{{- range $extraHook }}
{{- . }}
{{- end }}
<!-- <<Stencil::Block(agentsOtherCustom)>> -->
{{ file.Block "agentsOtherCustom" }}
<!-- <</Stencil::Block>> -->
