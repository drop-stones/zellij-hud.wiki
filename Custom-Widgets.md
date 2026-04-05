# Custom Widgets

You can define your own widgets and use them anywhere in [format strings](Styles#layout). Custom widgets follow the same [widget types](Widget-Types) as built-in ones.

## Creating a text widget

Add a `{name}_content` key to define a [text widget](Widget-Types#text-widget):

```kdl
mysep_content "│"
mysep_fg "dim"
format_left "{mode}{mysep}{session}"
```

## Creating a command widget

Add a `{name}_command` key to define a [command widget](Widget-Types#command-widget):

```kdl
kube_command "kubectl config current-context"
kube_fg "cyan"
kube_format " ⎈ {stdout} "
kube_interval "30"
format_right "{cwd}{kube}{time}"
```
