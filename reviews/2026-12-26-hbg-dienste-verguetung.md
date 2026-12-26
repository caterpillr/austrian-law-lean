# Review: HbG, Dienste und Vergütung (§§ 3 bis 5, 7, 8, 10 bis 13, 29, 31), 26. 12. 2026

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Geprüft: `AustrianLawLean/HbG/Dienste.lean`, `AustrianLawLean/HbG/Verguetung.lean`, die Änderungen in `HbG/Pflichten.lean`,
`HbG/Entgelt.lean` und die neuen Fragen in `Fragen/Hausbesorger.lean`. Zuerst wurden die Fragen und Grenztage allein aus dem
Gesetzestext beantwortet, dann verglichen. Nichts gebaut, keine Mutation, kein Gate; die Gegenbeispiele sind von Hand ausgewertet.

Befunde: **K1: 3, K2: 6, K3: 5, K4: 3.**

## K1 (falsches Rechtsergebnis)

**K1-1. `Verguetung.massstab`: Eine Vereinbarung verdrängt die geltende Verordnung.**
`massstab ⟨2026,12,26⟩ .entgelt7 true false true = some .vereinbarung`, ebenso für `.materialkostenersatz8` und `.sperrgeld10`.
Die Verordnung gilt nach § 31 Abs 8 weiter; die Rechte aus §§ 7, 8 und 10 können nach § 28 „durch Vereinbarung weder aufgehoben
noch beschränkt werden“. Wer weniger vereinbart, hat trotzdem Anspruch auf den Verordnungsbetrag. § 12 Abs 2 regelt nur den Fall,
dass Vereinbarung und Tarif fehlen, und gibt der Vereinbarung keinen Vorrang. Vorschlag: bei `verordnungGilt` und `g != .zusatzdienst`
ein eigener Ausgang (Verordnung als Untergrenze, höhere Vereinbarung bleibt), mit Beispiel. Dasselbe beim Tarif prüfen
(`vereinbarungUndTarif` ist für §§ 7, 8, 10 wegen § 28 nicht ganz offen: weniger als der Tarif geht nicht).

**K1-2. `Dienste.leistungspflicht .dachlawineEinfach true = .offen`.**
Offen ist in `einordnung` nur, ob die Arbeit unter § 4 Abs 1 oder Abs 3 fällt. Unter Abs 1 ist sie immer geschuldet, unter Abs 3
mit Vereinbarung. Mit Vereinbarung ist das Ergebnis also `.ja`. `leistungspflicht_beispiele` prüft nur `false`.

**K1-3. `Dienste.einordnung .dachlawineFachkraefte` und `leistungspflicht … true = .nein`: Rechtssatz zu weit, Zitat abgeschnitten.**
RS0111510 sagt: „handelt es sich nicht um eine Hausbesorgertätigkeit**, deren Entlohnung eine Betriebskostenpost iSd § 21 Abs 1
Z 8 MRG iVm § 23 Abs 1 MRG darstellt**“. Der Dateikopf endet das »…«-Zitat vor dem Komma. Der Rechtssatz betrifft die
Überwälzung auf Mieter. Dass der Hausbesorger trotz Vereinbarung nicht leisten müsse, steht dort nicht. Vorschlag: Zitat
vollständig, mit Vereinbarung `.offen`, Doc-Text auf die Betriebskostenfrage beschränken („gar keine Hausbesorgerarbeit“ in
`zusatzdienst_grenzen` ebenso).

## K2 (fehlende Bedingung, unbelegte Annahme, Widerspruch)

**K2-1. `Dienste.reinigungsmangel .nein = .ja` ohne Rücksicht auf die Herkunft der Verschmutzung.**
§ 4 Abs 1 Z 1: „soweit sich deren Verschmutzung aus der regelmäßigen und üblichen Benützung ergibt“. Liegt der Schutt eines
Umbaus im Stiegenhaus, ist das kein Mangel des Hausbesorgers (RS0062947, so auch `Pflichten.reinigungstakt … .nein`).
Vorschlag: zweite Wertung wie in `reinigungstakt`.

**K2-2. `Dienste.gehsteigpflicht .innereVerkehrsflaeche _ false = .keine`: „weder Gesetz noch Vereinbarung“.**
Höfe sind nach lit a wöchentlich zu kehren, Gänge (auch Laubengänge samt Schnee, RS0062904, RS0115558) zu reinigen. Beide sind
Flächen innerhalb der Liegenschaft. RS0062910 ergeht zu lit e (Reinigen und Streuen über § 93 Abs 1 StVO hinaus). Vorschlag: den
Konstruktor, `gehsteig_grenzen` und den ersten Befund auf den Winterdienst bzw. „über lit a bis d hinaus“ beschränken.

**K2-3. `Verguetung.abrechnungAushaendigen false = .offen`.**
§ 7 Abs 3: „Dem Hausbesorger ist eine Abrechnung … **insbesondere** dann auszuhändigen, wenn …“. „insbesondere“ nennt ein
Beispiel neben der Grundregel; die Pflicht besteht auch ohne Änderung. Der angeführte RS0105947 gibt ebenfalls allgemein einen
Anspruch auf Abrechnung. `false` müsste `.ja` geben (Häufigkeit offen lassen).

**K2-4. `Verguetung.verzicht`: Die Grenze 1. 1. 1972 und die Änderung des § 13 im Jahr 1971 sind nicht belegt.**
Das RIS führt § 13 (`NOR12096149`) mit nur einer Fassung ab 1. 7. 1970. Der Vermerk „zuletzt geändert durch BGBl. Nr. 314/1971“
steht im Zwischenspeicher gleichlautend bei § 7 (`NOR12096143`) und § 29 (`NOR12096167`), ist also kein Beleg für eine Änderung
des § 13. Auch ein Inkrafttreten am 1. 1. 1972 nennt keine Quelle. Der Satz in `HbG/Pflichten.lean` (Geltungsbeginn) behauptet
dasselbe. Vorschlag: BGBl. 314/1971 lesen; ohne Beleg entfällt der Stichtag oder steht als unbelegte Vorsichtsannahme da, ohne
„§ 13 wurde 1971 geändert“.

**K2-5. `Dienste.wartungspflicht .dienstgang = .ja` ohne Verlangen.**
§ 4 Abs 1 Z 2: „sowie **auf Verlangen** das Öffnen des Haustores während dieser Zeit und die Verrichtung der für das Haus
notwendigen Dienstgänge“. „Auf Verlangen“ lässt sich auf beides beziehen. Die Funktion entscheidet das ohne Eingabe und ohne
Hinweis auf die Lesart.

**K2-6. `Dienste.schluesselanspruch … .hausteil` ohne die Verwahrung.**
§ 5 Abs 1 und 2 setzen voraus, dass dem Hausbesorger die Verwahrung der Schlüssel obliegt („soweit ihm …“). Ohne diese Pflicht
gibt Abs 2 nichts; die Funktion liefert trotzdem `gegenSicherstellung`. `vorsorgepflicht` kennt die Bedingung. Vorschlag:
Parameter ergänzen.

## K3 (Prosa sagt mehr als bewiesen, Lesart nicht gekennzeichnet)

* **K3-1.** `wartung_schranke_nur_licht`: Der Doc-Text nennt „Wasserleitung, Sperrzeit und Dienstgang“, der Satz beweist nur
  Wasserleitung und Dienstgang.
* **K3-2.** Befund „Keine Schlüssel auf Vorrat“ (`Dienste.lean`): „nur auf Verlangen … in der erforderlichen Zahl, gegen
  Sicherstellung“; `haustorschluessel_nur_berechtigte` beweist nur „nicht berechtigt, dann keiner“.
* **K3-3.** Befund „Ohne schriftlichen Verzicht bleibt die Dienstwohnung“ (`Verguetung.lean`) nennt die Annahme „ab 1. 1. 1972
  begründet“ nicht, die `kein_verzicht_ohne_schrift` braucht.
* **K3-4.** `festsetzung`/`massstab`: § 31 Abs 8 lässt die Verordnungen mit den Änderungen außer Kraft treten, die Entgelt,
  Materialkostenersatz „sowie“ Sperrgeld regeln. Das Modell löst je Gegenstand ab. Das ist eine vertretbare Lesart, steht aber
  nicht als Lesart da.
* **K3-5.** `leistungspflicht t vereinbart`: § 4 Abs 3 verlangt „ausdrücklich“ vereinbart; Parameter und Doc-Text sagen nur
  „vereinbart“. Wegen RS0062970 (schlüssig genügt für das Entgelt) sollte klar sein, was `true` meint.

## K4 (klein)

* `massstab` nimmt `tarif = true` vor dem 1. 1. 2012 an (`⟨2011,7,1⟩` ergibt `mindestlohntarif`), obwohl `festsetzung` das
  ausschließt. Vor dem 1. 7. 2011 gibt es für `.entgelt7` `none`, auch mit `verordnungGilt = true`, obwohl damals die Verordnung
  galt (§ 7 Abs 4 alte Fassung).
* Prüfblatt: siehe unten (§ 14a, § 2 Z 2).
* Noch nicht integriert: `AustrianLawLean.lean` und `site/module.md` führen `HbG.Dienste` und `HbG.Verguetung` nicht, `stand/`
  nennt die Dateien nicht. So scheitert `module_erzeugen.py --pruefen`.

## Fragen und Grenztage

Die Antworten der neuen Fragen stimmen mit der eigenen Vorab-Antwort überein (Hofwege, Heizung, Haustorschlüssel,
Materialkosten, Dienstwohnung, Sperrgeld). Die älteren Fragen wurden nur gegen den Gesetzestext gelesen; keine Abweichung.
30. 6./1. 7. 1970, 30. 6./1. 7. 2011 und 31. 12. 2011/1. 1. 2012 passen, bis auf K4 (erster Punkt). 31. 12. 1971/1. 1. 1972:
siehe K2-4.

## Zitate und Rechtssätze

Die Gesetzeszitate stimmen mit dem RIS-Text überein. Die »…«-Zitate der Rechtssätze stimmen, mit Ausnahme der Kürzung bei
RS0111510 (K1-3). Die vier VwGH-Fundstellen wurden neu abgefragt („HbG §8“ 2 Treffer, „HbG §13“ 6, „HbG §7“ 2, wie im
Prüfblatt); Wortlaut und Daten stimmen.

## Prüfblatt (drei Abschnitte nachgelesen)

* **§ 14a „no effect: Verweis“: trifft nicht zu.** Der Verweis hat eigene Rechtsfolgen, etwa EFZG § 4 Abs 4 (`NOR12097392`):
  Verlust des Entgelts für die Dauer der Säumnis bei unterlassener Mitteilung oder fehlendem Nachweis. In den Modulen steht § 14a
  richtig unter „Nicht modelliert“; das Prüfblatt sollte das als offene Lücke führen.
* **§ 2 „schon modelliert (Geltung)“: nur Z 1.** Den Begriff der Hausbewohner (Z 2) führt `HbG/Geltung.lean` nicht; er trägt
  §§ 5, 6 und 20.
* **§ 14b „Dienstverhinderung.entfaellt14b“: stimmt.** Entgelt und Materialkostenersatz bei Schutzfrist und Karenz, nur
  Materialkostenersatz bei §§ 117 und 119 ArbVG, Entgelt dort nach ArbVG; Beginn 1. 1. 1993.

## Erledigung

| Fund | Behandlung |
|---|---|
| K1-1 `massstab` | Neuer Ausgang `festsetzungAlsUntergrenze` für §§ 7, 8, 10 bei Vereinbarung neben Verordnung oder Tarif (§ 28); Satz `massstab_untergrenze`. |
| K1-2 Dachlawine einfach | `einordnung` = `zusatzdienst` (RS0062995, RS0062947); ohne Vereinbarung nicht geschuldet (`gehsteigpflicht .pflicht93Abs2` passt dazu), mit ausdrücklicher geschuldet. Abweichung vom Vorschlag nur beim Fall ohne Vereinbarung. |
| K1-3 Dachlawine mit Fachkräften | Rechtssatz ganz zitiert; eigene Einordnung `fachkraefte`: ohne Vereinbarung nein, mit Vereinbarung `offen`. |
| K2-1 `reinigungsmangel` | Bedingung der üblichen Benützung als Wertung ergänzt. |
| K2-2 Innenflächen | Auf den Winterdienst außerhalb der lit a beschränkt (`winterdienstInnenwege`), Frage neu gefasst. |
| K2-3 Abrechnung | Funktion entfernt; unter „Nicht modelliert“ als Grundpflicht ohne Voraussetzung. |
| K2-4 1971/1972 | Unbelegte Angabe in `HbG.Pflichten` und `HbG.Verguetung` entfernt; `verzicht` gibt nur für vor dem 1. 7. 1970 begründete Verhältnisse `offen`. |
| K2-5 Dienstgang | Ohne Verlangen `offen` (Satzbau). |
| K2-6 Hausteilschlüssel | Eingabe `verwahrungObliegt`. |
| K3-1, 2, 3 | Satz um die Sperrzeit ergänzt; Befunde genauer gefasst. |
| K3-4 | Ablösung je Gegenstand als Lesart gekennzeichnet. |
| K3-5 | `leistungspflicht` nimmt die Art der Vereinbarung; schlüssig: `offen`. |
| K4-1 | Tarif vor 2012 bei §§ 7, 8, 10: `none`; vor dem 1. 7. 2011 gilt eine Verordnung. |
| K4-2 | Prüfblatt zu §§ 2 und 14a berichtigt. |
| K4-3 | Integration (Importe, Modultabelle, Stand) folgt im Integrationsschritt. |
