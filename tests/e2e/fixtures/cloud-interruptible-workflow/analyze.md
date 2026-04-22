# Stage: analyze

Write the stage artifact at the output path shown in your I/O context.

Use this exact frontmatter shape:

```markdown
---
epoch: <current epoch>
result: done
---
Interruptible cloud workflow finished analysis.
```

After writing the artifact, advance the workflow with `update-status.sh --status complete`.
