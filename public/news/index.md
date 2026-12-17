---
title: お知らせ
description: Whiteout Engineering からのお知らせ、プレスリリース、休業案内などの一覧です。
---
# お知らせ

{% assign sorted_news = site.news | sort: "date" | reverse %}
{% if sorted_news.size > 0 %}
<ul class="article-list">
  {% for item in sorted_news %}
    <li>
      <article class="article-list-item">
        <h2><a href="{{ item.url | relative_url }}">{{ item.title | escape }}</a></h2>
        <time datetime="{{ item.date | date_to_xmlschema }}">{{ item.date | date: "%Y年%-m月%-d日" }}</time>
        <p>{{ item.description | default: item.excerpt | strip_html | normalize_whitespace | truncate: 140 | escape }}</p>
      </article>
    </li>
  {% endfor %}
</ul>
{% else %}
<p>現在お知らせはありません。</p>
{% endif %}
