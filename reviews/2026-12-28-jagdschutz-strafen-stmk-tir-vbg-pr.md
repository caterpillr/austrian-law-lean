# Review vor dem PR: Jagdschutz und Strafen Steiermark, Tirol, Vorarlberg, 28. 12. 2026

Zweite Gegenprüfung der sechs Module `StmkJagdG/`, `TirJagdG/`, `VbgJagdG/` (`Jagdschutz`, `Strafen`) und `Fragen/Jagdschutz.lean`: zuerst Normtext, Fragen und Signaturen, dann der Code. Ohne RIS-Abruf, ohne Build und Auswertung (Funde am Code gelesen). Keine Rechtsauskunft.

**Ergebnis:** Kein Fund der Klasse 1. Die acht Antworten und die Zahlengrenzen entsprechen dem Wortlaut. Vier Funde der Klasse 2.

**Klassen:** 1 = falsches Ergebnis, 2 = zu fest oder Prüfung fehlt, 3 = kleiner, 4 = Text.

## Klasse 2

1. **`VbgJagdG.Jagdschutz.pruefungsZulassung`:** § 52 Abs 3: „Zur Jagdschutzprüfung dürfen von der Landesregierung **nur** Personen zugelassen werden, die das 18. Lebensjahr vollendet und zwei Ausbildungsjahre … abgeleistet haben.“ Das ist eine notwendige Bedingung; `pruefungsZulassung 18 2 _` gibt `some true`.
   **Vorschlag:** `Option Wertung`: fehlt eine Bedingung, `.nein`, sonst `.offen`; oder in `…Voraussetzungen` umbenennen und im Docstring sagen, dass `true` keine Zulassung ist.
2. **`StmkJagdG.Jagdschutz.pruefungsnachweis`, Zweig `fremdePruefung && rechtlicherTeil`:** § 34 Abs 7 enthebt nur „mit Ausnahme des rechtlichen Teiles der Prüfung“. Dieser Teil ist Teil der steirischen Aufsichtsjägerprüfung; Abs 5 Satz 3: „Liegt die Ablegung der Aufsichtsjägerprüfung länger als fünf Jahre zurück“, braucht es den Kurs. Der Teil hat keinen Tag: Wer ihn 1990 bestanden hat, erfüllt den Nachweis ohne Kurs. Ob Abs 5 Satz 3 hier gilt, sagt der Text nicht.
   **Vorschlag:** `rechtlicherTeil : Option Datum`; bis zum fünften Jahrestag oder mit Kurs `ja`, sonst `offen` (Ergebnis als `Wertung`).
3. **`StmkJagdG.Jagdschutz.altbestellungErloschen`, Tag vor dem 6. 2. 2015:** `⟨2014,5,1⟩ none none ⟨2014,6,1⟩` gibt `some false`, ebenso für eine Bestellung von 2001 am Tag 2012. § 82f galt damals nicht; nach der früheren Fassung endete die Wirksamkeit spätestens mit der Jagdperiode (Ro 2014/03/0048 J07, J08, im Modulkopf genannt).
   **Vorschlag:** `tag < novelle2015` gibt `none`; im Docstring sagen, dass `false` nur „nicht nach § 82f erloschen“ heißt.
4. **`StmkJagdG.Jagdschutz.abgenommeneTrophaee`:** § 35 Abs 2: „Ansonsten ist die Trophäe **gemäß § 78** für verfallen zu erklären.“ Das Modell entscheidet „ohne Beschränkung auf Schonzeit oder Abschussplan“ und ohne Geldstrafe. Der Verweis kann auch die Voraussetzungen des § 78 mitnehmen; die Lesart ist nicht als solche genannt.
   **Vorschlag:** Eingaben für § 78 Abs 1 und `offen`, wenn Verschulden vorliegt, § 78 Abs 1 aber nicht erfüllt ist; Befund in `StmkJagdG/Strafen.lean` anpassen.

## Klasse 3

5. **`StmkJagdG.Strafen.wiederherstellungZulaessig`:** `some true` heißt nur „nicht nach § 77a Abs 2 ausgeschlossen“; die Voraussetzungen des Abs 1 sind keine Eingaben. Umbenennen (etwa `wiederherstellungNichtVerfristet`) oder im Docstring sagen.
6. **`geldstrafeImRahmen`, `TirJagdG`/`VbgJagdG.Strafen.imRahmen`:** 0 bis 6 Euro gelten als „im Rahmen“; § 13 VStG setzt 7 Euro als Mindestbetrag. Prüfen oder im Kopf nennen.
7. **`waffengebrauchZulaessig` (Stmk, Tir):** `some false` bei Angriff auf Gesundheit oder Sachen gilt nur für das Befugnisrecht; Notwehr (§ 3 StGB) bleibt unberührt. In „Annahmen“ und am Theorem sagen; bei Stmk `festnahmeZulaessig`/`durchsuchungZulaessig` ebenso „nach § 35, ohne § 7 StAOG“.
8. **`TirJagdG.Jagdschutz`, § 35 Abs 2 lit a** (anhalten, Identität, Gegenstände abnehmen, Fahrzeuge und Rucksäcke untersuchen) ist weder modelliert noch unter „Nicht modelliert“ genannt.
9. **`TirJagdG.Jagdschutz.regelfallUnzuverlaessig`:** Ein Ereignis nach `tag` zählt. Außerdem fehlt Ro 2017/03/0017 J06: Der Zeitraum ist im Zeitpunkt der Entscheidung zu messen, auch der des Verwaltungsgerichts. Zu J04 im Kopf ergänzen: Ein Regelfall ist eine unwiderlegliche Vermutung, auch wenn die Versagung unverhältnismäßig wäre.
10. **`TirJagdG.Jagdschutz.fortbildungVerletzt`:** § 33a Abs 4 Satz 2 (nach Verlängerung an der nächsten Veranstaltung teilnehmen) fehlt; nach `verlaengertBis` gilt die Pflicht als verletzt.
11. **`StmkJagdG.Jagdschutz.erloschen`:** § 34 Abs 11 verlangt eine Bestätigung über einen Kurs „innerhalb der letzten fünf Jahre“; `beginn` sagt nichts über das Alter des Kurses. Als Annahme nennen.
12. **`bestellbar` (Vbg), `weitereBestellungZulaessig` (Tir):** `ja` bzw. `true` prüft nur einen Satz (§ 52 Abs 1 Satz 2 bzw. §§ 32, 34 Abs 1 fehlen). Im Docstring sagen.

## Klasse 4

13. `Fragen/Jagdschutz.lean`: Die Fragen `frage_vbg_flaeche`, `…_wiederholung`, `…_eignung` nennen Vorarlberg nicht. Die Antwort zu `frage_vbg_eignung` sagt „die das Modell nicht trifft“; besser: „Offen. Ob jemand verlässlich und geeignet ist, muss erst beurteilt werden.“
14. Die Köpfe `TirJagdG/Strafen`, `VbgJagdG/Strafen` und `StmkJagdG/Jagdschutz` (§ 35) sagen „frühere Fassungen sind nicht gelesen“; laut Prüfblatt wurden die Vorgänger gelesen. Das Prüfblatt sagt, § 22 VStG stehe in den Köpfen; dort steht nur § 31. Entweder § 22 nennen oder das Prüfblatt berichtigen.
15. `berufsjaeger_grenze` heißt in `StmkJagdG` und `VbgJagdG` gleich (Namensräume verschieden).
16. `site/betraege.md`: Für Wanderer und Skifahrer wichtig wäre das Betreten einer Wildruhezone oder eines Sperrgebiets (Vlbg. § 68 Abs 2 lit j, bis 700 Euro; Tirol § 70 Abs 2 Z 21 für Wildruheflächen, bis 2 000 Euro). Fristen, Altersgrenzen und Meldepflichten: nichts Wesentliches.

## Rechtsprechung und Prüfblatt

* Gegen die gespeicherten Rechtssätze verglichen: Ro 2014/03/0048 J02, J04, J07, J08; Ra 2016/03/0089 L01; Ra 2024/03/0089 L02; 2007/03/0228 X01; Ro 2017/03/0017 J04, J05; Fr 2016/03/0005 F03; 2007/03/0246 X01. Die Wiedergaben passen (zu J04 siehe Fund 9). Keine gespeicherte jüngere Entscheidung sagt das Gegenteil.
* `VStG` § 31: Die Module behaupten nichts zur Verjährung der Strafe; § 77a Abs 2 ist keine Strafverjährung.
* „Ohne Wirkung“ nachgelesen: Tir § 2 (Abs 5 nennt den Jagdschutz nur als Begriff) und Vlbg. § 5 (Jagdjahr) tragen die Einordnung. Der dritte Abschnitt (etwa Stmk § 82, Tir § 30) liegt nicht im Zwischenspeicher und ist **nicht** nachgeprüft.

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | Behoben: `pruefungsZulassung` gibt `.nein`, wenn eine Bedingung fehlt, sonst `.offen`. |
| 2 | Behoben: `rechtlicherTeil` hat einen Tag; liegt er mehr als fünf Jahre zurück und fehlt ein Kurs, ist der Nachweis `.offen`. |
| 3 | Behoben: `altbestellungErloschen` gibt für Tage vor dem 6. 2. 2015 `none`; der Docstring sagt, was `false` heißt. |
| 4 | Behoben: `abgenommeneTrophaee` verlangt die Angabe zu § 78 Abs 1 und antwortet bei Verschulden ohne sie `.offen` (als Lesart genannt); Befund angepasst. |
| 5 | Behoben: umbenannt in `wiederherstellungNichtVerfristet`. |
| 6 | Im Kopf und am Docstring genannt: Der Mindestbetrag des § 13 VStG ist nicht geprüft. |
| 7 | In den „Annahmen“ der drei Module genannt. |
| 8 | Unter „Nicht modelliert“ aufgenommen. |
| 9 | Behoben: Ein Ereignis nach dem Stichtag zählt nicht; J04 und J06 stehen im Kopf. |
| 10 | Behoben: neue Eingabe für die versäumte nächste Veranstaltung nach einer Verlängerung. |
| 11 | Als Annahme am Docstring von `erloschen` genannt. |
| 12 | In den Docstrings gesagt. |
| 13 | Fragen nennen Vorarlberg; Antwort zur Eignung neu formuliert. |
| 14 | Köpfe sagen jetzt „nicht modelliert“; § 22 VStG ist genannt. |
| 15 | Kollidierende Satznamen dieses Pakets mit Zusatz für das Land versehen. |
| 16 | Nicht übernommen: `site/betraege.md` hat keinen Abschnitt für Verwaltungsstrafen, und die Höchstbeträge gelten für ganze Tatbestandslisten. |
