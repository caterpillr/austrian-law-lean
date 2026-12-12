---
titel: EPG § 19 Abs 2 Z 4 verweist auf eine Ziffer, die es seit 1. August 2025 nicht mehr gibt
bestimmung: § 19 Abs 2 Z 4 Eingetragene Partnerschaft-Gesetz (EPG)
art: Verweis ins Leere (nur für Partnerschaften, die seit 1. August 2025 begründet wurden)
issue: 166
modul: AustrianLawLean/EPG/Nichtigkeit.lean
kurz: Die Nichtigkeit wegen Verwandtschaft verweist auf „§ 5 Abs. 1 Z 3“; § 5 Abs 1 hat seit 1. 8. 2025 nur Z 1 und Z 2.
---

## Wortlaut vorher

Bis 31. Juli 2025 (§ 19: `NOR40192580`; § 5: `NOR40199482`):

> § 19 Abs. 2: „Eine eingetragene Partnerschaft ist nichtig, wenn […] 4. sie den Verboten des § 5 Abs. 1 Z 3 zuwider zwischen Verwandten begründet worden ist, oder […]“

> § 5 Abs. 1: „Eine eingetragene Partnerschaft darf nicht begründet werden (Anm.: Z 1 aufgehoben durch VfGH, BGBl. I Nr. 161/2017) ; 2. mit einer Person, die bereits verheiratet ist oder mit einer anderen Person eine noch aufrechte eingetragene Partnerschaft begründet hat; 3. zwischen Verwandten in gerader Linie und zwischen voll- oder halbbürtigen Geschwistern sowie zwischen einem an Kindesstatt angenommenen Kind und seinen Abkömmlingen einerseits und dem Annehmenden andererseits, solange das durch die Annahme begründete Rechtsverhältnis besteht.“

Der Verweis traf damals sein Ziel: Z 3 war das Verwandten- und Annahmeverbot.

## Wortlaut nachher

Seit 1. August 2025 (§ 19: `NOR40270620`, **Z 4 unverändert**; § 5: `NOR40270619`):

> § 19 Abs. 2 Z 4: „sie den Verboten des § 5 Abs. 1 Z 3 zuwider zwischen Verwandten begründet worden ist, oder“

> § 5 Abs. 1: „Eine eingetragene Partnerschaft darf nicht begründet werden 1. mit einer Person, die bereits verheiratet ist oder mit einer anderen Person eine noch aufrechte eingetragene Partnerschaft begründet hat; 2. zwischen Verwandten in gerader Linie, zwischen Verwandten bis zum vierten Grad der Seitenlinie sowie zwischen einem Adoptivkind und seinen Nachkommen sowie Verwandten bis zum vierten Grad der Seitenlinie einerseits und dem Adoptivelternteil andererseits, solange das durch die Adoption begründete Rechtsverhältnis besteht.“

Übergangsrecht, § 45 Abs 5 EPG (`NOR40270621`): „1. § 5 Abs. 1 und § 19 Abs. 3 treten mit 1. August 2025 in Kraft. 2. § 5 Abs. 1 in der Fassung vor dem EPaRÄG 2025 ist anzuwenden, wenn die eingetragene Partnerschaft vor Inkrafttreten des EPaRÄG 2025 begründet wurde.“

## Was ungereimt ist

Das Gesetz über die Änderung (EPaRÄG 2025, BGBl. I Nr. 46/2025) hat § 5 Abs 1 neu gefasst. Die Ziffern rückten auf: Die Verwandten- und Adoptionsverbote stehen jetzt in Z 2, eine Z 3 gibt es nicht mehr. § 19 Abs 2 Z 4 wurde nicht angepasst und verweist weiter auf „Z 3“.

**Einschränkung, die zum Fund gehört:** Für Partnerschaften, die **vor dem 1. August 2025** begründet wurden, ist nach § 45 Abs 5 Z 2 EPG die alte Fassung von § 5 Abs 1 anzuwenden; dort gibt es die Z 3, und der Verweis trifft sein Ziel. Ins Leere geht er nur bei Partnerschaften, die **seit 1. August 2025** begründet wurden. Wer eine Partnerschaft vom 31. Juli 2025 prüft, findet hier keinen Fehler.

**Nicht Teil des Fundes** ist die Frage, ob Z 4 auch das Adoptionsverbot erfasst (der Wortlaut spricht nur von „zwischen Verwandten“). Das ist eine Auslegungsfrage und bleibt offen (Issue #166).

## Aussage der Materialien

ErläutRV 97 BlgNR XXVIII. GP (Regierungsvorlage zum EPaRÄG 2025), Besonderer Teil, zu § 5 Abs. 1 EPG: „Die vorgeschlagene Z 1 entspricht unverändert der geltenden Z 2. Z 2 des Entwurfs entspricht der geltenden Z 3, ergänzt um das Verbot der Begründung der eingetragenen Partnerschaft zwischen Verwandten bis zum vierten Grad der Seitenlinie sowie zwischen Verwandten des Adoptivkinds bis zum vierten Grad der Seitenlinie und dem Adoptivelternteil“. Zu § 19 steht dort nur „Zu § 19 Abs. 3 EPG“. **Zu § 19 Abs 2 Z 4 sagen die Materialien nichts**, auch nicht der Ausschussbericht (AB 147 BlgNR XXVIII. GP). Art 2 des EPaRÄG 2025 ändert § 19 nur in Abs 3, und § 45 Abs 5 Z 1 nennt nur § 5 Abs 1 und § 19 Abs 3. Ein Berichtigungshinweis im BGBl. liegt nicht vor. Das Wort „Redaktionsversehen“ verwenden die Erläuterungen nur zu § 45 Abs 3 und 4, nicht hier. (Diese Stellen sind im Kopf des Moduls nachgewiesen.)

Rechtsprechung zu § 19 und § 5 EPG: keine gefunden (Justiz, VwGH, VfGH).

## Was das Modell tut

`EPG.Nichtigkeit` liest den Verweis als das Verwandten- und Adoptionsverbot des geltenden § 5 Abs 1 Z 2, bei vor dem 1. August 2025 begründeten Partnerschaften das der damaligen Z 3 (`EPG.Nichtigkeit.Grund.verwandtschaft`). Das ist eine ausdrücklich genannte **Lesart**, der Wortlaut sagt es nicht. Ob auch das Adoptionsverbot gemeint ist, entscheidet das Modell nicht.

Die Verweisprüfung `Grundlagen.Verweispruefung` zeigt den Unterschied mit dem Kernel: Für eine Partnerschaft vom 31. Juli 2025 trifft der Verweis (`Grundlagen.Verweispruefung.epg_verweis_alt_trifft`), für eine vom 1. August 2025 fehlt das Ziel (`Grundlagen.Verweispruefung.epg_verweis_neu_fehlt`), über die Begründungstage hinweg ist er teilweise leer (`Grundlagen.Verweispruefung.epg_verweis_teilweise_leer`). Im Register: `Befunde.Register.befund_epg_verweis`.

Verweis auf die Spannung „Der Verweis in § 19 Abs 2 Z 4 geht ins Leere“ im Kopf von `EPG.Nichtigkeit` (siehe [Spannungen](../spannungen.html)) und auf Issue #166.
