# Nacharbeit zum Review Thema G (`baum-g`)

Stand 30. Dezember 2026. Review: `reviews/2026-12-30-baum-g-review.md` (7 K1, 16 K2, 9 K3). Alle Änderungen am Normtext geprüft. „Seite“ heißt die Seite unter `site/`.

## K1

| Punkt | Ergebnis |
|---|---|
| K1-1 | Behoben (Bild Heim): Gerichtsfrage vor „schon beendet?“, vorläufig vom Beschluss nach Verhandlung getrennt, Rekursfrist und Berechtigte genannt, „weiß nicht“ führt zur Bewohnervertretung. Als zwei Fragen statt einer mit vier Antworten. |
| K1-2 | Behoben: `wohnort` liest `lehntAb`, neues Argument „Wohl erheblich gefährdet“, Ergebnis `unterbleibt` mit eigenem Satz; § 257 Abs 3 gilt auch bei Gefährdung weiter. Seite und Kästen angepasst. |
| K1-3 | Behoben: Kind wird vor Sterbebegleitung gefragt; `pflege_art_reihenfolge` über alle Kombinationen. |
| K1-4 | Behoben: „voll genutzt und neue Therapie: noch 2× je bis 9“. |
| K1-5 | Behoben: „Sofort beantragen“ mit beiden Fristen. |
| K1-6 | Behoben (Seite Angehörige, Geld). |
| K1-7 | Behoben (Seite, Abschnitt Angehörigenbonus): alle Voraussetzungen des § 21h, Grenzen 2026 und 2027 aus `BPGG.Angehoerigenbonus`, nur eine Person je Pflegefall, „kann“. |

## K2

| Punkt | Ergebnis |
|---|---|
| K2-1 | Behoben: zweite Woche im Kasten, Bedingungen auf der Seite (mit genau zwölf offen). |
| K2-2 | Behoben: Frage nennt Bund, Land, Gemeinde; Ausnahmen des § 1 AVRAG samt Hausgehilfen (§§ 12 bis 14b) auf der Seite. Der Kasten sagt nur „andere, oft ähnliche Regeln“. |
| K2-3 | Behoben: Pflegekind und Kind des Partners im Haushalt bei „Ja“. |
| K2-4 | Behoben: „unklar“ bei der Betriebsgröße führt zu eigenem offenen Kasten. |
| K2-5 | Behoben (Seite): fünf Kalendertage; § 15 nennt keine Anfechtungsfrist; zwei Wochen als Rat. |
| K2-6 | Behoben: Seite Angehörige mit nummerierten Bildern und `SVG:`-Zeilen. |
| K2-7 | Behoben (`freiheit-psychiatrie`, „auf eigenen Wunsch“): Patientenanwaltschaft verlangen, auch später prüfbar (3 Jahre). |
| K2-8 | Behoben (Einleitung der Seite Freiheit). |
| K2-9 | Behoben: drei Stufen in der Psychiatrie; „nachträglich“ nennt die laufende Rekursfrist. |
| K2-10 | Behoben: zwei Gutachten nur beim ersten Mal über ein Jahr. |
| K2-11, K2-12 | Behoben (Vertretung). |
| K2-13 | Behoben: nur noch „unklar, ob es eine wirksame gibt“, mit dem Wortlaut zur Suche. |
| K2-14 | Behoben: befristetes Pflegegeld als Frage in Bild 6 und auf der Seite. |
| K2-15 | Behoben: keine Aussage, wen die AK vertritt, „kostenlos“ gestrichen. |
| K2-16 | Behoben: Seite und Bild 3 nennen den Ausschluss; ob der Kurzanspruch zählt, ist offen. |

## K3

| Punkt | Ergebnis |
|---|---|
| K3-1 | Behoben: „überwiegend (auch in der Wohnung)“. |
| K3-2 | Behoben: „Unsicher? Antrag stellen“. |
| K3-3 | Behoben: Irrtum, List, nicht ernstlich. |
| K3-4 | Behoben: „erwachsene Kinder oder Enkel“. |
| K3-5 | Behoben: Antragsberechtigte; kein Rekurs gegen die vorläufige Entscheidung. |
| K3-6 | Behoben: Einrichtungsfrage und Kasten „anders“. |
| K3-7 | Behoben: „wohl vorbei“ nur bei sicher mehr als drei Jahren. |
| K3-8 | Behoben: Pflegegeld beim Antritt, früh beantragen. |
| K3-9 | Behoben: Rechtsmittel nach dem Bescheid (Frist laut Belehrung, nicht am Gesetz geprüft); Anleiten und Beaufsichtigen nach § 4 EinstV. |

## Vergleichssätze und Prüfungen

* Sätze erweitert: Reihenfolge und Rehabilitation in Bild 1, Pflegegeldstufen 0 bis 7 mit Demenz in Bild 2, unklare Betriebsgröße, Bild 4 ohne Versicherung; `erneutMoeglich` und `weitereWoche` in `pflege_dauern_wie_modell`.
* `verify/option_alle.json`: `BPGG/DiagrammPflegegeld` eingetragen. `stand/PatVG`: § 18a (`NOR40211871`) mit Hash; `stand/ABGB` § 250 um das Modul ergänzt. Von `ris.py` nebenbei geänderte fremde `stand/`-Dateien verworfen.
* Alter Bericht berichtigt.
* Bau der betroffenen Module grün, `dot_export.sh --pruefen` OK, `module_erzeugen.py --pruefen` OK. Mutation `wohnort`: 20 von 20 gültigen getötet (7 ungültig).
* `alle.sh`: 66 von 69 grün. Rot: `zitate`, `stellen`, `quellen`. Keine Fehlerzeile nennt eine Datei, die dieser Branch gegenüber `origin/main` ändert. Offen in `quellen`: `ZPO/DiagrammVerweiseDaten.lean` veraltet und fremde Zitate (EO, JN, ZPO).
* `vorpruefung.py --gegen origin/main`: 2 Hinweise wie zuvor.

## Zweifel

* Karenz und Teilzeit: ob schon der Kurzanspruch „angetreten“ ist, ist offen.
* Zweite Woche Pflegefreistellung mit genau zwölf Jahren: offen.
* Pflegekarenzgeld und Versicherungszeit bei abgemeldeten Arbeitslosen: Seite verweist an das Sozialministeriumservice.

## Nicht geprüft

* AKG (wen die AK vertritt), Rechtsmittel gegen Bescheide zum Pflegekarenzgeld.
* Rechtsprechung: zu § 16 UrlG und § 21h BPGG nur Trefferliste, RS0109571 nur Rechtssatz; die Entscheidungen 10ObS181/01t, 10ObS121/99p, 10ObS280/00z und 7Ob186/06p wurden in den maßgeblichen Teilen gelesen.
* Ob `origin/main` allein dieselben roten Meldungen hat.

## Nicht gelaufen

Gate, Vollbau, npm-Bau, `check_snapshots.sh` (keine `Pruefungen`-Module geändert), Sichtprüfung im Browser.

## Bildbreiten

Über 800 pt: `freiheit-psychiatrie` (960), `freiheit-heim` (909), `vertretung-behandlung` (839). Grund sind die neuen Stufen und Kästen; schmaler ginge nur mit stärker gekürzten Texten. Alle anderen geänderten Bilder liegen unter 800 pt.

## Kontrolle danach (Koordinator)

* **Bild 1, Angehörige:** Die Eingangsfrage nimmt jetzt auch Land- und Forstarbeit und Beschäftigung im Haushalt aus (§ 1 Abs 2 Z 2 und Abs 4 AVRAG). Vorher stand das nur auf der Seite, und Hausangestellte lasen von einem Anspruch auf Familienhospizkarenz, den es für sie nach diesem Gesetz nicht gibt. Die Seite nennt zusätzlich Heimarbeit und die Stiftungen, Anstalten und Fonds nach § 1 Abs 2 Z 4.
* **Bild 6, Pflegegeld:** Der Kasten zum befristeten Pflegegeld sagt jetzt, dass ein Antrag nach den drei Monaten noch geht, aber Monate kostet (§ 9 Abs 1 und 2 BPGG).
* **Seite Vertretung:** Der Satz zu Besuchen und Post nennt die Bedingung wieder selbst (§ 250 Abs 4 ABGB); durch den eingeschobenen Satz zum Umzug bezog sich „nur dann“ auf etwas anderes.
* **Rote Prüfungen geklärt:** `zitate`, `stellen` und `quellen` waren rot, weil im örtlichen Zwischenspeicher die Texte von ZPO, JN und EO nach der Anti-SLAPP-Novelle fehlten oder veraltet waren. Nach dem Holen der 15 Dokumente und der ZPO-Gesamtfassung vom 29. Dezember 2026 laufen alle 69 Prüfungen ohne Fehler. Am Repo war dafür nichts zu ändern.
* Danach alle Bild-Module gebaut, Bilder neu erzeugt, `dot_export.sh --pruefen` OK.
