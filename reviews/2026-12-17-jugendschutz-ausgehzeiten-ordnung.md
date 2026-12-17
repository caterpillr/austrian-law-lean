Gemini nicht verfügbar (Kontingent erreicht); Prüfung durch einen Claude-Subagenten.

# Review: Jugendschutz, Ausgehzeiten der neun Länder (Ordnung und Monotonie)

Geprüft: `AustrianLawLean/Jugendschutz/Ausgehzeiten.lean`, `AustrianLawLean/Fragen/JugendschutzAusgehzeiten.lean`, die `erlaubteZeit`-Definitionen und Kopfzitate von BgldJSchG, KJSG, NOeJG, OoeJSchG, SJG, StJG, TJG, VbgKJG (je `Querschnitt.lean`) und `WrJSchG/Ausgehzeiten.lean`, dazu `Jugendschutz.lean` (Doppelungen). Kein RIS-Zugriff; die Kopfzitate gelten als wörtlich geprüft. Nichts gebaut oder geändert.

## Ergebnis in Kürze

* Achse 1 (Gesetz ↔ Modell): Die Zeiträume in `erlaubteZeit_minuten` stimmen für alle neun Länder mit den `erlaubteZeit`-Definitionen und den zitierten Texten überein. Standard (Bgld § 8, Ktn § 8, NÖ § 15, Stmk § 15, Tirol § 13, Vbg § 12, Wien § 8): unter 14 von 5:00 bis 23:00 Uhr, 14 und 15 von 5:00 bis 1:00 Uhr, ab 16 frei. OÖ § 5: 5:00 bis 22:00 Uhr bzw. 5:00 bis 24:00 Uhr (24:00 ist 0:00, also `t.minute = 0`). Salzburg § 24: unter 12 bis 21:00 Uhr (Kind nach § 22 Z 1 unter 12), 12 und 13 bis 23:00 Uhr, 14 und 15 bis 1:00 Uhr. Die Altersgrenzen („bis zur Vollendung des 14. Lebensjahres“, „bis zum vollendeten 16.“) sind mit `< 14` und `< 16` richtig umgesetzt; die Kinderdefinitionen von Ktn, Tirol, Vbg und Stmk (unter 14) stimmen.
* Die Beweise (`erlaubteZeit_monoton`, `ooe_strenger_als_standard`, `salzburg_strenger_als_standard`, Gegenbeispiele, `laender_gleich_gdw`) tragen, was ihre Namen sagen. Ich habe die Aussagen in Worten und an Zahlen nachgerechnet (OÖ ⊆ Standard, Salzburg ⊆ Standard, OÖ und Salzburg unvergleichbar, drei Klassen).
* Achse 2 (Fragen): Alle drei Antworten stimmen. Frage 1: 13 Jahre, 22:30 Uhr, nur OÖ nein (acht andere Länder ja, Salzburg erlaubt bis 23:00). Frage 2: Monotonie von 12 auf 15. Frage 3: OÖ und Salzburg nicht ordenbar, „übrigen sieben Länder“ stimmt.
* 5 Funde (2 × Klasse 2, 1 × Klasse 3, 2 × Klasse 4).

## Funde

### 1. Klasse 2: Lesart der Grenzminute falsch begründet („Wortlaut sagt nicht“)

Datei `AustrianLawLean/Jugendschutz/Ausgehzeiten.lean`, Modulkopf, Absatz „Lesart der Grenzen“ (dazu `grenze_standard`).

Der Kopf sagt: „Die Gesetze beschreiben die verbotene Zeit ‚von … Uhr bis … Uhr‘; ob die genaue Minute der Grenze dazugehört, sagt der Wortlaut nicht.“ Das stimmt nur zum Teil:

* Wien (§ 8), Burgenland, NÖ, Steiermark und OÖ beschreiben die **erlaubte** Zeit („nur in der Zeit von 5 Uhr bis 23 Uhr erlaubt“). Dort ist „Grenzminute erlaubt“ die naheliegende Lesart.
* Kärnten (§ 8 Abs 1), Salzburg (§ 24 Abs 1), Tirol (§ 13) und Vorarlberg (§ 12 Abs 1) beschreiben die **verbotene** Zeit („von 23.00 Uhr bis 5.00 Uhr“, „von 1.00 Uhr bis 5.00 Uhr“). Bei dieser Fassung gehören 23:00, 1:00 und 5:00 nach dem Wortlaut eher zur verbotenen Zeit. Das Modell setzt dort das Gegenteil an (erlaubt), und das gilt für vier der neun Länder.

Die Lesart ist also keine neutrale Wortlautlücke, sondern in vier Ländern gegen die näherliegende Lesart gewählt. Auch der Hinweis im Kopf von `KJSG/Querschnitt.lean` („im Modell ohne 23:00 bzw. 1:00 und 5:00 als Grenzwert … als erlaubt 5:00–23:00 … modelliert“) ist missverständlich formuliert.

Vorschlag: Im Kopf zwischen den zwei Formulierungsarten unterscheiden (erlaubt: Wr, Bgld, NÖ, Stmk, OÖ; verboten: Ktn, Sbg, Tirol, Vbg). Sagen, dass die einheitliche Lesart „Grenzminute erlaubt“ für die vier Verbotsländer gegen den nächstliegenden Wortlaut geht und nur der Vergleichbarkeit dient. „sagt der Wortlaut nicht“ ersetzen durch „bei der Verbotsfassung eher verboten, bei der Erlaubtfassung eher erlaubt“.

### 2. Klasse 2: Der Satz „Ordnung und Monotonie bleiben unter der Gegenlesart gleich“ gilt nur bei einheitlicher Lesart

Datei `AustrianLawLean/Jugendschutz/Ausgehzeiten.lean`, Modulkopf, letzter Satz der Lesart; betroffen `standard_gleich`, `laender_gleich_gdw`, `ooe_strenger_als_standard`, `salzburg_strenger_als_standard`, Befunde „Sieben Länder“ und „Genau eine Gruppe“.

Nachgerechnet: Wird die Grenzminute in **allen** Ländern gleich ausgeschlossen (offene Intervalle), bleiben Monotonie, OÖ ⊆ Standard, Salzburg ⊆ Standard und die Unvergleichbarkeit erhalten. Das ist richtig. Wird die Grenze aber, wie der Wortlaut nahelegt (Fund 1), **länderweise verschieden** gelesen (Verbotsländer: Grenze verboten; Erlaubtländer: Grenze erlaubt), dann:

* Die „sieben Länder“ sind an den Grenzminuten 23:00, 1:00 und 5:00 nicht mehr gleich (z. B. Wien 13 Jahre 23:00 erlaubt, Tirol nicht). `standard_gleich` und `laender_gleich_gdw` gelten dann nicht, es gäbe zwei Standardgruppen.
* `ooe_strenger_als_standard` bricht für die Verbotsländer: OÖ erlaubt 5:00 (Erlaubtfassung), Tirol, Ktn, Sbg und Vbg nicht.

Die Befunde „Sieben Länder haben dieselbe Ausgehzeit“ und „Genau eine Gruppe“ gelten also nur unter der einheitlichen Lesart. Der Kopfsatz sagt das für die Gegenlesart richtig, übergeht aber den wahrscheinlichsten Fall der gemischten Lesart.

Vorschlag: Den Satz ergänzen („gilt bei einheitlicher Lesart in allen Ländern; bei länderweise nach der Fassung (erlaubt/verboten) gewählter Lesart zerfällt die Standardgruppe an den Grenzminuten 23:00, 1:00 und 5:00, die Ordnung OÖ/Salzburg gegen Standard hängt dann an der Grenze“). Die Aussage der Befunde dort ausdrücklich an die einheitliche Lesart binden. Optional: ein Satz, der die Gleichheit „bis auf die Grenzminuten“ beweist (`t.minute` nicht in {300, 60, 1380} bzw. nicht auf einer Grenze).

### 3. Klasse 3: Befundtitel „Genau eine Gruppe“ sagt das Gegenteil dessen, was gilt

Datei `AustrianLawLean/Jugendschutz/Ausgehzeiten.lean`, Modulkopf, Befund „Genau eine Gruppe (`laender_gleich_gdw`)“.

Der Satz `laender_gleich_gdw` beweist eine Äquivalenz mit **drei** Klassen (Standardgruppe mit sieben Ländern, OÖ allein, Salzburg allein). „Genau eine Gruppe“ klingt nach einer einzigen Gruppe und widerspricht dem Text darunter („Oberösterreich und Salzburg weichen von allen anderen ab“). Der Satz selbst und sein Docstring sind in Ordnung.

Vorschlag: Titel „Drei Gruppen: Standard, Oberösterreich, Salzburg (`laender_gleich_gdw`)“.

### 4. Klasse 4: Grenzen der Ausgehzeiten sind nicht beidseitig abgesichert

Datei `AustrianLawLean/Jugendschutz/Ausgehzeiten.lean`, `grenze_standard`, `erlaubteZeit_minuten`.

`grenze_standard` sichert nur die Uhrzeitgrenzen (23:00/23:01, 5:00/4:59) für **13-Jährige in der Standardgruppe** ab. Es fehlen Sätze oder `decide`-Beispiele für:

* 14 und 15 Jahre: 1:00 erlaubt, 1:01 nicht, 5:00 erlaubt, 4:59 nicht.
* Altersgrenzen: 13 gegen 14 Jahre um 0:30 Uhr, 15 gegen 16 Jahre um 3:00 Uhr (jeweils für ein Land der Standardgruppe).
* OÖ: 22:00 erlaubt, 22:01 nicht (unter 14); 0:00 erlaubt, 0:01 nicht (14 und 15), 4:59 nicht.
* Salzburg: 11 gegen 12 Jahre um 21:30 Uhr (erlaubt erst ab 12), 21:00 erlaubt, 21:01 nicht (unter 12), 12 und 13 Jahre bis 23:00.

Die Sätze `erlaubteZeit_minuten` und die Monotonie schützen die Zahlen nur gegenüber den Länderdefinitionen, nicht gegenüber dem Gesetz. Eine Mutation einer Länderdefinition (z. B. OÖ 22 auf 23) würde allerdings an `ooe_echt_strenger` brechen; Mutationen an 14/16-Grenzen oder am 1:00-Wert nicht.

Vorschlag: Je ein Satz `grenze_14_15`, `grenze_ooe`, `grenze_salzburg` mit `decide`; Mutationstest (`tools/mutiere.py`) über die Länderdefinitionen laufen lassen.

### 5. Klasse 4: Doppelungen zu `Jugendschutz.lean` und `WrJSchG/Ausgehzeiten.lean`

Dateien `AustrianLawLean/Jugendschutz.lean` (`wien_nie_strenger_als_ooe_ausgehzeit`, `wien_nie_strenger_als_salzburg_ausgehzeit`, `oberoesterreich_einziges_land_13_um_2230`, `oberoesterreich_einziges_land_15_um_0030`, `salzburg_einziges_land_ab_21_uhr`) und `AustrianLawLean/WrJSchG/Ausgehzeiten.lean` (`erlaubteZeit_minuten`, `erlaubteZeit_monoton`).

Die neuen Sätze `ooe_strenger_als_standard` und `salzburg_strenger_als_standard` (mit `standard_gleich` für Wien) enthalten `wien_nie_strenger_als_*` als Sonderfall; `erlaubteZeit_monoton .wien` ist `WrJSchG.erlaubteZeit_monoton`. Das Modul nennt die Wiener Monotonie im Kopf, aber `Jugendschutz.lean` verweist nicht auf die neuen Sätze, und der alte Satzdoppel (zwei Beweise je Aussage) kann auseinanderlaufen. Zudem heißt `Jugendschutz.erlaubteZeit_minuten` wie der Wiener Satz mit anderer Form (ein Land-Parameter), was bei `open` zu Mehrdeutigkeit führen kann.

Vorschlag: Die alten Sätze in `Jugendschutz.lean` mit einem Querverweis versehen (Docstring: „Sonderfall von `ooe_strenger_als_standard`“) oder als Korollar beweisen; sonst nichts ändern.

## Geprüft ohne Fund

* Name `standard_gleich`: sagt „gleich wie Wien“ für die sechs weiteren Länder; Beweis eine Entfaltung, im Docstring als Gleichheit der `erlaubteZeit` genannt; ein tragfähiger Satz, kein Rechtsprechungssatz behauptet.
* `ooe_*_strenger_als_standard` und `*_echt_strenger`: Richtung stimmt (OÖ/Salzburg erlauben weniger), beide Richtungen getrennt bewiesen.
* `ooe_salzburg_unvergleichbar`: beide Gegenbeispiele stimmen (13 Jahre 22:30: Salzburg ja, OÖ nein; 11 Jahre 21:30: OÖ ja, Salzburg nein).
* Modultabelle und `site/befunde.md`: „im Modell der erlaubten Zeit, ohne Begleitung und Ausnahmen“ ist genannt. Der Befund „Sieben Länder haben dieselbe Ausgehzeit“ trägt dort allerdings nicht die Lesart-Bindung aus Fund 2; bei einer Änderung des Kopfes den Befund mitziehen.
* Die Eingabe Alter in ganzen Jahren genügt, weil alle Grenzen Geburtstage sind.
* Keine Wertungs-Defaults, keine `sorry`, nichts Gate-Relevantes gesehen.


## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Kopf „Lesart der Grenzen“ neu: unterscheidet Erlaubt- und Verbotsfassung, nennt die vier Länder, in denen die einheitliche Lesart gegen den näherliegenden Wortlaut geht. |
| 2 | Kopf bindet die Befunde an die einheitliche Lesart und sagt, dass bei länderweiser Lesart die Standardgruppe an den Grenzminuten zerfällt (nicht bewiesen); Befund „Sieben Länder“ trägt den Hinweis. |
| 3 | Titel „Drei Gruppen“. |
| 4 | Sätze `grenze_14_15`, `grenze_ooe`, `grenze_salzburg` (beidseitig, `decide`). |
| 5 | Keine Änderung: die älteren Sätze bleiben unverändert, um bestehende Module nicht anzufassen; Überschneidung im PR-Text genannt. |

Keine Rechtsauskunft. Siehe README.
