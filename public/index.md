---
title: Whiteout Engineering
description: >-
  札幌を拠点に、AWS を活用したクラウドインフラの設計・構築・運用や業務効率化を支援する Whiteout Engineering
---

# Whiteout Engineering

{% assign latest_news = site.news | sort: "date" | reverse %}
{% if latest_news.size > 0 %}
{% assign latest = latest_news.first %}
<aside class="home-news" aria-label="最新のお知らせ">
  <span class="home-news-label">お知らせ</span>
  <time class="home-news-date" datetime="{{ latest.date | date_to_xmlschema }}">{{ latest.date | date: "%Y年%-m月%-d日" }}</time>
  <a class="home-news-link" href="{{ latest.url | relative_url }}">{{ latest.title | escape }}</a>
  <a class="home-news-more" href="{{ "/news/" | relative_url }}">一覧</a>
</aside>
{% endif %}

## 事業

上場企業を支えてきた技術力と、個人事業主ならではのきめ細やかなサービスで、北海道の課題解決を推進。

- 事業内容: IT システム開発・運用およびコンサルティングなど
- 札幌商工会議所 会員
- 適格請求書発行事業者
- [理念・指針・メッセージ](/PHILOSOPHY/)
- [お仕事のご相談](https://forms.gle/nB8PQUMGmictsqG4A) / [Email](/assets/qr_email.png)

### プロダクト

#### Shirera - カーボンアウェア・スケジューラ

[![Shirera](./assets/shirera_banner.png)](/products/shirera/lp/)

---

## プロフィール
{: #profile }

 ![SRE / Cloud Architect](https://img.shields.io/badge/Role-SRE_/_Cloud_Architect-orange?style=flat-square)  ![AWS Expert](https://img.shields.io/badge/AWS-Expert-232F3E?style=flat-square&logo=amazon-aws&logoColor=white)

ニフティ株式会社 (サーバーサイドエンジニア)、オープンワーク株式会社 (グループマネージャー) を経て独立。

クラウドインフラエンジニアとして 10 年以上の経験を持ち、特に AWS を活用した大規模 Web サービスの設計・構築・運用に強み。

一部上場企業における会員数 1,000 万人規模のシステム運用やクラウド移行、ベンチャー企業におけるドメイン移行・コンテナ化など、インフラ周りの業務に数多く従事。

<div class="home-card-grid" markdown="1">
<section class="home-card" markdown="1">

<h3 id="得意分野">得意分野</h3>

- Web サービスのインフラ構築・運用、セキュリティ対策
- コンテナ・IaC (Infrastructure as Code) を用いたアーキテクチャの設計・構築

「作って終わりではなく、未来に負債を残さない」システムづくりに定評。

</section>
<section class="home-card" markdown="1">

<h3 id="主なご支援内容">主なご支援内容</h3>

- AWS を中心としたクラウドインフラの設計・構築・運用
- クラウド移行、コンテナ化、IaC の導入支援
- SRE・運用改善、技術選定やアーキテクチャに関する相談
- セキュリティ、BCP の推進

</section>
</div>

<div class="home-card-grid" markdown="1">
<section class="home-card" markdown="1">

<h3 id="経歴・技術発信">経歴・技術発信</h3>

- 北海道大学 大学院情報科学研究科 修士課程修了 (情報工学)
  - 研究分野: 音声言語処理、自然言語処理
- [職務経歴](https://github.com/tsubasaogawa/resume)
- [GitHub](https://github.com/tsubasaogawa) / [Qiita](https://qiita.com/tsubasaogawa) / [前職のテックブログ記事](https://techblog.openwork.co.jp/archive/author/t_ogawa)

</section>
<section class="home-card" markdown="1">

<h3 id="過去の制作・受賞歴">制作・受賞歴</h3>

- [フリーソフト (Vector)](https://www.vector.co.jp/vpack/browse/person/an026882.html)
  - [送ろう](https://www.vector.co.jp/magazine/softnews/021116/n0211163.html) — 新着ソフトレビュー (2002 年 11 月)
- [HSP プログラムコンテスト 2004 秀和システム賞](https://www.onionsoft.net/hsp/contest2004/place.html) (Hyper Speed Player)
- [HSP プログラムコンテスト 2005 秀和システム賞](http://www.onionsoft.net/hsp/contest2005/place.html) (Drop'n FTP)

</section>
</div>

---

## 関心テーマ

- AI を活用した運用しやすいクラウドインフラ
  - 人口減少社会を見据え、限られた人員で継続的に運用できる仕組みづくり
  - AI にも人間にも読みやすく扱いやすいコードを、長期的な資産として残す
- IT を通じた北海道への貢献
  - これまでの経験と技術で地域の課題に向き合い、次の世代へつなぐ
