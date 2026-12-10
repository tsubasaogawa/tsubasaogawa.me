---
title: 技術と北海道の雑記
description: 小川 翼がクラウドインフラ、技術、北海道での暮らしについて綴った記事一覧です。
---
# 雑記

<ul class="article-list">
  {% for post in site.posts %}
    <li>
      <article class="article-list-item">
        <h2><a href="{{ post.url | relative_url }}">{{ post.title | escape }}</a></h2>
        <time datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: "%Y年%-m月%-d日" }}</time>
        <p>{{ post.description | default: post.excerpt | strip_html | normalize_whitespace | truncate: 140 | escape }}</p>
      </article>
    </li>
  {% endfor %}
</ul>
