import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Flurverfassung.Fassung
import AustrianLawLean.Flurverfassung.UVP

/-!
# Kärntner Flurverfassungs-Landesgesetz 1979 (K-FLG): Anwesenheit, Beschluss, UVP-Schwellen, Auflagefrist

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer 10000074), Gesamtfassung abgerufen am
24. Dezember 2026, zuletzt geändert durch LGBl. Nr. 106/2020, CC BY 4.0. Dokumentnummern: § 11 `LKT12000559`, § 20a `LKT40009031`,
§ 20b `LKT40009032`, § 115 `LKT12000664`, § 93 (Satzungen) `LKT40010336`.

Wortlaut (Auszug):

* § 11 Abs 1 Satz 2: „Für die Wahl ist die Anwesenheit von mindestens einem Drittel der Grundeigentümer erforderlich.“
* § 11 Abs 4 Satz 1 und 2: „Der Vorstand beschließt bei Anwesenheit von mindestens der Hälfte der Mitglieder mit einfacher
  Stimmenmehrheit. Bei Stimmengleichheit entscheidet die Stimme des Obmannes.“
* § 20a Abs 2 lit a: „mit einer neuen Entwässerung von Kulturland von mehr als 30 ha“; lit b: „mit einer Veränderung des
  bisherigen Geländeniveaus im Ausmaß von mehr als einem Meter Höhe, sofern deren Flächensumme 20 ha überschreitet“.
* § 20b Abs 4 Satz 2: „Diese Unterlagen sind bei der Standortgemeinde mindestens sechs Wochen zur allgemeinen Einsicht
  aufzulegen.“
* § 115 Abs 2 Satz 1: „Die Kosten sind, wenn nicht anderes vereinbart worden ist, von den Zusammenlegungs-,
  Flurbereinigungs- und Agrargemeinschaften auf die Parteien nach dem Verhältnis der Werte ihrer Grundabfindungen
  umzulegen.“

Modelliert werden fünf Stellen: die Anwesenheitsquoren der Wahl (§ 11 Abs 1) und des Vorstandsbeschlusses (§ 11 Abs 4) der Zusammenlegungsgemeinschaft (für
eine Agrargemeinschaft zählt ihre Satzung, § 93 Abs 2),
die Entscheidung bei Stimmengleichheit (§ 11 Abs 4), die Schwellen der UVP-Pflicht (§ 20a Abs 2) sowie die Mindestlänge der Auflagefrist für die Umweltverträglichkeitserklärung
und den Planentwurf (§ 20b Abs 4).

## Geltungsbeginn

Die UVP-Schwellen (§ 20a Abs 2) und die Auflagefrist (§ 20b Abs 4) gelten nach RIS „ab“ seit 1. Jänner 2014; davor `offen`
(Funktionen `uvpPflichtKtnAm`, `auflageFristKtnAm`). § 11 und § 115 gelten nach RIS „ab“ seit der Stammfassung vom 8. August 1979.
Gelesen: §§ 117 bis 119 (Strafen, Verweisungen, Umsetzung von Unionsrecht). Verglichen am 24. Dezember 2026 mit den bis
31. Dezember 2013 geltenden Fassungen: § 20a unterscheidet sich nur in Abs 2 lit c (Biosphärenpark), § 20b
nur bei den Rechtsmitteln (Abs 9 und 10). Die Funktionen mit Stichtag geben vor 2014 dennoch `offen`: Seit wann die
frühere Fassung so lautete, ist nicht geprüft. Zu § 11 und § 115 zeigt das RIS keine frühere Fassung.

## Lesarten

* **Ganze Zahlen (Lesart):** Anzahlen von Personen sind ganze Zahlen; Flächen werden in Ar eingegeben (1 ha = 100 Ar),
  damit die Grenze „mehr als 30 ha“ exakt bei 3 000 Ar liegt.
* **Stichstimme (Lesart):** Bei Stimmengleichheit entscheidet die Stimme des Obmannes. Das Modell nimmt sie als Eingabe
  (`obmannJa`); sie zählt schon in `ja` oder `nein` mit. Bei Gleichstand beschließt der Vorstand, wenn der Obmann ja
  gestimmt hat, sonst nicht. Ist die Stimme des Obmannes nicht bekannt oder hat niemand mit ja oder nein gestimmt, sagt das
  Modell nichts (`none`). Der Wortlaut sagt nicht ausdrücklich, ob die Stimme doppelt zählt; das bleibt Lesart.
* **Umlage ganzzahlig (Lesart):** § 115 Abs 2 sagt nichts über die Rundung. Das Modell rechnet in ganzen Cent und
  schneidet ab. Der Rest geht in den Beträgen verloren; der Text sagt nicht, wer ihn trägt.
* **Summe null (Lesart):** Haben alle Parteien den Wert null, ergibt die Umlage null (keine Abfindung, keine Umlage).
* **Schwelle „sofern“ (Lesart):** In § 20a Abs 2 lit b wird die Flächensumme der Geländeänderung von mehr als einem Meter
  gezählt; das Modell übernimmt diese Fläche als Eingabe.
* **Grundeigentümer (Lesart):** § 11 Abs 1 wird nach Personen gezählt. Bei der Stimmabgabe haben Miteigentümer nach § 11 Abs 2
  lit c gemeinsam nur eine Stimme; ob sie auch bei der Anwesenheit nach Abs 1 als eine Person zählen, sagt der Text nicht. Der
  Aufrufer gibt die Zahlen an; Wahlkörper sind nicht modelliert.
* **Einfache Stimmenmehrheit (Lesart):** mehr Ja als Nein; Enthaltungen bleiben außer Betracht. Zählt man sie als Ablehnung
  (so ausdrücklich nur Bgld. FLG § 9 Abs 5), kann das Ergebnis anders sein (`enthaltung_unterschied_ktn`).

## Rechtsprechung

Abgefragt: `ris.py judikatur "K-FLG"` (Justiz, Rechtssätze): zwei Treffer, RS0058985 (OGH 7 Ob 558/92 u. a.,
ECLI:AT:OGH0002:1992:RS0058985) und RS0045671 (OGH 8 Ob 525/90 u. a., ECLI:AT:OGH0002:1990:RS0045671), beide zu § 51 Abs 2 und
§ 98 Abs 1 K-FLG (Agrargemeinschaften, Zuständigkeit), nicht zu den modellierten Stellen. Abgefragt auch
`judikatur "Flurverfassungs-Landesgesetz" --gericht Lvwg` (32 Treffer, gezeigt die ersten zehn, alle aus
Burgenland; die übrigen 22 sind nicht gesichtet): nicht zu § 11, § 20a, § 20b oder § 115 K-FLG. Am 24. Dezember 2026
zusätzlich auf der RIS-Webseite beim Verwaltungsgerichtshof nach der Norm ‚FlVfLG Krnt 1979‘ gesucht: zu § 11, § 20a und § 20b
keine Treffer; zu § 115 drei Rechtssätze aus 1987, die zu den Kosten nach §§ 114 und 116 und zur Einzelnutzung
agrargemeinschaftlicher Flächen ergingen, keiner zur Aufteilung nach § 115 Abs 2. Zu den modellierten Stellen: keine
einschlägigen Rechtssätze gefunden. Das Modell folgt dem Wortlaut.

## Befunde

* **Wahl mit einem Drittel (`wahl_drittel_grenze`):** Bei zehn Grundeigentümern genügen vier Anwesende, drei nicht.
* **Vorstandsbeschluss mit der Hälfte (`vorstand_haelfte_grenze`):** Bei zehn Mitgliedern genügen fünf Anwesende, bei neun
  Mitgliedern genügen fünf, vier nicht. Bei ungerader Zahl wird aufgerundet.
* **Stichstimme (`vorstand_gleichstand`):** Bei Gleichstand von drei zu drei entscheidet allein die Stimme des Obmannes.
* **Umlage (§ 115 Abs 2):** Die Umlage nach dem Wert der Grundabfindungen steht im gemeinsamen Baustein
  `AustrianLawLean/Flurverfassung/Umlage.lean` (Rest von einem Cent, Monotonie); dieses Modul rechnet sie nicht selbst.
* **Grenze 30 ha (`uvp_grenze_30ha_ktn`):** 3 000 Ar lösen die Pflicht nach lit a nicht aus, 3 001 Ar schon.
* **Offene Wertung bleibt offen (ausgewiesen, `uvp_offen_ktn`):** Sind lit a, lit b und lit d nicht erfüllt und ist die Lage nach
  lit c offen, ist die UVP-Pflicht offen und nicht „nein“.
* **Auflagefrist (`auflage_grenze`):** Für die Umweltverträglichkeitserklärung und den Planentwurf genügen 42 Tage, 41 nicht
  (sechs Wochen). Den fertigen Plan regelt § 20b Abs 7 (mindestens zwei Wochen), er ist nicht modelliert.

## Nicht modelliert

* § 11 Abs 1 und 2 (Stimmrecht der Miteigentümer, Wahlkörper, Stichwahl, Los, Neuwahl): nicht modelliert; das Quorum der Wahl ist der einzige Teil.
* § 11 Abs 4 Satz 3 und 4 (Mitteilung an die Agrarbehörde, Genehmigung als erteilt, wenn nicht binnen einem Monat versagt):
  nicht modelliert. Der Monat ist ein Kalendermonat und braucht das Fristende aus `Grundlagen/Fristende.lean`, das hier nicht
  verdrahtet ist; die Versagungsgründe (lit a bis c) sind nicht modelliert.
* § 17 Abs 5 und § 19 Abs 3 (Antragsfristen von zwei Monaten nach der Übernahme): nicht modelliert, gleicher Grund.
* § 20a Abs 2 lit c und lit d (Schutzgebiete und naturnahe Strukturelemente): nur als Wertungsparameter, keine Auswertung der
  Schutzgebiete.
* § 20a Abs 4 (Antrag des Umweltanwalts auf Feststellung binnen sechs Wochen ab Zustellung, Entscheidung binnen drei Monaten): nicht modelliert.
* § 20b Abs 3 und Abs 4 Satz 3 (Stellungnahmefristen) und § 20b Abs 7 (Auflage des fertigen Plans, zwei Wochen): nicht modelliert.
* § 22 Abs 1 (Kosten je nach Wert der Grundabfindungen und anderen Vorteilen, neben § 115 Abs 2) und § 115 Abs 2 soweit „nicht anderes vereinbart“ ist: nicht modelliert; die Vereinbarung hat hier keine Eingabe.
* § 31 Abs 1 Z 5 (vorläufige Übernahme: zwei Drittel der übernehmenden Parteien, Schweigen gilt als Zustimmung): nicht modelliert;
  der Baustein `Flurverfassung/Zustimmung.lean` ist für Kärnten nicht verdrahtet.
* § 115 Abs 3 (Befreiung von der Kostentragung zur Vermeidung unbilliger Härten) und § 22 Abs 2 (Beitrag nicht einbezogener
  Grundstücke): nicht modelliert; beide sind Wertungen, die das Modell nicht trifft.
* § 20 Abs 2 (Grundaufbringung für gemeinsame Anlagen, Befreiung bei geringem Vorteil): nicht modelliert.
* Übergangsbestimmungen: nicht untersucht; frühere Fassungen nur wie unter Geltungsbeginn verglichen;
  das Modell gilt für die Fassung vom 24. Dezember 2026.
* Weitere Kostenschlüssel neben § 115 Abs 2: § 22 Abs 1 (gemeinsame Anlagen: Wert und andere Vorteile), § 42 (Waldzusammenlegung),
  § 61 (Teilung), § 87 lit a (Regelung), § 115 Abs 1 (Sonderteilung): nicht modelliert.
* § 45 (Flurbereinigung: sinngemäße Anwendung; statt der Zusammenlegungsgemeinschaft eine Flurbereinigungsgemeinschaft ohne
  Vorstand): ob die Quoren des § 11 dort sinngemäß gelten, ist offen und nicht modelliert.
-/

-- Modultabelle: § 11 Abs 1, Abs 4, § 20a Abs 2, § 20b Abs 4 K-FLG (Quoren, Stichstimme, UVP-Schwellen, Auflagefrist) | `wahl_drittel_grenze`, `vorstand_haelfte_grenze`, `vorstand_gleichstand`, `uvp_grenze_30ha_ktn`, `auflage_grenze`

namespace AustrianLawLean.KtnFLG.Verfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Flurverfassung.UVP (uvpEntwaesserung uvpGelaende uvpPflicht uvpPflichtAb uvpPflichtAb_vor)

/-- § 11 Abs 1 Satz 2 K-FLG: Bei der Wahl des Vorstandes der Zusammenlegungsgemeinschaft ist die Anwesenheit von mindestens einem Drittel der
Grundeigentümer erforderlich. Mit `eigentuemer` als Anzahl und `anwesend` als Anzahl der Anwesenden: `3 · anwesend ≥ eigentuemer`. -/
def wahlBeschlussfaehig (eigentuemer anwesend : Nat) : Bool :=
  decide (0 < eigentuemer ∧ anwesend ≤ eigentuemer ∧ eigentuemer ≤ 3 * anwesend)

/-- § 11 Abs 4 Satz 1 K-FLG: Der Vorstand der Zusammenlegungsgemeinschaft beschließt bei Anwesenheit von mindestens der Hälfte der Mitglieder.
`2 · anwesend ≥ mitglieder`. -/
def vorstandBeschlussfaehig (mitglieder anwesend : Nat) : Bool :=
  decide (0 < mitglieder ∧ anwesend ≤ mitglieder ∧ mitglieder ≤ 2 * anwesend)

/-- § 11 Abs 4 Satz 1 und 2 K-FLG (Lesart, siehe Dateikopf): einfache Stimmenmehrheit; bei Gleichstand entscheidet die
Stimme des Obmannes (`obmannJa`), die schon in `ja` oder `nein` zählt. `none`: Gleichstand ohne bekannte Stimme des Obmannes oder
ohne abgegebene Stimme. -/
def vorstandBeschlossen (ja nein : Nat) (obmannJa : Option Bool) : Option Bool :=
  if nein < ja then some true else if ja < nein then some false else if ja = 0 then none else obmannJa

/-- UVP-Pflicht nach § 20a Abs 2 K-FLG für einen Stichtag: die Fassung gilt ab dem 1. Jänner 2014 (RIS „ab“ von
§ 20a und § 20b); davor `offen`, weil nicht geprüft ist, seit wann die frühere Fassung lautete. -/
def uvpPflichtKtnAm (stichtag : Nat) (a b : Bool) (c d : Wertung) : Wertung :=
  uvpPflichtAb 20140101 stichtag a b c d

/-- § 20b Abs 4 Satz 2 K-FLG: Umweltverträglichkeitserklärung und Planentwurf liegen mindestens sechs Wochen auf, das sind
42 Tage. Für den fertigen Plan (§ 20b Abs 7) gilt das nicht. -/
def auflageFristGenuegt (tage : Nat) : Bool :=
  decide (42 ≤ tage)

/-- Grenze beim Drittel (§ 11 Abs 1): bei zehn Grundeigentümern genügen vier Anwesende, drei nicht. -/
theorem wahl_drittel_grenze :
    wahlBeschlussfaehig 10 4 = true ∧ wahlBeschlussfaehig 10 3 = false := by
  decide

/-- Grenze bei der Hälfte (§ 11 Abs 4): bei zehn Mitgliedern fünf anwesend ja, vier nein; bei neun Mitgliedern fünf ja, vier nein. -/
theorem vorstand_haelfte_grenze :
    vorstandBeschlussfaehig 10 5 = true ∧ vorstandBeschlussfaehig 10 4 = false ∧
    vorstandBeschlussfaehig 9 5 = true ∧ vorstandBeschlussfaehig 9 4 = false := by
  decide

/-- Stimmengleichheit (§ 11 Abs 4 Satz 2, Lesart): bei drei zu drei entscheidet allein die Stimme des Obmannes. -/
theorem vorstand_gleichstand :
    vorstandBeschlossen 3 3 (some true) = some true ∧ vorstandBeschlossen 3 3 (some false) = some false := by
  decide

/-- Einfache Mehrheit (§ 11 Abs 4 Satz 1): vier zu drei beschließt, drei zu vier nicht, auch mit Stimme des Obmannes. -/
theorem vorstand_mehrheit :
    vorstandBeschlossen 4 3 (some false) = some true ∧ vorstandBeschlossen 3 4 (some true) = some false := by
  decide

/-- Enthaltungen (§ 11 Abs 4 Satz 1, Lesart): drei Ja, zwei Nein und zwei Enthaltungen ergeben einen Beschluss, weil Enthaltungen
außer Betracht bleiben; zählte man sie als Nein (drei zu vier), käme keiner zustande. -/
theorem enthaltung_unterschied_ktn :
    vorstandBeschlossen 3 2 none = some true ∧ vorstandBeschlossen 3 (2 + 2) none = some false := by
  decide

/-- Grenze 30 ha (§ 20a Abs 2 lit a): 3 000 Ar lösen die Pflicht nicht aus, 3 001 Ar schon. -/
theorem uvp_grenze_30ha_ktn :
    uvpEntwaesserung 3000 = false ∧ uvpEntwaesserung 3001 = true := by
  decide

/-- Grenze 20 ha bei mehr als einem Meter (§ 20a Abs 2 lit b): 2 000 Ar nicht, 2 001 Ar ja; ohne Höhenänderung zum Beispiel auch bei 5 000 Ar nicht. -/
theorem uvp_gelaende_grenze_ktn :
    uvpGelaende true 2000 = false ∧ uvpGelaende true 2001 = true ∧ uvpGelaende false 5000 = false := by
  decide

/-- Offene Lage bleibt offen (§ 20a Abs 2 lit c, Wertung): weder lit a, lit b noch lit d erfüllt, lit c offen, ergibt `offen` (ausgewiesen, entfaltet die Definition). -/
theorem uvp_offen_ktn : uvpPflicht false false .offen .nein = .offen := by
  rfl

/-- Eine erfüllte Schwelle genügt (§ 20a Abs 2 lit a): lit a erfüllt ergibt `ja`, auch bei offener Wertung. -/
theorem uvp_ja_bei_lit_a : uvpPflicht true false .offen .offen = .ja := by
  rfl

/-- Stichtag vor 2014: die UVP-Pflicht ist offen, auch bei erfüllter Schwelle (Fassung ab 1. Jänner 2014). -/
theorem ktn_uvp_vor_2014 : uvpPflichtKtnAm 20131231 true false .nein .nein = .offen := by
  exact uvpPflichtAb_vor _ _ _ _

/-- Am 1. Jänner 2014 gelten die Schwellen: eine erfüllte Schwelle ergibt `ja`. -/
theorem ktn_uvp_ab_2014 : uvpPflichtKtnAm 20140101 true false .nein .nein = .ja := by
  decide

/-- Auflagefrist der Umweltverträglichkeitserklärung und des Planentwurfs für einen Stichtag (§ 20b Abs 4, Fassung ab 1. Jänner 2014): davor `offen`. -/
def auflageFristKtnAm (stichtag tage : Nat) : Wertung :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung 20140101 stichtag
    (Wertung.ofBool (auflageFristGenuegt tage))

/-- Stichtag vor 2014: die Auflagefrist ist offen, auch bei 42 Tagen. -/
theorem auflage_ktn_vor_2014 : auflageFristKtnAm 20131231 42 = .offen :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung_vor _

/-- Am 1. Jänner 2014 gilt die Frist: 42 Tage genügen. -/
theorem auflage_ktn_ab_2014 : auflageFristKtnAm 20140101 42 = .ja := by
  decide

/-- Grenze der Auflagefrist (§ 20b Abs 4 Satz 2): 41 Tage genügen nicht, 42 Tage genügen. -/
theorem auflage_grenze :
    auflageFristGenuegt 41 = false ∧ auflageFristGenuegt 42 = true := by
  decide

/-- Ränder der Quoren: alle anwesend und genau ein Drittel genügen, ohne Personen nichts. -/
theorem ktn_quoren_raender :
    wahlBeschlussfaehig 1 1 = true ∧
    wahlBeschlussfaehig 9 3 = true ∧
    wahlBeschlussfaehig 0 0 = false ∧
    vorstandBeschlussfaehig 1 1 = true ∧
    vorstandBeschlussfaehig 0 0 = false := by
  decide

/-- Ränder der Abstimmung: ohne Stimme und ohne bekannte Stimme des Obmannes keine Antwort; bei eins zu eins entscheidet der Obmann. -/
theorem ktn_abstimmung_raender :
    vorstandBeschlossen 0 0 (some true) = none ∧
    vorstandBeschlossen 3 3 none = none ∧
    vorstandBeschlossen 1 1 (some true) = some true := by
  decide

/-- Die Geländeschwelle allein genügt am Stichtag. -/
theorem ktn_uvp_lit_b :
    uvpPflichtKtnAm 20140101 false true .nein .nein = .ja := by
  decide

end AustrianLawLean.KtnFLG.Verfahren
