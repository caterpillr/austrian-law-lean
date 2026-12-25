# Review: Bienenzuchtgesetze Burgenland, Oberösterreich, Steiermark (Wanderung, Zucht, Strafen)

25. 12. 2026. Erst Gesetzestexte und Signaturen, dann Modell. Ausgaben unten mit Lean nachgerechnet. Keine Rechtsauskunft.

## Funde

**1. mittel: `StmkBZG/Zucht.lean`, `unterkulturZulaessig`.** `unterkulturZulaessig false true = false`: Ein nicht bienengefährliches Mittel gilt in der Hauptflugzeit als unzulässig (auch so im Satz `stmk_spritzverbot`).
§ 23 Abs 1 Z 2: „dürfen bienengefährliche Schädlingsbekämpfungsmittel überhaupt nicht, minder bienengefährliche Mittel nur außerhalb der Hauptflugzeit“. Es fehlt die Eingabe „minder bienengefährlich“ (dreistufig).

**2. mittel: `StmkBZG/Zucht.lean`, `anordnung`.** `anordnung true false false` (nach der Festlegung neu aufgestelltes Standvolk) gibt `.verbringenOderUmweiseln`, also ein Jahr Zeit bzw. Umweiseln genügt; `schonDa` wird bei Standvölkern ignoriert.
§ 21 Abs 4: „Jede Neuaufstellung von Standvölkern und jede Erweiterung bestehender Bestände im Schutzgebiete bedarf der Zustimmung des Belegstelleninhabers.“

**3. mittel: `StmkBZG/Strafen.lean` (Kopf, `## Rechtsprechung`) und `Fragen/BienenWanderung.lean`, `frage_stmk_andere_rasse`.** „Wer nicht reinrassige Völker hält, verwirklicht das Tatbild“ bzw. „schon die Imkerei … das Tatbild“ steht nicht im Rechtssatz (Abfrage wiederholt).
VwGH 2008/07/0130 (X01): »Das Zuwiderhandeln gegen diese Bestimmung besteht unter anderem in der Verbreitung anderer Bienenrassen.« Die Imkerei ist nur fallbezogenes Indiz: »(Hier: … weist darauf hin, dass er andere Bienenrassen als die Carnica in der Stmk verbreitet hat.)« § 22 nennt die „Verbreitung“, nicht das Halten. Die Antwort auf „Darf ich halten?“ entsprechend einschränken.

**4. mittel: undatierte Funktionen gegen die Zusage „Für frühere Tage ist das Ergebnis `none`“.** `OoeBZG/Zucht.lean` (`imSchutzgebiet`, `neuerWanderstandZulaessig`, `zulaessig`, `widerrufbar`), `StmkBZG/Zucht.lean` (`imSchutzgebiet`, `anordnung`, `zulassung`, `blueteVerboten`, `unterkulturZulaessig`, `nahStockZulaessig`), ebenso `trachtschutzZustimmungNoetig`, `verbreitungZulaessig`, `BgldBZG.Zucht.imSchutzgebiet`.
Beispiel: `OoeBZG.Zucht.neuerWanderstandZulaessig 4000 = false` ohne Tag, also auch für 1970; das Gesetz gilt seit 1. 9. 1983 (§ 20). Datum ergänzen oder die Kopfsätze auf die datierten Rechnungen einschränken.

**5. mittel/niedrig: `OoeBZG/Zucht.lean`, `neuerWanderstandZulaessig`.** `4001 = true` („zulässig“), obwohl nur das Schutzgebiet geprüft ist; § 8 Abstände, § 9, § 10 Anzeige und § 11 bleiben offen. § 13 Abs 2 lit. b sagt nur: „die Neuaufstellung von Wanderbienenständen im Schutzgebiet unzulässig ist“. Außerhalb also nicht „zulässig“, sondern umbenennen (z. B. `verbotImSchutzgebiet`) oder offen.

**6. niedrig: `StmkBZG/Zucht.lean`, `zulassung`.** `zulassung false .nein = .nein`. § 21 Abs 4 nennt nur eine hinreichende Bedingung: „Die Zulassung ist auszusprechen, wenn verbürgt ist, daß …“; die Behörde „entscheidet“ sonst. Schweigen ist nicht „nein“: `.offen`.

**7. niedrig: `OoeBZG/Wanderung.lean`, `gutachtenTaugt`.** `gutachtenTaugt ⟨2027,5,2⟩ ⟨2027,5,1⟩ = false`, damit `bescheinigungAuszustellen = some false` (Gutachten einen Tag nach dem voraussichtlichen Beginn). § 10 Abs 3 lit. a setzt nur eine Untergrenze: „darf frühestens 40 Tage vor dem voraussichtlichen Beginn … ausgestellt worden sein“.

**8. niedrig: `OoeBZG/Wanderung.lean`, `aufstellungZulaessig`.** `⟨2027,5,3⟩ ⟨2027,5,12⟩ none = some .ja` ohne Eingabe, ob die Anzeige vollständig war oder der Platz im Schutzgebiet liegt. § 11 Abs 1: „einer dem § 10 Abs. 1 und 2 entsprechenden Anzeige“. Der Kopf nennt die Vollständigkeit als Annahme, der Docstring der Funktion und der Name „zulässig“ sollten es auch.

**9. niedrig: `BgldBZG/Wanderung.lean`.** (a) `rechtAusFristablauf` unterstellt eine ordnungsgemäße Anmeldung (§ 11 Abs 1: „unter Nachweis der Seuchenfreiheit … und der Zustimmung“); weder Eingabe noch Annahme. (b) `bescheinigungTaugt` legt das Alter auf den Anmeldetag fest (Bescheinigung 10. 2., Anmeldung 3. 11., Aufstellung 20. 12.: `untersagbar = some false`, bei Aufstellung schon über 9 Monate). Die Lesart ist genannt, der nach AGENTS 3.2 verlangte Unterschiedssatz fehlt.

**10. niedrig: `Fragen/BienenWanderung.lean`.** `frage_bgld_strafe`: „Ob ein Verstoß vorliegt, entscheidet der Abstand; eine Vereinbarung … schließt ihn aus“ lässt § 9 Abs 4 (Bürgermeister) und Abs 2 Satz 2 aus: Wer den Platz seit 5 Jahren bezieht, „kann diesen weiterhin 5 Jahre behalten“, auch wenn ein Hausbienenstand in 300 m neu entsteht. `frage_bgld_radius`: „Die Verordnung“; §§ 16, 17 nennen keine Verordnung.

**11. niedrig: `OoeBZG/Strafen.lean`, `.auflagenAnerkennung`.** Ob „wiederholt“ in § 17 Abs 1 lit. e auch die Auflagen erfasst, ist offen (§ 14 sagt „wiederholt“ für Bedingungen und Auflagen). Das Modell legt es fest (`some 720`), ohne Unterschiedssatz oder Eingabe.

**12. niedrig: Sonstiges.** `StmkBZG.Zucht.blueteVerboten`: Parameter `versuchsanstalt` verliert „wissenschaftlichen Versuche“ (§ 23 Abs 2; eine Routinespritzung der Anstalt ist nicht ausgenommen). Ungelesene Parameter `_h` (`OoeBZG.Zucht.zulaessig`), `_t` (`StmkBZG.Strafen.strafrahmen`, ohne Satz zur Unerheblichkeit). Docstring `Bienenfrist.vorlauf_grenzen`: „am Samstag davor `ja` nur bis Freitag“ ist unverständlich.

## Geprüft und in Ordnung

* Bgld § 11: drei Gründe abschließend, 9 Monate und Ausstellungsjahr beidseitig, 8 Tage (11. 5. ja, 12. 5. nein; Sonntag offen); § 15 eine Woche; § 17 Radius 4 bis 5 km; § 19 Katalog vollständig, 220 Euro, Fassung 2002 im RIS gleich.
* OÖ § 10 Vorlauf 8 Tage (Fassung 1990 gleich), § 11 Abs 2 Gründe und 3 km, § 13 4 km, Ein- und Zweijahresfrist (Fassung 1990 gleich), § 17 Tatbestände, 720 Euro.
* Stmk § 14 Abs 3 vier Gründe und Tag 30. 1. 2010; § 16 Abs 3 (1 ha, 3 km); § 23 Z 3 30 m, Z 4 vier Tage; § 24 750 Euro, 2 Monate, Versuch, gerichtliche Subsidiarität.
* Prüfblatt „no effect“ nachgelesen: Stmk § 17 (im RIS; nur Pflicht, über § 24 allgemein erfasst), OÖ § 18 (nur über § 17 lit. h), Bgld §§ 18, 20: zutreffend.

## Erledigung (Teil 1)

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `StmkBZG.Zucht.Mittel` mit drei Stufen. |
| 2 | Behoben: neuer Ausgang `zustimmungNoetig` in `anordnung`. |
| 3 | Behoben: Modulkopf und Frage geben den Rechtssatz enger wieder. |
| 4 | Die Köpfe schränken die Zusage `none` auf die datierten Rechnungen ein; die übrigen beschreiben die Fassung vom 25. Dezember 2026. |
| 5 | Behoben: umbenannt in `neuerWanderstandVerboten`. |
| 6 | Behoben: ohne Zustimmung und Verbürgung `offen`. |
| 7 | Behoben: nur die Untergrenze von 40 Tagen. |
| 8 | Behoben: neue Eingabe `anzeigeEntspricht`. |
| 9 | Annahme (5) im Kopf; Unterschied der Lesarten in `bgld_bescheinigung_alter`. |
| 10 | Behoben: Fragen nennen die Annahmen; ‚Verordnung‘ ersetzt. |
| 11 | Als Lesart mit Gegenlesart im Kopf benannt, das Ergebnis bleibt. |
| 12 | Parameter umbenannt, Satz `stmk_tat_gleich`, Docstring neu gefasst. `zulaessig` behält die Handlung, der Satz zeigt, dass sie gleich behandelt wird. |

# Semantisches Review Teil 2: Tirol, Vorarlberg, Kärnten (25. 12. 2026)

Methode: erst Gesetzestexte, Fragen und Signaturen, dann Modell. Ausgaben zu 1–5 und 7 mit `#eval` bestätigt. Inoffiziell, keine Rechtsauskunft.

## Befunde

**1. HOCH – `TirBWG.Zucht.verboten` (und Kopf, Annahme 4).** `verboten ⟨2027,1,1⟩ ⟨1000,false,false,false,true⟩ .aufstellen = some true` (verboten trotz Ausnahmebewilligung).
§ 8 Abs 4: „vom Verbot nach Abs. 3 zweiter Satz eine Ausnahmebewilligung“; Abs 3 zweiter Satz: „Im Schutzgebiet sind das Aufstellen und das Halten von Bienenständen … verboten.“ Die Annahme „das Aufstellen nennt sie nicht“ ist falsch. Die Ausnahme gilt für beides (nur die Bestandsausnahme ist auf das Halten beschränkt).

**2. HOCH – `KtnBiWG.Zucht.haltenZulaessig`, Satz `ktn_halten_im_schutzgebiet`.** `haltenZulaessig ⟨2027,1,1⟩ true ⟨true,false,false⟩ = some true` (Nicht-Carnica des Betreibers im bienenfreien Schutzgebiet „zulässig“).
§ 2 lit i: Schutzgebiet, „in dem ausschließlich Bienen einer einzigen Rasse gehalten und vermehrt werden dürfen“; § 12 Abs 1: Belegstellen „für die Rasse ‚Carnica‘“. § 12 Abs 7 „nur die dem Betreiber … gehörigen“ ist eine notwendige, keine hinreichende Bedingung (AGENTS 3.2).

**3. HOCH – `VbgBZG.Zucht.maengel`, Satz `vbg_raeuberei`.** Der beraubte Imker, Ursache nicht bei ihm: `maengel ⟨2027,1,1⟩ false false false false false = some [raeubereiFortgesetzt]`.
§ 5 Abs 4: „Der Eigentümer eines Bienenstandes, **von dem Raubbienen ausfliegen**, hat die Fortsetzung der Räuberei zu verhindern.“ Die Eingabe dafür fehlt. Ebenso fehlt Abs 1 „hat der Eigentümer des befallenen Bienenstandes die Ursache des Befalls festzustellen“: Wer nie nachforscht, bekommt `some []`.

**4. MITTEL – `TirBWG.Wanderung.wanderungGestattet`.** `wanderungGestattet ⟨2027,1,1⟩ false = some true`, auch für die Wanderung mit anderer Rasse in ein Erhaltungszuchtgebiet.
§ 9a Abs 2 lit b verbietet „die Bienenwanderung im Sinn des § 5 mit Bienenstöcken anderer Bienenrassen“; § 8 Abs 3 verbietet das Aufstellen im Schutzgebiet. Weder Eingabe noch Annahme noch „Nicht modelliert“ nennt das (`erhaltungVerboten` ist nicht verknüpft).

**5. MITTEL – `KtnBiWG.Wanderung.bescheinigungAuszustellen`, Satz `ktn_wanderbescheinigung`.** `bescheinigungAuszustellen 2027 ⟨none,false,true,false,true⟩ = true`: andere Rasse ohne Entscheidung nach § 11, nur fremde Bescheinigung.
§ 9 Abs 3 lässt nur die „Vorlage der Unterlagen gemäß Abs. 2 lit. a bis c“ entfallen. Die Bescheinigung muss weiter „die Angabe der Bienenrasse unter Angabe der Entscheidung gemäß § 11“ enthalten (Abs 1 lit e), und § 11 Abs 1 verlangt für die Wanderung eine Bewilligung. Mindestens `offen`.

**6. NIEDRIG – Köpfe `KtnBiWG.Zucht`, `KtnBiWG.Wanderung`, `VbgBZG.Strafen`: behauptete Datumsschranken fehlen.** `reinzuchtradiusZulaessig`, `wanderstandEinbringen`, `bescheinigungAuszustellen`, `bescheinigungGilt`, `untersagen`, `herstellungsauftrag` haben kein Tatdatum; die Köpfe sagen „für frühere Tage `none`“. Z. B. `bescheinigungGilt ⟨1990,3,1⟩ ⟨1990,4,1⟩ = true`.

**7. NIEDRIG – `KtnBiWG.Strafen.straffreiBastardisierung`.** Prüft den Tattag < 1. 1. 2013. § 19 Abs 6: „ist innerhalb von fünf Jahren nach dem In-Kraft-Treten … von einer Bestrafung abzusehen“, das kann auch den Zeitpunkt der Bestrafung meinen (Tat 1. 12. 2012, Straferkenntnis 2013: Modell `true`). Offene Lesart still entschieden. Satz 1 des Abs 6 (Straffreiheit bis zur Bewilligung) fehlt auch unter „Nicht modelliert“.

**8. NIEDRIG – `KtnBiWG.Strafen.strafrahmen`.** Keine Eingabe für eine gerichtlich strafbare Tat; der Kopf legt nahe, seit 2014 schließe sie nichts mehr aus. VStG § 22 Abs 1 (NOR40147707): Verwaltungsübertretung nur, wenn die Tat „nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet“. Zudem steht `none` zugleich für „kein Tatbestand“, „verdrängt“ und „vor 2014“.

**9. NIEDRIG – `KtnBiWG.Zucht.entfernungRechtzeitig`.** Die Aufforderung fehlt: `entfernungRechtzeitig 2028 ⟨2028,5,3⟩ = some .nein` auch ohne sie. § 12 Abs 10: „über Aufforderung der Bezirksverwaltungsbehörde bis spätestens 1. Mai“.

**10. NIEDRIG – `TirBWG.Wanderung.Stand`/`maengel`.** § 6 Abs 1 verlangt „an gut sichtbarer Stelle in deutlich lesbarer Form dauerhaft“; die drei `…Vermerkt`-Felder erfassen das nicht (verdeckter Kreidevermerk: `some []`).

**11. NIEDRIG – Ktn § 5 Abs 3–5** (Kennzeichnung, Aufsicht, Beförderung) sind weder modelliert noch unter „Nicht modelliert“ genannt (PRUEFBLATT: nur Abs 2).

**12. NIEDRIG – PRUEFBLATT.** „no effect“ stimmt nicht für Tirol § 9 (Pflichten Abs 1, Zugang Abs 2), § 11 (Adressatenfolge, Entfernung) und Ktn § 18 (Auftrag bei öffentlichem Interesse, Sofortmaßnahme): richtig wäre „nicht modelliert“. § 3 ist unvollständig: VwGH/Suchwort „Bienenzucht“ liefert 46 Treffer, darunter Ra 2015/07/0141 (Ktn § 18), Ra 2017/07/0127 (§ 11 Abs 2 lit d), 92/07/0132 und 92/06/0062 (Vbg § 2).

## Geprüft und in Ordnung
- Tirol: 9 km inklusive; Bestandsausnahme nur fürs Halten und nur mit lit b; § 9a ab 22. 11. 2025; § 12 Beträge 2000/500 samt alter Fassung; § 14 Abs 5 (1. 2. 2022).
- Vorarlberg: 4 km inklusive; Bewilligung nur für Heimstände; § 6 Abs 6 neue Fassung; § 8 2000 Euro und Versuch; G205/91 zutreffend beschrieben.
- Kärnten: 14 Tage Vorlauf und Wochenfrist (Randtage), 15. April, Kalenderjahr, 5 km / 10 km / 6 km, 5 Jahre, 1. Mai als Feiertag offen, Untersagungslogik des § 8 Abs 2, § 17 (5000 Euro, keine Ersatzfreiheitsstrafe).
- Rechtsprechung: Zitat Ra 2024/07/0145 wörtlich richtig; Ra 2020/07/0002 richtig wiedergegeben.
- Fragen Tirol/Vbg/Ktn: Ergebnisse stimmen; `frage_tirol_alter_stand` sollte bei „sonst verboten“ die Ausnahmebewilligung (§ 8 Abs 4) nennen.

## Erledigung (Teil 2)

| Fund | Erledigung |
|---|---|
| 1 | Behoben: Die Ausnahmebewilligung befreit vom Aufstellen und vom Halten. |
| 2 | Behoben: Im bienenfreien Gebiet nur Carnica des Betreibers. |
| 3 | Behoben: `VbgBZG.Zucht.Raeuberei` trennt befallenen und ausfliegenden Stand; Feststellung der Ursache ergänzt. |
| 4 | Behoben: neue Eingabe `gebietsverbot`. |
| 5 | Behoben: Die fremde Bescheinigung ersetzt nicht die Entscheidung nach § 11 (als Lesart genannt). |
| 6 | Die Köpfe schränken die Zusage `none` auf die datierten Rechnungen ein. |
| 7 | Als Lesart mit Gegenlesart im Kopf; § 19 Abs 6 Satz 1 unter ‚Nicht modelliert‘. |
| 8 | Die Subsidiarität nach dem VStG steht unter ‚Nicht modelliert‘; `none` bleibt für die drei Fälle. |
| 9 | Die Aufforderung steht als Voraussetzung im Docstring. |
| 10 | Behoben: neue Eingabe `angabenDauerhaftLesbar`. |
| 11 | Unter ‚Nicht modelliert‘ genannt. |
| 12 | Tirol §§ 9 und 11 und Kärnten § 18 sind nicht modelliert (nicht ‚ohne Wirkung‘). Die Rechtsprechungsabfrage mit ‚Bienenzucht‘ liefert weitere VwGH-Treffer, deren Rechtssätze hier nicht ausgewertet sind. |
