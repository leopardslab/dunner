# SDK

Dunner's core is three Blood packages. You can use them in your own program.

| Package | Use it to |
| --- | --- |
| `dunner` | Model, validate and plan tasks. Pure code, no side effects. |
| `dunner.app` | Run the use cases with your own adapters |
| `dunner.adapters` | Read YAML and run Docker |

The API is new. It can change before 3.1.

## Add it

In this repository's workspace, add a path dependency in your `package.blood`:

```blood
Package {
    name: "myapp"
    deps: [Dep { name: "dunner", source: .Path { path: "../../pkg/dunner" } }]
}
```

To use it from another repository, see `blood guide packages` for Git dependencies. This has not been tested for Dunner yet.

## Plan a task without running it

```blood
let step = dunner.ContainerStep.new("alpine:3.20")
step.commands.push(["echo", "$1"])
let file = dunner.TaskFile {
    envs: [],
    mounts: [],
    tasks: [dunner.Task {
        name: "greet",
        description: "",
        envs: [],
        mounts: [],
        steps: [dunner.Step.Container(step)],
    }],
}
let host = dunner.Host {
    vars: Map.new(),
    home: "/home/me",
    project_dir: "/work",
    default_user: "1000:1000",
}
let plan = dunner.plan(file, "greet", ["world"], host)?
```

## Use your own engine

Implement the `Engine` port and provide it. For example, to log steps without running them:

```blood
layer LoggingEngine: dunner.app.Engine needs { std.sys.Stdio } {
    fn check() -> str { "logging" }

    fn run(step: dunner.PlannedStep, project_dir: str, options: dunner.app.RunOptions) -> dunner.app.StepResult {
        std.sys.Stdio.eprintln("would run ${step.image}")
        dunner.app.StepResult { code: 0, output: "" }
    }
}
```

The same idea works for a remote runner or Kubernetes.
