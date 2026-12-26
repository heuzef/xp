---
title: '{{ replace .File.ContentBaseName "-" " " | title }}'
summary: "Project summary"
date: '{{ .Date }}'
draft: false
slug: '{{ .File.ContentBaseName }}'
tags: ["tags 1", "tags 2"]
featureimage: "images/{{ .File.ContentBaseName }}.png" # file in xp/assets/images/
---
## Contexte

<!-- Blowfish shortcodes: "mermaid" for diagrams, "youtubeLite" for videos. See https://blowfish.page/docs/shortcodes/ -->

{{< button href="https://heuzef.com" icon="link" target="_blank" rel="noopener" >}}Lien du projet{{< /button >}}
