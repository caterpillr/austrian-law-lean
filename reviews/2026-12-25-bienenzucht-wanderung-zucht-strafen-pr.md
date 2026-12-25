# Review vor dem PR: Bienenzuchtgesetze der Länder (Wanderung, Belegstellen, Strafen)

25. 12. 2026. Unabhängige Gegenprüfung: erst Gesetzestexte (RIS-Zwischenspeicher), Fragen und Signaturen, dann das Modell. Ohne
Lean-Lauf; Ergebnisse aus den Definitionen und den bewiesenen Sätzen abgelesen. Der Rechtssatz zu VwGH 2008/07/0130 liegt nicht
im Zwischenspeicher und wurde nicht nachgeprüft. Keine Rechtsauskunft.

Klassen: 1 falsches Ergebnis, 2 Widerspruch oder unehrlicher Typ, 3 fehlende Prüfung, 4 Text.

## Klasse 1

**1. `Fragen/BienenWanderung.lean`, `frage_stmk_andere_rasse`; `StmkBZG/Strafen.lean`, `stmk_strafe_fremde_rasse`.** Gefragt ist,
ob man andere Bienen als Carnica **halten** darf; die Antwort ist ein festes „Nein“. § 22 Stmk (`LST40012029`) lässt nur die
**Verbreitung** der Carnica-Rasse zu und sagt über das Halten nichts. Der Modulkopf gibt den Rechtssatz selbst so wieder, dass
mehrere Völker im entschiedenen Fall auf eine Verbreitung **hinwiesen**. Bewiesen ist nur `verbreitungZulaessig false = false`
und ein Strafrahmen, der von der Rasse nicht abhängt (`false` ist dort `gerichtlichStrafbar`). Der Docstring des Satzes sagt
„nicht-Carnica ist unzulässig“.
**Behebung:** Antwort: „Offen. In der Steiermark ist nur die Verbreitung der Carnica-Rasse zulässig (§ 22); ob das Halten schon
Verbreitung ist, sagt der Wortlaut nicht. Im Fall VwGH 2008/07/0130 wies die Imkerei mit mehreren nicht reinrassigen Völkern
darauf hin. Wer § 22 übertritt: bis 750 Euro oder zwei Monate Arrest.“ Docstring: „die Verbreitung anderer Rassen ist unzulässig;
der Rahmen gilt für jede Übertretung“.

## Klasse 2

**2. `KtnBiWG/Wanderung.lean`, `bescheinigungAuszustellen`, `ktn_wanderbescheinigung`.**
`bescheinigungAuszustellen 2027 ⟨none, false, true, false, true⟩ = false` (andere Rasse, fremde Bescheinigung, keine
Entscheidung nach § 11). § 9 Abs 3 Satz 2 (`LKT40009219`): „Die Vorlage der Unterlagen gemäß Abs. 2 lit. a bis c entfällt“, und
lit c **ist** die Entscheidung nach § 11. Dagegen steht nur der Inhalt der Bescheinigung nach Abs 1 lit e. Das Modell entscheidet
diese Spannung fest, gegen den Wortlaut des Abs 3.
**Behebung:** Ergebnis `Wertung`; in diesem Fall `.offen`, sonst `ja`/`nein` wie bisher. Kopf (Spannungen, Wortlautfragen) und
Satz anpassen. Dass die Wanderung selbst die Bewilligung nach § 11 Abs 1 braucht, bleibt davon unberührt.

## Klasse 3

**3. `OoeBZG/Zucht.lean`: § 13 Abs 2 lit. a fehlt.** „die im Schutzgebiet aufgestellten Wanderbienenstände nach Beendigung der
Tracht unverzüglich zu entfernen sind“ ist weder modelliert noch unter „Nicht modelliert“ genannt, obwohl
`Strafen.Tat.schutzgebietRaeumung` den Verstoß bestraft. `neuerWanderstandVerboten` deckt nur lit b.
**Behebung:** `wanderstandEntfernenNachTracht (meter : Nat) (schonDa : Bool) := imSchutzgebiet meter && schonDa` mit Zitat und
Grenzfällen (4000/4001 m).

**4. `BgldBZG/Zucht.lean`, `anordnung`.** Bei Standvölkern wird `schonDaBeiErklaerung` nicht gelesen: Ein Jahre nach der
Festlegung neu aufgestelltes Standvolk erhält `.verbringen` (mit der Frist „binnen eines Jahres nach der Festlegung“, die dann
abgelaufen ist). § 17 Abs 3 sagt zu neu aufgestellten Standvölkern nichts; Abs 2 verbietet ausdrücklich nur neue Wanderungen.
Die Annahmen im Kopf nennen das nicht (in der Steiermark ist der Fall getrennt).
**Behebung:** eigener Ausgang `nichtGeregelt` für `!wandervolk && !schonDaBeiErklaerung`, oder die Lesart im Kopf nennen und mit
einem Satz zeigen.

**5. `OoeBZG/Wanderung.lean`, `aufstellungZulaessig`, `ooe_aufstellung_frist`.** Nach acht Tagen ohne Untersagung `some .ja`,
auch für einen Platz im Schutzgebiet, wo die Neuaufstellung nach § 13 Abs 2 lit. b unzulässig bleibt (und ohne die Abstände der
§§ 8, 9). Der Fristablauf ersetzt nur die Untersagung. Der Docstring der Funktion schränkt ein, der des Satzes nicht.
**Behebung:** Eingabe `imSchutzgebiet` (dann `.nein`), oder mindestens den Satzdocstring auf „was Anzeige und Frist angeht“
einschränken und § 13 Abs 2 lit. b nennen.

## Klasse 4

**6. `BgldBZG/Wanderung.lean`, `bgld_untersagung_sonntag`.** Docstring: „eine Zustellung am Montag offen“. Montag ist der 17. 5.
2027 (Pfingstmontag), der Satz prüft den 18. 5. **Behebung:** „am Dienstag, 18. Mai (nach dem Pfingstmontag)“.

**7. `frage_ooe_anzeige`.** „am 11. Mai wäre es genug“: rechtzeitig angezeigt ja, aber die Untersagungsfrist läuft am 11. 5.
noch (`aufstellungZulaessig … ⟨2027,5,11⟩ none = .offen`). **Behebung:** ergänzen: „Untersagen darf die Gemeinde noch bis
einschließlich 11. Mai (§ 11 Abs 1).“

**8. `Fragen/BienenWanderung.lean`, Antworten allgemein.** Keine Antwort nennt das Land (nur Fragen oder Zwischenüberschriften);
`frage_tirol_kennzeichnung` („Bis 500 Euro … Ja“) und `frage_ktn_jahresmeldung` („Bis 15. April“) beginnen nicht mit Ja, Nein
oder Offen. **Behebung:** jede Antwort als „Ja/Nein/Offen. In <Land> …“; die zwei als Ja/Nein-Frage stellen oder umstellen.

**9. `stmk_tat_gleich`, `stmk_versuch_gleich`, `vbg_versuch_gleich`, `ooe_neuaufstellung_braucht_zustimmung`.** Reine
Entfaltungen (`rfl`) ohne den Hinweis „ausgewiesen“. **Behebung:** Hinweis in den Docstring.

**10. Köpfe der Module mit Fristen.** `Bienenfrist` rechnet erst ab 2000; die Köpfe nennen nur den Geltungsbeginn (1965, 1970,
1983, 1998). `BgldBZG.Zucht.verbringungRechtzeitig ⟨1975,4,1⟩ …` ist `none`. **Behebung:** unter „Geltungsbeginn“ ergänzen:
„Fristrechnungen erst ab 2000“.

**11. `OoeBZG/Zucht.lean`, `verbringungRechtzeitig`.** Der Docstring sagt, die Völker „sind … zu verbringen“; § 13 Abs 2 lit. c
lässt stattdessen das Umweiseln alle zwei Jahre. **Behebung:** „Wer den Weg des Verbringens wählt …“.

**12. `VbgBZG/Zucht.lean`, `entfernenNachTracht`.** `some false` auch für einen nach Wirksamkeit rechtswidrig aufgestellten
Stand, der erst recht weg muss (§ 6 Abs 4, 7). **Behebung:** Docstring: „`false` heißt nur, dass § 6 Abs 6 nicht greift“.

## Geprüft ohne Fund

Acht-Tage-Fristen (Bgld, OÖ), zwei Wochen und eine Woche (Ktn), vier Tage (Stmk), Jahres- und Zweijahresfristen mit Samstag und
Feiertag; Radien 4/5/9/10/6 km an der Grenze; Strafrahmen und Fassungstage (220, 720, 750, 500/2000, 2000, 5000 Euro); Tiroler
Bestandsausnahme und Ausnahmebewilligung; Vorarlberg § 6 neue Fassung; Kärnten § 2 lit i zur Carnica im Schutzgebiet (aus der
Gesamtfassung). Verjährung (§ 31 VStG) ist durchgehend als nicht modelliert ausgewiesen.

## Erledigung

Fund 1 und die Rechtssätze zu VwGH 2008/07/0130 wurden gegen die am 25. 12. 2026 im RIS gelesenen Rechtssätze geprüft; die Wiedergabe
im Modul stimmt.

| Fund | Erledigung |
|---|---|
| 1 | Behoben: Die Antwort ist ‚Offen‘ (nur die Verbreitung ist geregelt), der Satzdocstring auf die Verbreitung eingeschränkt. |
| 2 | Behoben: `bescheinigungAuszustellen` liefert eine `Wertung`; fremde Bescheinigung, andere Rasse, keine Entscheidung nach § 11 ist `offen`. Wortlautfrage im Kopf. |
| 3 | Behoben: `wanderstandEntfernenNachTracht` mit Zitat und Grenzsatz; ohne `schonDa`, weil lit. a alle im Schutzgebiet aufgestellten Stände nennt. |
| 4 | Behoben: eigener Ausgang `nichtGeregelt` für erst später aufgestellte Standvölker, mit Beispiel im Satz. |
| 5 | Behoben: Eingabe `imSchutzgebiet`, dann `nein` (§ 13 Abs 2 lit. b). |
| 6 | Behoben (Text). |
| 7 | Behoben: Die Antwort nennt das Ende der Untersagungsfrist. |
| 8 | Behoben: Jede Antwort beginnt mit Ja, Nein oder Offen und nennt das Land; zwei Fragen umformuliert. |
| 9 | Behoben: als ausgewiesen gekennzeichnet. |
| 10 | Behoben: ‚Geltungsbeginn‘ nennt die Rechnung ab 2000. |
| 11 | Behoben (Docstring). |
| 12 | Behoben (Docstring). |
