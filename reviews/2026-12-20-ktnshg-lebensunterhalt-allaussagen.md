# Review: K-SHG 2021 § 12, Allaussagen und Fragen (20. 12. 2026)

Geprüft: `AustrianLawLean/KtnSHG/LebensunterhaltAllaussagen.lean` (neu), `AustrianLawLean/Fragen/SozialhilfeKaernten.lean` (neu), Grundmodul `AustrianLawLean/KtnSHG/Lebensunterhalt.lean` (unverändert, nur gelesen), Eintrag in `site/befunde.md`. Maßstab: `.agents/skills/semantische-pruefung/SKILL.md`, AGENTS.md Abschnitt 3. Gesetzestext: § 12 und § 13 K-SHG 2021 aus `.ris-cache/GF_LrK_20000380_2026-12-17.html` (kein RIS-Abruf). Lean wurde nicht gestartet.

Klassen: 1 = Aussage in Prosa falsch gegenüber dem Satz oder dem Gesetz; 2 = Annahme oder Voraussetzung fehlt, die das Ergebnis ändert; 3 = Lesart oder Belegstand nicht sauber gekennzeichnet; 4 = Form, Stil, Nachweis.

## Was stimmt (nachgerechnet)

* `haushalt_ab_zwei`: 140 + 45 · (n − 2) = 45 · n + 50. Richtig.
* `pro_kopf_nicht_steigend` (≤) und `pro_kopf_ab_zwei_streng` (<): Richtung stimmt (n + 1 Personen gegen n, Kreuzmultiplikation), 70 auf 61,7 v. H. stimmt, die Gleichheit bei eins auf zwei (`pro_kopf_eins_zwei_gleich`) stimmt. Die Ungleichung ist als ∀ (n ≥ 1 bzw. n ≥ 2) bewiesen, wo die Prosa „für jede Personenzahl“ sagt.
* `alleinerziehend_zuwachs`: 33, 30, 27, danach 24 v. H. stimmt (21 plus 12, 9, 6, 3). `zuwachs_grenzen` 24 bis 33: stimmt.
* `alleinerziehend_gegen_paar`: Alleinerziehende ≤ Paar genau dann, wenn Zuschlag(k) ≤ 40, das ist k ≤ 7 (Zuschlag 39 bei k = 7, 42 bei k = 8). Zahlen 286/287 und 310/308 stimmen. Name und Darstellung („Folge der Lesart, kein Wortlaut“, „Das Gesetz vergleicht beide Haushaltstypen nicht“) sind korrekt; der Satz wird nicht als Gesetzesaussage ausgegeben.
* `summe_abgerundet`, `summe_zerlegung`, `summe_voller_euro`: Richtung und Zahlen stimmen („weniger als ein Cent“, „höchstens einen Cent kleiner und nie größer“). Das Gesetz regelt in § 12 und § 13 keine Rundung (Suche nach „Rundung/gerundet/Cent“ im Zwischenspeicher ohne Treffer); „Lesart: Rundung nach unten“ ist gekennzeichnet.
* Die Z 4 Zuschläge gelten nach dem Wortlaut nur für „alleinerziehenden Personen“; das Modell wendet sie nur in `alleinerziehendPct` an, das Paar bekommt sie nicht. Das ist richtig umgesetzt.
* Fragen: Die Beweise tragen die Antworttexte (Frage 1: `pro_kopf_ab_zwei_streng 2`; Frage 2: 310 gegen 308 und 286 gegen 287; Frage 3: 185 000 Cent).

## Funde

### Klasse 1 (1)

1. **`zuwachs_nicht_steigend`: Prosa sagt das Gegenteil.** Befund „Zuwachs je Kind bei Alleinerziehenden“: „…und sinkt nie, wenn ein Kind dazukommt (`zuwachs_nicht_steigend`)“. Docstring des Satzes: „Der Zuwachs je Kind sinkt nie, wenn ein Kind dazukommt (Stufen 33, 30, 27, dann 24)“. Der Satz beweist, dass der Zuwachs nicht steigt, und die Stufen 33, 30, 27, 24 zeigen, dass er sinkt. „sinkt nie“ ist falsch; richtig: „steigt nie“ bzw. „sinkt oder bleibt gleich“ (ab dem vierten Kind gleich 24). Der Name des Satzes ist richtig, beide Prosastellen (Befund, Docstring) sind zu ändern. Zum Vergleich: Der Docstring von `zuschlag_steigt` im Grundmodul verwendet „sinkt nie“ richtig.

### Klasse 2 (2)

2. **§ 13 (Deckelung) ändert Frage 1 und Frage 3 sicher, nicht nur möglicherweise.** § 13 Abs 1: Die Summe der Geldleistungen nach § 12 Abs 2 für volljährige Hilfesuchende einer Haushaltsgemeinschaft ist „mit 175 vH“ des Richtsatzes begrenzt (Ausnahmen: Z 6, § 10 Abs 5). Drei Erwachsene ohne Kinder kommen nach dem Modell auf 185 v. H. und überschreiten die Grenze von 175 v. H. In Frage 1 steht „je Person gut 61 statt 70 v. H.“ und in Frage 3 „1 850 Euro“, ohne Hinweis auf § 13; nur Frage 2 nennt die Deckelung („kann das Ergebnis ändern“). Der Kopf des Moduls nennt § 13 nur als „Nicht modelliert“ (Befund `alleinerziehend_gegen_paar`), die Befunde zu `pro_kopf_…` und zur Rundung nennen es nicht. Die Sätze bleiben im Modell richtig, aber die Antworten lesen sich wie ein Betrag, den eine Haushaltsgemeinschaft aus drei Erwachsenen erhält, obwohl das Gesetz bei dieser Konstellation schon bei der Summe deckelt (Grenze 175 v. H., je Person dann höchstens 58,3 v. H.). Vorschlag: In Frage 1 und 3 (und im Befund zu `pro_kopf_…`) die Annahme „ohne Deckelung nach § 13; bei drei Erwachsenen greift sie, weil 185 über 175 v. H. liegt“ nennen. Der Anteil nach Abs 4 (gleichmäßige Aufteilung der Summe der Z 2 auf die volljährigen leistungsberechtigten Personen) ist ohnehin die Grundlage für „je Person“.
3. **Abs 4 nicht genannt.** „Anteil je volljähriger Person = Prozentsatz geteilt durch Personenzahl“ ist ausdrücklich Wortlaut von § 12 Abs 4 Satz 1 („…ist rechnerisch auf alle volljährigen leistungsberechtigten Personen in der Haushaltsgemeinschaft gleichmäßig aufzuteilen“). Weder der Kopf noch die Befunde noch das Grundmodul führen Abs 4 an (auch nicht unter „Nicht modelliert“). Die Pro-Kopf-Sätze haben damit einen Gesetzesgrund, der nicht genannt ist; zugleich ist die Beschränkung auf „leistungsberechtigte“ Personen (nicht alle volljährigen) nicht erwähnt. Außerdem gilt der Befund „von einer auf zwei Personen bleibt er bei 70 v. H.“ für `haushaltErwachsenPct 1` (Z 2, eine volljährige Person in Haushaltsgemeinschaft mit anderen, etwa mit Kindern), nicht für den Übergang von der alleinstehenden Person (Z 1: 100 v. H.) zum Paar (70 je Person); der Satz „kommt eine volljährige Person dazu“ ist dort leicht missverständlich. Bitte im Befund kurz klarstellen.

### Klasse 3 (3)

4. **Der Kopf behauptet eine Kennzeichnung im Grundmodul, die dort nicht steht.** Kopf von `LebensunterhaltAllaussagen`: „Die Rechenwege der Prozentstufen sind dort Lesarten (Z 2 lit a und b …; Z 4: die Zuschläge … zusammengerechnet)“. Im Grundmodul steht nur die Lesart der Z 2 („Lesart der Z 2 lit a und b“, Docstring `haushaltErwachsenPct`). Die kumulative Z 4 (`alleinerziehendZuschlagPct`: 12, 21, 27, 30 …) trägt dort keinen Vermerk „Lesart“. Dasselbe gilt für Z 3: Der Wortlaut sagt bei Z 3 „für in Haushaltsgemeinschaft lebende unterhaltsberechtigte minderjährige Personen 21 vH“ ohne „pro“ (anders als Z 2 lit a „pro leistungsberechtigter Person“); „je minderjähriger Person“ (`minderjaehrigPct k = 21 * k`) ist eine Lesart, die nirgends als solche benannt ist. Folge: Der Satz `alleinerziehend_gegen_paar` hängt an Z 3 je Kopf und Z 4 kumulativ; er ist im neuen Modul als „Folge der Lesart“ gekennzeichnet, die Lesarten selbst aber nur teilweise. Vorschlag: Im neuen Kopf selbst die drei Lesarten (Z 2 lit a und b, Z 3 je Person, Z 4 kumulativ je Zählung) nennen und die Aussage über das Grundmodul auf Z 2 beschränken (oder das Grundmodul ergänzen).
5. **Kein Satz zeigt, was die Lesart ändert** (AGENTS.md, „Offene Lesarten nicht im Code entscheiden“: eine fest verdrahtete Lesart ist nur zulässig, wenn der Doc-Kommentar sie nennt und ein Satz den Unterschied an einem Beispiel zeigt). Für Z 4 (nicht kumulativ: nur die Stufe der letzten Person) und für Z 3 (nicht je Kopf) fehlt solch ein Beispiel; bei Z 2 lit a und b ebenso (Lesart: 70 für jede, dazu 45 ab der dritten). Die Kippstelle „acht Kinder“ in `alleinerziehend_gegen_paar` hängt davon ab, wie groß der Zuschlag wird (Zuschlag 42 gegen Differenz 40): bei einer anderen Lesart wandert sie. Mindestens ein Satz oder `example` mit der Gegenlesart und deren Ergebnis, oder eine offene Eingabe für die Lesart.
6. **Befund in `site/befunde.md` ohne Annahmen.** „Alleinerziehende liegen erst ab acht Kindern über einem Paar mit denselben Kindern.“ nennt weder die Lesarten (Z 3 je Kind, Z 4 kumulativ) noch, dass das Gesetz die Haushaltstypen nicht vergleicht, noch „ohne Deckelung nach § 13“ (AGENTS.md: Befunde klar abgrenzen). Der Satz ist im Befund des Moduls richtig eingeschränkt, in der Sammelseite nicht. Auch dort wäre „Folge der Lesart des Modells, ohne Deckelung nach § 13“ nötig. (`tools/stellen.py` meldete nach dem Lauf nichts zu KtnSHG, `tools/hinweise.py --nur-fehler`: 0 Fehler.)

### Klasse 4 (3)

7. **Frage 3 ist keine Ja/Nein-Frage.** „Rundet die Summe für drei Erwachsene auf oder ab?“ (Fragen-Regel: Fragen beginnen mit Ja/Nein-Form). Vorschlag: „Ist die Summe bei einem Richtsatz von 1 000 Euro für drei Erwachsene ein glatter Eurobetrag?“ oder „Gerundet wird dabei nicht, wenn der Richtsatz in vollen Euro angegeben ist?“ Frage 1 und 2 beginnen ordentlich (Bekommt …?), nennen aber (Fund 2) nicht alle Annahmen.
8. **`haushalt_ab_zwei` ist ein Hilfssatz und steht trotzdem als Befund** („Geschlossene Form“), mit `@key p12/abs2/z2`. AGENTS.md: Sätze, die nur eine Definition entfalten, stehen nicht als Schlüsselsatz in Befund oder Modultabelle, und ein `@key` steht nur an dem, was die Stelle abbildet. Der Docstring weist ihn als Hilfssatz aus; Befund-Eintrag streichen oder als Hilfssatz kennzeichnen, `@key` an die Definition `haushaltErwachsenPct` im Grundmodul (falls dort gewollt).
9. **„tritt der Unterschied nicht auf (`summe_voller_euro`)“** (Befund Rundung): Der Satz `summe_voller_euro` zeigt, dass `summe` bei vollen Euro exakt ist; dass dann `summe r a + summe r b = summe r (a + b)` gilt, folgt, steht aber nicht als eigener Satz (nur als `example` mit 101 Cent und 50 + 50). Entweder den Folgesatz beweisen oder die Prosa auf „die Summe geht ohne Rest auf“ beschränken.

## Zu den vier Prüfpunkten des Auftrags

1. Prosa gegen Sätze: ein Fehler (Fund 1), sonst stimmen Zahlen, Richtungen und Namen (`_streng`, `_nicht_steigend`, `_gegen_paar` sind korrekt; kein `_gdw` verwendet, `alleinerziehend_gegen_paar` ist tatsächlich eine Äquivalenz, der Name sagt „gegen“, nicht „gdw“, das ist unproblematisch).
2. Gegen den Gesetzestext: Z 2 lit a/b, Z 3, Z 4 sind sinnvoll gelesen, aber nur Z 2 ist im Grundmodul als Lesart gekennzeichnet (Funde 4, 5). `alleinerziehend_gegen_paar` ist richtig als Folge der Lesart dargestellt.
3. Fragen: Frage 1 und 2 beginnen mit Ja/Nein-Form und benennen Lesarten (Frage 1 „im Modell, ohne Kinder, ohne Rundung“; Frage 2 „Modelllesart“, § 13 genannt); Frage 3 ist keine Ja/Nein-Frage (Fund 7); Frage 1 und 3 lassen § 13 aus (Fund 2).
4. Verschwiegenes: Dass die Z 4 Zuschläge nur für alleinerziehende Personen gelten, ist im Modell richtig umgesetzt, aber an keiner Stelle im Befund ausdrücklich gesagt („Paare bekommen keinen Zuschlag“); sinnvoll als halber Satz im Befund `alleinerziehend_gegen_paar` (Klasse 4, in Fund 6 mitzunehmen). Verschwiegen sind sonst Abs 4 (Fund 3) und die sichere Wirkung von § 13 bei drei Erwachsenen (Fund 2).

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Maßnahme |
|---|---|
| 1 | „sinkt nie“ in Befund und Docstring von `zuwachs_nicht_steigend` zu „steigt nie“ (Zuwachs sinkt von 33 auf 24 und bleibt dann gleich). |
| 2 | § 13 Abs 1 (175 v. H., Text im Zwischenspeicher gelesen) im Kopf, im Befund zu `pro_kopf_…` und in Frage 1 und 3 als Annahme genannt; bei drei Erwachsenen (185 v. H.) greift sie. |
| 3 | § 12 Abs 4 Satz 1 im Kopf als Grund des Anteils je Person genannt; Befund zum Übergang eins auf zwei klargestellt (Z 2, nicht Z 1 gegen Paar). |
| 4 | Kopf nennt die drei Lesarten (Z 2, Z 3 je Person, Z 4 kumulativ) selbst; Aussage über das Grundmodul auf Z 2 beschränkt. Das Grundmodul bleibt unverändert. |
| 5 | `example` mit der Gegenlesart der Z 4 (nur letzte Stufe): 271 gegen 308 v. H. bei acht Kindern. |
| 6 | Befund in `site/befunde.md` mit Lesart, ohne Vergleich im Gesetz und ohne § 13 ergänzt; Hinweis auf die Z 4 nur für Alleinerziehende im Modulbefund. `@key` entfernt, damit `tools/stellen.py` das Modul nicht als beanspruchend wertet. |
| 7 | Frage 3 als Ja/Nein-Frage umformuliert. |
| 8 | `haushalt_ab_zwei` im Befund als ausgewiesener Hilfssatz gekennzeichnet, `@key` entfernt. |
| 9 | Neuer Satz `summe_zerlegung_voller_euro` beweist die Prosa. |
