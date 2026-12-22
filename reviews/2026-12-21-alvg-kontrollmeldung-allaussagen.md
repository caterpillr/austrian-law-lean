# Review: Allaussagen zu §§ 49 bis 55 AlVG (2026-12-21)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md Abschnitt 3:

* `AustrianLawLean/AlVG/KontrollmeldungAuszahlungAllaussagen.lean`
* `AustrianLawLean/Fragen/KontrollmeldungAllaussagen.lean`

Grundlage ist `AustrianLawLean/AlVG/KontrollmeldungAuszahlung.lean` (unverändert; Wortlaut im Kopf dieser Datei). Der Build beider Module ist grün (`--wfail`). Kein `sorry`, kein `axiom`. Das RIS wurde nicht abgefragt: Der Wortlaut steht im Kopf des Basismoduls, und eine Rückfrage zu § 38 AlVG ergab im Repository (`AlVG/NotstandshilfeEinkommen.lean`), dass § 38 nur auf Abschnitt 1 (Art. 2) verweist, nicht auf die §§ 49 bis 55. Das `offen` für die Notstandshilfe in § 53 Abs 1 und § 55 Abs 1 ist deshalb vertretbar.

Ergebnis: Die Beweise tragen, was sie formal sagen. Gefunden wurde keine falsche Aussage (Klasse 1), aber mehrere Stellen, an denen Prosa und Namen mehr sagen als der Satz oder eine Lesart als Gesetzesaussage steht (Klasse 2).

## Klasse 1: falsche Aussage oder falscher Beweis

Keine.

## Klasse 2: Prosa stärker als der Satz, Lesart nicht gekennzeichnet

1. **„Randtage zählen mit“ trifft das Modell nicht** (Kopf der Allaussagen-Datei, Docstring `lesarten_ueber62_gdw`, Frage `frage_62_tage`). `ohneAnspruchUeber62` rechnet `g - v`: Der Tag der versäumten Meldung zählt, der Tag der Geltendmachung nicht (so steht es auch in den Spannungen des Basismoduls). Die Allaussagen und die Frage sprechen von „den Randtagen“ bzw. „den beiden Randtagen“, die mitzählen. Eine dritte Lesart (beide Randtage zählen, also `g - v + 1`) ist nicht modelliert; unter ihr wäre die Antwort der Frage bei 62 Tagen Unterschied „Ja, ein Tag“, nicht „Nein“. Die Antwort „Nein (im Modell der Lesart, dass die Randtage mitzählen)“ ist also nur für den Modellzähler richtig. Besser: „der Tag der Geltendmachung zählt nicht, der der versäumten Meldung zählt“ und der Hinweis, dass eine Lesart mit beiden Randtagen nicht modelliert ist. Betrifft: `lesarten_ueber62_gdw`, `lesarten_ueber62_unterschied`, `frage_62_tage`.
2. **„Für alle Tage“ ohne Bedingung** (Kopf, Abschnitt Anspruchsverlust). Die Sätze `ueber62_eq`, `ueber62_null_gdw`, `verlorenTage_eq`, `verlorenTage_null_gdw` haben die Voraussetzung `v ≤ g`. Für `g < v` ist das Ergebnis `none`; das steht im Kopf nirgends. Auch `lesarten_ueber62_gdw` ist ohne `v ≤ g` nicht aussagekräftig.
3. **Drittstaat: „führt immer zur anderen geeigneten Weise“** (Kopf, `auszahlungsweg_drittstaat`). Satz 1 nennt Konten in Inland, EWR und Schweiz, ohne „nur“; Satz 2 knüpft die andere Weise an „Überweisung nicht möglich“. Dass ein Drittstaatskonto zur „nicht möglichen“ Überweisung zählt, ist eine Lesart des Basismoduls (`kontoortZulaessig`), nicht Text. Die Sätze stehen ohne diesen Vorbehalt als Gesetzesaussage da. Lesart im Docstring nennen („im Modell: Konto außerhalb der genannten Staaten gilt als nicht überweisbar“).
4. **`vorzeitig_nicht_wiederholt_absicht_egal`, Kopf: „ist die Absicht unerheblich“.** Satz 3 nennt die Absicht nur als hinreichenden Grund bei wiederholter Auszahlung; für die nicht wiederholte sagt der Text nichts. „Unerheblich“ ist ein Umkehrschluss (AGENTS: Schweigen ist nicht „nein“; ein hinreichender Grund begründet nicht das Gegenteil bei seinem Fehlen). Der Satz beweist nur, dass das Modell die Absicht dort nicht liest. Der Docstring-Titel „unerheblich, Abs 3 Satz 3“ sollte lauten „im Modell ohne Wirkung; der Text schweigt“.
5. **`dritte_familie_nein_schlaegt_offen`: „Auszahlung an Familienangehörige ist `nein`“.** § 53 Abs 3 ist eine Ermächtigung („kann“) bei Sucht. Ohne Sucht ermächtigt Abs 3 nicht; ein Verbot sagt er nicht (andere Wege bestehen: Abs 1 Angehörige, Abs 2 Vertreter). Das Basismodul behandelt „sonstige Dritte“ deshalb als `offen` („Ermächtigung ohne Verbot“), liefert aber für Familienangehörige ohne Sucht `nein`; das ist uneinheitlich. Der neue Satz zementiert das als „feststehend schlägt offen“. Mindestens im Docstring: „Abs 3 ermächtigt nicht“, nicht „Auszahlung nein“; dazu ein Issue an das Basismodul (Rückgabewert und Beispiel `dritte_beispiele`). Zusätzlich: Die Sammelwertung `suechtig` fasst „trunksüchtig oder rauschgiftsüchtig“ zusammen (AGENTS: Wertung je Merkmal); „keine Sucht“ heißt hier beide `nein`.
6. **`hoechstbetrag_mono` (Kopf: „Höchstbetrag … monoton“).** Der Text nennt keine Formel, nur „unter Bedachtnahme auf die vorliegenden Anspruchstage“. `tagessatz * anspruchstage` ist eine Annahme des Basismoduls, und `Nat.mul_le_mul` ist ein reiner Entfaltungssatz. Ohne Kennzeichnung klingt es nach einer Eigenschaft des Gesetzes. Als „Annahme des Modells, nicht Text“ und „ausgewiesen“ kennzeichnen; nicht in die Aufzählung der bewiesenen Rechtsaussagen.
7. **`datenRechtzeitig_gdw`: „Die Frist wird nicht verschoben“.** Das ist Annahme (5) des Basismoduls (Pflicht des Dachverbands, kein Verfahren gegenüber einer Partei), keine Aussage des Textes. Der Satz entfaltet `datenRechtzeitig` und ist nicht als „ausgewiesen“ gekennzeichnet. Docstring und Kopf sollen „im Modell, nach Annahme (5)“ sagen.
8. **`einbehalt_moeglich_gdw`: Name und Kopf („Einbehalt genau dann möglich“).** Übersteigt der Einbehalt den Betrag, sagt der Text nichts (`none` = nicht geregelt); „möglich“ liest sich wie „zulässig“. Der Docstring des Satzes ist genauer („führt zu einem Betrag“); der Kopf und der Name sollten es auch sein (z. B. `einbehalt_ergibt_betrag_gdw`, „das Modell liefert einen Betrag“).
9. **`verlorenTage_ohne_beschaeftigung`: „Ohne Beschäftigung geht der ganze Zeitraum verloren“.** Das Basismodul lässt offen, wie Satz 2 zu Satz 1 steht (Spannungen: zwei getrennte Größen). Der Docstring entscheidet es zugunsten von Satz 1. Ebenso sagt die Antwort der Frage `frage_62_tage`: „Der Verlust läuft … hier 62 Tage“. Beides als Modellgröße formulieren („das Modell führt den Verlustzeitraum nach Satz 1 mit 62 Tagen; wie Satz 2 darauf wirkt, lässt der Text offen“). Der Klammersatz „Satz 3 ohne Abzug ist Satz 1/2 ohne die 62 Tage“ ist außerdem schwer verständlich.
10. **`gemeinde_ohne_verlangen_nein`: „muss die Gemeinde nie mitwirken“.** Gemeint ist: keine Pflicht nach § 55 Abs 1. Andere Pflichten (z. B. Amtshilfe) schließt der Satz nicht aus; „nie“ im Kopf ohne „nach § 55 Abs 1“ ist zu weit. Zudem ist das Ergebnis `nein` für „keine Pflicht nach § 55“ nur dann ein Umkehrschluss-freies `nein`, wenn „auf Verlangen“ als notwendige Bedingung gelesen wird (so liest es das Basismodul; als Lesart nennen).
11. **`gemeinde_unterschied_nur_auszahlung`: versteckte Hypothese.** Der Satz gilt mit `verlangt = true` (im Rumpf fest). Docstring und Kopf („unterscheiden sich nur bei der Auszahlung“) nennen die Bedingung „auf Verlangen“ nicht; bei fehlendem Verlangen sind beide Leistungsarten auch bei der Auszahlung gleich (`nein`).
12. **`dritte_gemeinde_verlaesslichkeit_egal`: Satzbau als Lesart.** „verläßlichen Familienangehörigen oder der Aufenthaltsgemeinde“: Dass „verläßlichen“ nur die Familienangehörigen betrifft, ist eine Lesart des Satzbaus (grammatisch naheliegend, aber nicht sicher). Der Docstring sagt „nennt der Text nicht“; das sollte als Lesart ausgewiesen werden (AGENTS: Bezug am Satzbau prüfen, offene Lesarten nicht im Code entscheiden). Der Satz ist `rfl` und nicht als Entfaltung gekennzeichnet.

## Klasse 3: fehlende Beispiele und Grenzfälle

1. Kein Mutationstest für die neue Datei dokumentiert (`tools/mutiere.py`). Mehrere Sätze folgen aus anderen oder entfalten Definitionen (siehe Klasse 4); ob jeder Satz an Mutanten der Basisdefinitionen bricht, ist ungeprüft.
2. Kein Beispiel und kein Satz für `g < v` (Ergebnis `none`) bei den Lesarten und bei `verlorenTage`; die Beispiele decken nur `v ≤ g` ab.
3. Kein Satz zu `vorschreibungZulaessig` (feststehend schlägt offen bei `oefter`: Arbeitsmarktlage `offen`, Verdacht `ja` ist `ja`; Nachsicht nie `ja` ohne Arbeitsmarktlage `ja`), zu `taetigkeitAngezeigt` (nicht angezeigt ist `nein`, auch bei offenem „unverzüglich“) und zu `pflichtige` (der Leistungsbezieher ist stets dabei). Der Kopf zu § 50 Abs 1 Satz 1 und § 49 Abs 1 Satz 2 und 3 bleibt damit ohne Allsatz, obwohl dort „feststehend schlägt offen“ greift.
4. Eine obere Schranke für `anzeigeFristEnde` fehlt (im Kopf unter „Nicht bewiesen“ ehrlich genannt; ein Beispiel mit Feiertagsserie, z. B. Weihnachten 2026 mit 24. 12., 25. 12., 26. 12. und Wochenende, würde die Verschiebung über mehrere Tage zeigen; das jetzige Beispiel verschiebt nur um einen Tag).
5. Für die Fragen: kein Beispiel für die Lesart mit beiden Randtagen und keine Frage zu § 51 (Auszahlungsmonat, Einbehalt) oder §§ 53, 55; die Datei trägt trotzdem „§§ 49, 50, 51“ im Titel, aber § 51 kommt in keiner Frage vor.

## Klasse 4: Kosmetik

1. Kopf: „Quellen und Wortlaut stehen im Kopf dieses Moduls“ meint den Kopf von `AlVG.KontrollmeldungAuszahlung`; missverständlich.
2. Entfaltungssätze ohne den Vermerk „Ausgewiesen“ (AGENTS: Sätze, die nur eine Definition entfalten, sind zu kennzeichnen): `kontrollmeldung_nachsicht_ja`, `anordnung_notstandshilfe_offen` (`rfl`), `dritte_sonstige_offen` (`rfl`), `dritte_gemeinde_verlaesslichkeit_egal` (`rfl`), `abzufuehren_le`, `datenRechtzeitig_gdw`, `hoechstbetrag_mono`, `verlorenTage_ohne_beschaeftigung`. `verlust_ja_gdw` steht in der Modultabelle als Beispielsatz, ist aber im Kern die ausgeschriebene Definition `Wertung.und`; besser `lesarten_ueber62_gdw` und `ueber62_null_gdw` allein, oder `vorzeitig_umgehung_nein`.
3. Die Datei hat keine eigenen Abschnitte `## Befunde` und `## Spannungen`; die Lesarten („zwischen“, Satz 1 gegen Satz 2) stehen im Absatz „Annahmen“. Ein Verweis auf die `## Spannungen` des Basismoduls wäre hilfreich.
4. Frage `frage_62_tage`: Die Frage sagt „melde mich … wieder“; das Gesetz meint die „Geltendmachung des Fortbezuges“. Die Gleichsetzung als Annahme nennen. Die Antwort ist sehr lang; die Hinweise auf `verlorenTage_eq` und `verlorenTage_null_gdw` (Entfaltung, Satz 3) gehören nicht zur gestellten Frage.

## Punkte ohne Befund

* 62 Tage: `ueber62_null_gdw` und das Beispiel (62 gleich null, 63 gleich ein Tag) stimmen mit der Modellrechnung und dem Docstring überein; die Randtage-Lesart ist als Gegenlesart ausgewiesen (außer den Ungenauigkeiten oben).
* `anzeigeFristEnde_ge`, `anzeigeFristEnde_werktag`, `aenderung_siebter_tag`, `aenderung_verspaetet_nein` sind richtig benannt und nicht stärker formuliert als bewiesen; die Postlaufregel ist die des Basismoduls (Annahme 3 dort). Die Beispiele (Dienstag 1. 12. 2026, 8. 12. Feiertag, Ende 9. 12.) sind richtig.
* `verlust_nein_*` und `vorzeitig_umgehung_nein` setzen „feststehend schlägt offen“ richtig um; die `gdw`-Namen (`verlust_ja_gdw`, `ueber62_null_gdw`, `verlorenTage_null_gdw`, `einbehalt_moeglich_gdw`, `datenRechtzeitig_gdw`, `empfaenger_none_gdw`, `lesarten_ueber62_gdw`) sind echte Äquivalenzen (mit der genannten Bedingung `v ≤ g`).
* 20. November: Der 20. 11. 2027 (Samstag) ist im Beispiel des Basismoduls; das neue Beispiel enthält die Tage 20. und 21. 11. 2026, aber keinen Wochenendfall (siehe Klasse 2 Nr. 7).

## Erledigung

| Fund | Erledigung |
|---|---|
| K2-1 Randtage | Kopf, Docstrings und Frage nennen jetzt: Tag der versäumten Meldung zählt, der der Geltendmachung nicht; die Gegenlesart lässt beide aus; eine Lesart mit beiden Tagen ist als nicht modelliert genannt; Frage mit Annahme zur „Geltendmachung“ |
| K2-2 `v ≤ g` | im Kopf genannt; neuer Satz `ueber62_vor_meldung_none` und Beispiel für `g < v` |
| K2-3 Drittstaat | als Lesart des Basismoduls gekennzeichnet (Kopf, Docstring) |
| K2-4 Absicht | „im Modell ohne Wirkung, der Text schweigt“ statt „unerheblich“ |
| K2-5 Familie | Docstring und Kopf: `nein` ist das des Basismoduls, uneinheitlich zu „sonstige Dritte“, kein Verbot ausgesagt; Beobachtung im PR-Text |
| K2-6, K2-7 | `hoechstbetrag_mono` und `datenRechtzeitig_*` als ausgewiesen und als Modellannahme (Annahme 5) gekennzeichnet |
| K2-8 | Umbenennung zu `einbehalt_ergibt_betrag_gdw`; Kopf und Docstring: der Text schweigt |
| K2-9 | `verlorenTage_ohne_beschaeftigung` und Frage: Verhältnis Satz 1 zu Satz 2 als offen benannt; Aussage zu 62 Tagen Verlust aus der Frage entfernt |
| K2-10 bis 12 | „nach § 55 Abs 1“, Lesart „auf Verlangen“, Bedingung „bei Verlangen“, Satzbau-Lesart ausgewiesen |
| K3-1 | Mutationstest (Basismodul gegen die Satzdatei): 131 Mutanten, 120 getötet, 3 überlebt, alle gleichwertig (vertauschte Argumente von Kleene-Verknüpfungen). Der Lauf geschah vor den neuen Sätzen; „Sätze ohne brechenden Mutanten“ nennt fast alle Sätze, weil die Beispiele des Basismoduls die Mutanten schon töten |
| K3-2 | erledigt (siehe K2-2) |
| K3-3 | Sätze `vorschreibung_oefter_ja_bei_verdacht`, `vorschreibung_nachsicht_nur_bei_lage`, `taetigkeit_nicht_angezeigt_nein`, `pflichtige_leistungsbezieher` |
| K3-4 | nicht erledigt (Beispiel mit mehrtägiger Verschiebung), im PR-Text offen |
| K3-5 | Frage `frage_auszahlung` zu § 51 ergänzt; §§ 53, 55 ohne Frage (offen) |
| K4-1 bis 4 | Kopfverweis präzisiert, Entfaltungssätze gekennzeichnet; eigene Abschnitte `## Befunde`/`## Spannungen` nicht angelegt (Verweis auf das Basismodul); Frage gekürzt |
