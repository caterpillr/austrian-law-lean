import AustrianLawLean.AVG.Fristen

/-!
# Mautpflicht und Vignette (§§ 2, 5, 6, 10, 11, 12, 13 BStMG 2002; § 9 Abs 5 und § 32 Abs 1)

Fassung: RIS, geltende Fassung am 5. Dezember 2026; die Abfrage mit Datum 1. Jänner 2027 liefert für
§§ 11, 12, 19 und 20 dieselben Dokumentnummern, es ändert sich also nichts. BStMG 2002
(Gesetzesnummer 20002090): § 2 (`NOR40033297`), § 5 (`NOR40180763`), § 6 (`NOR40256514`), § 9
(`NOR40272737`), § 10 (`NOR40256520`), § 11 (`NOR40272738`), § 12 (`NOR40272739`), § 13
(`NOR40272740`), § 32 (`NOR40256533`).

Zitate:
* **§ 2 BStMG:** „Die Maut ist entweder für zurückgelegte Fahrstrecken (fahrleistungsabhängige Maut)
  oder für bestimmte Zeiträume (zeitabhängige Maut) zu entrichten.“
* **§ 6 Satz 1 BStMG:** „Die Benützung von Mautstrecken mit mehrspurigen Kraftfahrzeugen, deren
  technisch zulässige Gesamtmasse mehr als 3,5 Tonnen beträgt, unterliegt der fahrleistungsabhängigen
  Maut.“
* **§ 10 Abs 1 BStMG:** „Die Benützung von Mautstrecken mit einspurigen Kraftfahrzeugen und mit
  mehrspurigen Kraftfahrzeugen, deren technisch zulässige Gesamtmasse nicht mehr als 3,5 Tonnen
  beträgt, unterliegt der zeitabhängigen Maut.“
* **§ 10 Abs 3 Satz 3 BStMG:** „Kraftfahrzeuge mit drei Rädern gelten als einspurige Kraftfahrzeuge.“
* **§ 10 Abs 2 BStMG** (Auszug): „Von der Pflicht zur Entrichtung der zeitabhängigen Maut sind
  ausgenommen: 1. A 9 Pyhrn Autobahn in den Abschnitten zwischen der Anschlussstelle Spital/Pyhrn und
  der Anschlussstelle Ardning und zwischen der Anschlussstelle St. Michael und Anschlussstelle
  Übelbach, 2. A 10 Tauern Autobahn im Abschnitt zwischen der Anschlussstelle Flachau und der
  Anschlussstelle Rennweg, 3. A 11 Karawanken Autobahn im Abschnitt zwischen der Anschlussstelle St.
  Jakob im Rosental und der Staatsgrenze im Karawankentunnel, 4. A 13 Brenner Autobahn, 5. S 16
  Arlberg Schnellstraße im Abschnitt zwischen der Anschlussstelle St. Anton und der Anschlussstelle
  Langen.“
* **§ 32 Abs 1 Satz 1 BStMG** (Streckenmaut, Auszug): „Die Benützung der in § 10 Abs. 2 genannten
  Mautabschnitte mit einspurigen Kraftfahrzeugen und mit mehrspurigen Kraftfahrzeugen, deren technisch
  zulässige Gesamtmasse nicht mehr als 3,5 Tonnen beträgt, unterliegt der Bemautung nach den
  Bestimmungen des Arlberg Schnellstraßen-Finanzierungsgesetzes […] (Streckenmaut).“
* **§ 13 Abs 1a BStMG** (Auszug): „Von der Pflicht zur Entrichtung der zeitabhängigen Maut werden
  ausgenommen 1. die Mautstrecke A 1 Westautobahn zwischen der Staatsgrenze am Walserberg und der
  Anschlussstelle Salzburg Nord, 2. die Mautstrecke A 12 Inntalautobahn zwischen der Staatsgrenze bei
  Kufstein und der Anschlussstelle Kufstein-Süd, 3. die Mautstrecke A 14 Rheintal/Walgau Autobahn
  zwischen der Staatsgrenze bei Hörbranz und der Anschlussstelle Hohenems und 4. die Mautstrecke A 26
  Linzer Autobahn.“
* **§ 11 Abs 1 BStMG:** „Die Jahresvignette hat eine Gültigkeit von einem Kalenderjahr und berechtigt
  zur Benützung aller Mautstrecken auch im Dezember des Vorjahres und im Jänner des Folgejahres. Die
  Zweimonatsvignette berechtigt zur Benützung aller Mautstrecken im Zeitraum von zwei Monaten. Die
  Gültigkeit endet mit Ablauf jenes Tages, der durch sein Tagesdatum dem ersten Gültigkeitstag
  entspricht. Fehlt dieser Tag im zweiten Monat, so endet die Gültigkeit mit Ablauf des letzten Tages
  dieses Monats. Die Zehntagesvignette berechtigt zur Benützung aller Mautstrecken während zehn
  aufeinanderfolgender Kalendertage. Die Eintagesvignette hat eine Gültigkeit von einem Kalendertag.“
* **§ 11 Abs 2 BStMG:** „Die zeitabhängige Maut ist vor Benützung von Mautstrecken durch Ankleben einer
  Klebevignette am Fahrzeug oder durch Registrierung des Kennzeichens und des Zulassungsstaates eines
  Fahrzeuges im Mautsystem der Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft zu
  entrichten (digitale Vignette). Abweichend davon erfolgt für Eintagesvignetten und für
  Zehntages-, Zweimonats- und Jahresvignetten, die ab dem 1. Dezember 2026 zur Benützung der
  Mautstrecken berechtigen, die Entrichtung der zeitabhängigen Maut vor Benützung der Mautstrecken
  ausschließlich durch Registrierung des Kennzeichens und des Zulassungsstaates eines Fahrzeuges im
  Mautsystem der Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft.“
* **§ 12 Abs 2 BStMG:** „Der Preis der Jahresvignette samt Umsatzsteuer beträgt: 1. für einspurige
  Kraftfahrzeuge: 38,50 Euro, 2. für mehrspurige Kraftfahrzeuge: 96,40 Euro.“
* **§ 12 Abs 3 BStMG:** „Für mehrspurige Kraftfahrzeuge mit einer technisch zulässigen Gesamtmasse
  von nicht mehr als 3,5 Tonnen, beträgt der jeweils auf volle zehn Cent abgerundete Preis der
  Zweimonatsvignette 30 vH, der Preis der Zehntagesvignette 12 vH und der Preis der Eintagesvignette
  9 vH des Preises der Jahresvignette.“
* **§ 12 Abs 4 BStMG:** „Für einspurige Kraftfahrzeuge betragen die jeweils auf volle zehn Cent
  abgerundeten Vignettenpreise jeweils 40 vH der Vignettenpreise für mehrspurige Kraftfahrzeuge,
  deren technisch zulässige Gesamtmasse nicht mehr als 3,5 Tonnen beträgt.“
* **§ 12 Abs 5 BStMG** (Auszug): „Die Preise der Jahresvignette gelten für die Benutzung der
  Mautstrecken im Jahr 2024 und die Preise gemäß Abs. 3 und 4 ab dem 1. Dezember 2023. Der
  Bundesminister für Innovation, Mobilität und Infrastruktur hat im Einvernehmen mit dem
  Bundesminister für Finanzen jährlich, erstmals im Jahr 2024, auf Grundlage des von der Bundesanstalt
  Statistik Österreich verlautbarten Harmonisierten Verbraucherpreisindex oder des an seine Stelle
  tretenden Index die Preise der Jahres-, Zweimonats-, Zehntages- und Eintagesvignetten mit
  Verordnung anzupassen […]“
* **Vignettenpreisverordnung 2025, BGBl. II Nr. 225/2025, §§ 1 bis 4** (`NOR40272304` bis `NOR40272307`; §§ 1 bis 4
  gelten nach § 6 Abs 2 für Vignetten, die ab dem 1. Dezember 2025 berechtigen; abgefragt
  `ris.py gesetz "Vignettenpreisverordnung" --text`, keine Verordnung für 2026 kundgemacht): Jahresvignette
  einspurig 42,70 Euro, mehrspurig 106,80 Euro; Zweimonatsvignette 12,80 und 32 Euro; Zehntagesvignette 5,10
  und 12,80 Euro; Eintagesvignette 3,80 und 9,60 Euro.
* **§ 13 Abs 2 Satz 1 BStMG** (kostenlose digitale Jahresvignette): „Menschen mit Behinderungen, die im
  Inland ihren Wohnsitz oder gewöhnlichen Aufenthalt haben und im Besitz eines Behindertenpasses gemäß
  den §§ 40 bis 47 Bundesbehindertengesetz, BGBl. Nr. 283/1990, sind, in dem die Unzumutbarkeit der
  Benützung öffentlicher Verkehrsmittel oder die Blindheit eingetragen sind (Anspruchsberechtigte),
  haben nach Maßgabe des Abs. 3 Anspruch auf die Zurverfügungstellung einer kostenlosen digitalen
  Jahresvignette für ein auf sie zugelassenes mehrspuriges Kraftfahrzeug mit einer technisch
  zulässigen Gesamtmasse von nicht mehr als 3,5 Tonnen.“
* **§ 5 Abs 1 BStMG** (Auszug): „Von der Mautpflicht sind ausgenommen: 1. Fahrzeuge, an denen gemäß
  § 20 Abs. 1 Z 4 und Abs. 5 Kraftfahrgesetz 1967 Scheinwerfer oder Warnleuchten mit blauem Licht
  sichtbar angebracht sind […]; 2. Heeresfahrzeuge (§ 2 Z 38 Kraftfahrgesetz 1967); 3. Fahrzeuge, die
  im Rahmen des Übereinkommens zwischen den Vertragsstaaten des Nordatlantikvertrages und den anderen
  an der Partnerschaft für den Frieden teilnehmenden Staaten über die Rechtsstellung ihrer Truppen
  („PfP-SOFA“, BGBl. III Nr. 136/1998) eingesetzt werden; 4. Fahrzeuge, die in Durchführung von
  Maßnahmen der Friedenssicherung im Rahmen einer internationalen Organisation, der Organisation für
  Sicherheit und Zusammenarbeit in Europa oder der Europäischen Union auf Grund eines Beschlusses im
  Rahmen der gemeinsamen Außen- und Sicherheitspolitik eingesetzt werden.“
* **§ 9 Abs 5 Satz 1 BStMG** (Staffel der fahrleistungsabhängigen Maut): „Die Mauttarife zur
  Anlastung der Infrastrukturkosten werden nach folgenden Fahrzeugkategorien gestaffelt: 1.
  Kraftfahrzeuge mit zwei Achsen: 100 vH, 2. Kraftfahrzeuge und Fahrzeugkombinationen mit drei Achsen:
  140 vH, 3. Kraftfahrzeuge und Fahrzeugkombinationen mit vier und mehr Achsen: 210 vH.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "BStMG 2002 §20" --gericht Vwgh` (80 Treffer) und `"BStMG 2002 §19"`. Zur
Mautpflicht und zu den Vignettenpreisen selbst steht im Rechtssatzbestand nichts, was über den Wortlaut
hinausgeht; die für die Strafe wichtigen Rechtssätze stehen in `BStMG/Mautprellerei.lean`. Die
Entscheidungen Ra 2026/06/0105 (ECLI:AT:VWGH:2026:RA2026060105.L03) und Ra 2025/06/0196
(ECLI:AT:VWGH:2025:RA2025060196.L01) nennen § 10 Abs 1, § 11 Abs 1 und 2 BStMG als Grundlage der
Bestrafung des Lenkers ohne gültige Vignette (die Rechtssätze betreffen die Strafzumessung, nicht die
Vignette).

## Befunde

* **Die Grenze bei 3,5 Tonnen (`grenze_3500`, `einspurig_nie_fahrleistung`, `leichter_bleibt_zeitabhaengig`):**
  Ein mehrspuriges Kraftfahrzeug mit 3 500 kg technisch zulässiger Gesamtmasse braucht die Vignette,
  eines mit 3 501 kg die fahrleistungsabhängige Maut; Einspurige (auch dreirädrige) haben immer die
  Vignette. Wer leichter ist, bleibt bei der Vignette.
* **Die Preise sind aus § 12 abgeleitet (`preise_2024`, `preis_monoton`, `kuerzere_vignette_nie_teurer`):**
  Aus dem Jahrespreis 96,40 Euro folgen mit Abs 3 und 4 genau die Preise der übrigen Vignetten; je
  kürzer die Vignette, desto billiger, und ein höherer Jahrespreis macht keine Vignette billiger. Dies
  sind die gesetzlichen Preise für 2024. Die geltenden Preise stehen in der Verordnung nach § 12 Abs 5
  (Vignettenpreisverordnung 2025: 106,80 Euro, `preise2025`, `preise_vpv_2025`); weitere stehen erst nach
  Kundmachung fest und sind ein Parameter (`Preise`).
* **Zweimonatsvignette (`zweimonats_ende`):** Beginnt sie am 1. Oktober, gilt sie bis Ablauf des 1.
  Dezember; beginnt sie am 31. Dezember, endet sie mit Ablauf des 28. Februar (29. im Schaltjahr). Das folgt dem
  Wortlaut („Ablauf jenes Tages, der durch sein Tagesdatum dem ersten Gültigkeitstag entspricht“); eine
  Rechtsprechung dazu gibt es im RIS nicht, es ist eine Lesart.
* **Nur noch digital (`klebevignette_nur_vor_dezember_2026`):** Wer ab dem 1. Dezember 2026 gültig sein
  soll (auch die Jahresvignette 2027, die schon ab 1. Dezember 2026 gilt), kann keine Klebevignette
  mehr verwenden. **Lesart:** „ab dem 1. Dezember 2026 zur Benützung der Mautstrecken berechtigen“ wird als
  Beginn der Gültigkeit gelesen; wörtlich könnte es auch jede Vignette erfassen, die an einem Tag ab dem
  1. Dezember 2026 berechtigt (die Jahresvignette 2026 gilt noch bis 31. Jänner 2027), dann gäbe es für sie
  keine Klebevignette mehr. Keine Rechtsprechung im RIS, offen (Issue 78). Die Erläuterungen zur Regierungsvorlage
  (227 BlgNR XXVIII. GP, zu Z 6, § 11 Abs 2, BGBl. I Nr. 83/2025) nennen als Ziel den „Übergang zu einer
  Entrichtung der zeitabhängigen Maut für alle Vignettentypen ausschließlich durch Registrierung des
  Kennzeichens und des Zulassungsstaates eines Fahrzeuges im Mautsystem der ASFINAG unter Entfall der
  Klebevignette“; zur Gültigkeit der Jahresvignette 2026 nach dem 30. November 2026 sagen sie nichts, und
  BGBl. I Nr. 83/2025 enthält keine Übergangsbestimmung dazu. Die ASFINAG (Mautbetreiberin) teilte am
  24. 11. 2026 mit, dass die Jahres-Klebevignetten und digitalen Vignetten 2026 „noch bis 31. Jänner 2027
  gültig“ bleiben und der Verkauf der Klebevignette am 1. Dezember 2026 endet (https://www.ots.at/presseaussendung/OTS_20261124_OTS0116/asfinag-aera-der-klebevignette-endet-endgueltig-ab-1-dezember-nur-noch-digitale-vignetten; eine
  Veröffentlichung, keine Rechtsnorm, sie bindet kein Gericht). Die Mautordnung der ASFINAG (Version 89,
  gültig ab 1. 12. 2026, nach § 14 Abs 2 BStMG vom Bundesminister genehmigt, auf asfinag.at gelesen), Teil A I,
  Punkt 1.5.1, sagt: „Klebe-Jahresvignetten wurden nur bis einschließlich 30.11.2026 angeboten und berechtigen
  bis 31.1.2027 zur Straßenbenützung.“ Das stützt die Lesart des Modells (die Jahresvignette 2026 darf als
  Klebevignette bis 31. Jänner 2027 verwendet werden). Die Mautordnung ist anders als die Mitteilung der
  ASFINAG keine bloße Veröffentlichung: Der VwGH (Ra 2020/06/0156, 23. 3. 2022, Rechtssatz
  `ECLI:AT:VWGH:2022:RA2020060156.L04`) und der OGH (RS0124049) ordnen die Mautordnung als
  Durchführungsverordnung im Sinne des Art 18 Abs 2 B-VG ein, die für die Benützer unmittelbar verbindliche
  Regelungen trifft. Eine Verordnung muss dem Gesetz entsprechen; ob Punkt 1.5.1 mit § 11 Abs 2 BStMG
  (Entfall der Klebevignette) vereinbar ist, ist nicht belegt, und eine Entscheidung eines Gerichts zur
  Gültigkeit der Klebevignette 2026 nach dem 30. November 2026 gibt es nicht; der Gesetzestext allein
  entscheidet die Auslegung nicht.
* **Die Stafflung der fahrleistungsabhängigen Maut (`achsenfaktor_monoton`):** Mehr Achsen sind nie
  billiger (100, 140, 210 vH des Grundtarifs).

**Annahmen:** (1) „Technisch zulässige Gesamtmasse“ in ganzen Kilogramm; die Sonderregel für noch nie
zugelassene Fahrzeuge mit Probefahrt- oder Überstellungskennzeichen (§ 6 Satz 2 und 3, § 10 Abs 3) ist
nicht modelliert. (2) Die Vignettenpreise aus § 12 Abs 2 gelten für 2024; die jährliche Anpassung
(Abs 5) ist ein Parameter; die Preise der Vignettenpreisverordnung 2025 (Jahr 106,80 Euro, für Vignetten ab
1. Dezember 2025) stehen als `preise2025`. Eine Verordnung für Vignetten ab 1. Dezember 2026 ist im RIS nicht
kundgemacht (Stand 5. Dezember 2026); die Preise der Jahresvignette 2027 sind daher offen. (3) Beträge in Cent. (4) Ein Kraftfahrzeug mit drei
Rädern gilt nach § 10 Abs 3 als einspurig (auch wenn es mehr als 3,5 Tonnen wiegt).

## Nicht modelliert

* Der Beginn der Wirksamkeit einer digitalen Vignette nach dem Kauf (Verbraucherrecht, Mautordnung),
  Ersatz- und Umregistrierung (§ 11 Abs 4 bis 6), Mitführen der Klebevignette (§ 11 Abs 3), Mautordnung.
* Die Verordnungen: Mautabschnitte, Ausnahmen nach § 13 Abs 1 und 1b, § 1 Abs 2; die Tarife pro
  Kilometer (§ 9 Abs 2, Verordnung), die Emissionsklassen (§ 9 Abs 8 und 9), Entgelt der Streckenmaut
  (§ 32 Abs 2, Mautordnung), Rückerstattung (§ 13 Abs 7), Anhänger und Beiwagen (§ 10 Abs 4).
* Die Rückerstattung nach § 13 Abs 7 und die Dauer der kostenlosen digitalen Vignette (§ 13 Abs 6).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BStMG.Vignette

open AustrianLawLean.AVG.Fristen

/-! ## Mautart: Vignette oder fahrleistungsabhängige Maut (§§ 2, 6, 10) -/

/-- Ein- oder mehrspurig (§§ 6, 10 Abs 1). -/
inductive Spurigkeit where
  | einspurig
  | mehrspurig
  deriving DecidableEq, Repr

/-- Die für die Mautart maßgeblichen Eigenschaften eines Kraftfahrzeugs. -/
structure Kfz where
  /-- Ein- oder mehrspurig. -/
  spur : Spurigkeit
  /-- Technisch zulässige Gesamtmasse in Kilogramm (§ 6, § 10 Abs 1). -/
  gesamtmasseKg : Nat
  /-- Kraftfahrzeug mit drei Rädern; gilt als einspurig (§ 10 Abs 3 Satz 3). -/
  dreiraedrig : Bool := false
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Satz 3 BStMG: Dreirädrige Kraftfahrzeuge gelten als einspurig. -/
def Kfz.spurWirksam (f : Kfz) : Spurigkeit :=
  if f.dreiraedrig then .einspurig else f.spur

/-- Die zwei Arten der Mauteinhebung (§ 2 BStMG). -/
inductive Mautart where
  /-- Fahrleistungsabhängige Maut (§ 6). -/
  | fahrleistungsabhaengig
  /-- Zeitabhängige Maut, die Vignette (§ 10 Abs 1). -/
  | zeitabhaengig
  deriving DecidableEq, Repr

/-- § 6 Satz 1 und § 10 Abs 1 BStMG: Mehrspurige Kraftfahrzeuge über 3,5 Tonnen technisch zulässiger
    Gesamtmasse unterliegen der fahrleistungsabhängigen Maut, einspurige und mehrspurige bis
    einschließlich 3,5 Tonnen der zeitabhängigen. -/
def mautart (f : Kfz) : Mautart :=
  match f.spurWirksam with
  | .einspurig => .zeitabhaengig
  | .mehrspurig => if 3500 < f.gesamtmasseKg then .fahrleistungsabhaengig else .zeitabhaengig

/-- Befund: 3 500 kg sind noch Vignette, 3 501 kg fahrleistungsabhängige Maut; einspurige und
    dreirädrige Fahrzeuge brauchen immer die Vignette. -/
theorem grenze_3500 :
    mautart { spur := .mehrspurig, gesamtmasseKg := 3500 } = .zeitabhaengig ∧
    mautart { spur := .mehrspurig, gesamtmasseKg := 3501 } = .fahrleistungsabhaengig ∧
    mautart { spur := .einspurig, gesamtmasseKg := 300 } = .zeitabhaengig ∧
    mautart { spur := .mehrspurig, gesamtmasseKg := 5000, dreiraedrig := true } = .zeitabhaengig := by
  decide

/-- Befund: Einspurige Fahrzeuge unterliegen nie der fahrleistungsabhängigen Maut. -/
theorem einspurig_nie_fahrleistung (m : Nat) (d : Bool) :
    mautart { spur := .einspurig, gesamtmasseKg := m, dreiraedrig := d } = .zeitabhaengig := by
  cases d <;> simp [mautart, Kfz.spurWirksam]

/-- Befund: Wer als mehrspuriges Fahrzeug bei der Vignette ist, bleibt es bei jeder kleineren Masse. -/
theorem leichter_bleibt_zeitabhaengig (m n : Nat) (h : m ≤ n)
    (hn : mautart { spur := .mehrspurig, gesamtmasseKg := n } = .zeitabhaengig) :
    mautart { spur := .mehrspurig, gesamtmasseKg := m } = .zeitabhaengig := by
  simp only [mautart, Kfz.spurWirksam, Bool.false_eq_true, ↓reduceIte] at hn ⊢
  split at hn <;> split <;> simp_all <;> omega

/-! ## Mautstrecken und was dort zu entrichten ist (§ 10 Abs 2, § 13 Abs 1a, § 32 Abs 1) -/

/-- Die Art der Mautstrecke, soweit für die zeitabhängige Maut von Belang. Welche Strecke welche Art ist,
    steht im Gesetz (§ 10 Abs 2, § 13 Abs 1a) und in Verordnungen und ist ein Parameter. -/
inductive Strecke where
  /-- Vignettenpflichtige Mautstrecke (der Regelfall). -/
  | vignettenpflichtig
  /-- Abschnitt nach § 10 Abs 2 (Pyhrn, Tauern, Karawanken, Brenner, Arlberg): Streckenmaut nach § 32. -/
  | streckenmaut
  /-- Von der zeitabhängigen Maut ausgenommene Strecke (§ 13 Abs 1a, auch Abs 1b nach Verordnung). -/
  | vignettenfrei
  deriving DecidableEq, Repr

/-- Was auf der Strecke für das Fahrzeug zu entrichten ist. -/
inductive Entrichtung where
  /-- Zeitabhängige Maut durch Vignette (§ 10 Abs 1, § 11). -/
  | vignette
  /-- Streckenmaut nach § 32 Abs 1 für die Abschnitte nach § 10 Abs 2. -/
  | streckenmaut
  /-- Fahrleistungsabhängige Maut (§ 6); die Ausnahmen nach § 10 Abs 2 und § 13 Abs 1a gelten nur für
      die zeitabhängige Maut. -/
  | fahrleistung
  /-- Auf dieser Strecke ist für dieses Fahrzeug keine Maut zu entrichten (§ 13 Abs 1a). -/
  | keine
  deriving DecidableEq, Repr

/-- §§ 6, 10 Abs 1 und 2, 13 Abs 1a, 32 Abs 1 BStMG. -/
def entrichtung (f : Kfz) (s : Strecke) : Entrichtung :=
  match mautart f, s with
  | .fahrleistungsabhaengig, _ => .fahrleistung
  | .zeitabhaengig, .vignettenpflichtig => .vignette
  | .zeitabhaengig, .streckenmaut => .streckenmaut
  | .zeitabhaengig, .vignettenfrei => .keine

/-- Befund: Die Streckenausnahmen wirken nur für die zeitabhängige Maut; ein schwerer Lkw zahlt auch
    auf den Abschnitten des § 10 Abs 2 und des § 13 Abs 1a die fahrleistungsabhängige Maut. -/
theorem ausnahmen_nur_zeitabhaengig (f : Kfz) (s : Strecke) (h : mautart f = .fahrleistungsabhaengig) :
    entrichtung f s = .fahrleistung := by
  simp [entrichtung, h]

/-- Beispiele: alle vier Ausgänge von `entrichtung`. -/
example :
    entrichtung { spur := .mehrspurig, gesamtmasseKg := 1800 } .vignettenpflichtig = .vignette ∧
    entrichtung { spur := .mehrspurig, gesamtmasseKg := 1800 } .streckenmaut = .streckenmaut ∧
    entrichtung { spur := .mehrspurig, gesamtmasseKg := 1800 } .vignettenfrei = .keine ∧
    entrichtung { spur := .mehrspurig, gesamtmasseKg := 18000 } .vignettenfrei = .fahrleistung := by
  decide

/-! ## Vignette: Gültigkeit (§ 11 Abs 1 und 2) -/

/-- Die Arten der Vignette (§ 11 Abs 1). -/
inductive Typ where
  | jahres
  | zweimonats
  | zehntages
  | eintages
  deriving DecidableEq, Repr

/-- Eine Vignette: Art und erster Gültigkeitstag. Bei der Jahresvignette ist der erste Gültigkeitstag der
    1. Dezember des Vorjahres (§ 11 Abs 1 Satz 1); `jahresvignette` baut sie aus dem Kalenderjahr. -/
structure Vignette where
  /-- Art der Vignette. -/
  typ : Typ
  /-- Erster Gültigkeitstag. -/
  erster : Datum
  deriving DecidableEq, Repr

/-- Die Jahresvignette für ein Kalenderjahr: gültig ab 1. Dezember des Vorjahres. -/
def jahresvignette (kalenderjahr : Nat) : Vignette := ⟨.jahres, ⟨kalenderjahr - 1, 12, 1⟩⟩

/-- § 11 Abs 1 BStMG: Letzter Gültigkeitstag. Jahresvignette: bis 31. Jänner des Folgejahres; Zweimonats:
    bis Ablauf des Tages mit demselben Tagesdatum zwei Monate später, fehlt er, des Monatsletzten;
    Zehntages: zehn aufeinanderfolgende Kalendertage; Eintages: ein Kalendertag. -/
def Vignette.letzterTag (v : Vignette) : Tag :=
  match v.typ with
  | .jahres => tagNr (v.erster.jahr + 2) 1 31
  | .zweimonats => (plusMonate v.erster 2).toTag
  | .zehntages => v.erster.toTag + 9
  | .eintages => v.erster.toTag

/-- § 11 Abs 1 BStMG: Die Vignette berechtigt an diesem Tag zur Benützung der Mautstrecken. -/
def Vignette.gueltigAm (v : Vignette) (tag : Tag) : Bool :=
  decide (v.erster.toTag ≤ tag) && decide (tag ≤ v.letzterTag)

/-- § 11 Abs 2 Satz 2 BStMG: Vignetten, die ab dem 1. Dezember 2026 zur Benützung berechtigen, gibt es
    nur noch digital; eine Klebevignette ist nur zulässig, wenn die Gültigkeit früher beginnt. -/
def Vignette.klebevignetteZulaessig (v : Vignette) : Bool :=
  decide (v.erster.toTag < tagNr 2026 12 1)

/-- Befund: Die Zweimonatsvignette ab 1. Oktober gilt bis Ablauf des 1. Dezember; die ab 31. Dezember bis
    Ablauf des 28. Februar des Folgejahres (Fehlt der Tag im zweiten Monat: Monatsletzter). -/
theorem zweimonats_ende :
    ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).letzterTag = tagNr 2026 12 1 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 1) = true ∧
    ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 2) = false ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).letzterTag = tagNr 2027 2 28 := by
  decide

/-- Beispiele für die anderen Arten: Die Jahresvignette 2027 gilt vom 1. Dezember 2026 bis 31. Jänner
    2028; die Zehntagesvignette ab 1. Dezember 2026 bis 10. Dezember; die Eintagesvignette nur am Tag. -/
example :
    (jahresvignette 2027).gueltigAm (tagNr 2026 12 1) = true ∧
    (jahresvignette 2027).gueltigAm (tagNr 2026 11 30) = false ∧
    (jahresvignette 2027).gueltigAm (tagNr 2028 1 31) = true ∧
    (jahresvignette 2027).gueltigAm (tagNr 2028 2 1) = false ∧
    ({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 10) = true ∧
    ({ typ := .zehntages, erster := ⟨2026, 12, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 11) = false ∧
    ({ typ := .eintages, erster := ⟨2026, 12, 5⟩ } : Vignette).gueltigAm (tagNr 2026 12 5) = true ∧
    ({ typ := .eintages, erster := ⟨2026, 12, 5⟩ } : Vignette).gueltigAm (tagNr 2026 12 6) = false := by
  decide

/-- Befund: Die Jahresvignette für 2026 durfte noch als Klebevignette gekauft werden, die für 2027 (gilt ab
    1. Dezember 2026) nur noch digital; ebenso jede ab 1. Dezember 2026 beginnende kürzere Vignette. -/
theorem klebevignette_nur_vor_dezember_2026 :
    (jahresvignette 2026).klebevignetteZulaessig = true ∧
    (jahresvignette 2027).klebevignetteZulaessig = false ∧
    ({ typ := .zehntages, erster := ⟨2026, 11, 30⟩ } : Vignette).klebevignetteZulaessig = true ∧
    ({ typ := .eintages, erster := ⟨2026, 12, 1⟩ } : Vignette).klebevignetteZulaessig = false := by
  decide

/-- Befund: Jede Vignette gilt an ihrem ersten Gültigkeitstag. -/
theorem gilt_am_ersten_tag (v : Vignette) (h : v.erster.toTag ≤ v.letzterTag) :
    v.gueltigAm v.erster.toTag = true := by
  simp [Vignette.gueltigAm, h]

/-! ## Preise (§ 12) -/

/-- Auf volle zehn Cent abrunden. -/
def abrunden10 (cent : Nat) : Nat := cent / 10 * 10

/-- Die Preisgrundlage: Preis der Jahresvignette für mehrspurige Kraftfahrzeuge bis 3,5 Tonnen in Cent
    samt Umsatzsteuer. Er wird jährlich per Verordnung angepasst (§ 12 Abs 5) und ist deshalb ein
    Parameter. -/
structure Preise where
  /-- Jahrespreis für mehrspurige Kraftfahrzeuge bis 3,5 Tonnen in Cent. -/
  jahrMehrspurig : Nat
  deriving DecidableEq, Repr

/-- § 12 Abs 2 Z 2, Abs 3: Preis für mehrspurige Kraftfahrzeuge bis 3,5 Tonnen in Cent. Zweimonats 30 vH,
    Zehntages 12 vH und Eintages 9 vH des Jahrespreises, jeweils auf zehn Cent abgerundet. -/
def preisMehrspurig (p : Preise) : Typ → Nat
  | .jahres => p.jahrMehrspurig
  | .zweimonats => abrunden10 (p.jahrMehrspurig * 30 / 100)
  | .zehntages => abrunden10 (p.jahrMehrspurig * 12 / 100)
  | .eintages => abrunden10 (p.jahrMehrspurig * 9 / 100)

/-- § 12 Abs 2 bis 4: Preis der Vignette in Cent. Einspurige 40 vH des Preises für mehrspurige, jeweils
    auf zehn Cent abgerundet. -/
def preis (p : Preise) (spur : Spurigkeit) (t : Typ) : Nat :=
  match spur with
  | .mehrspurig => preisMehrspurig p t
  | .einspurig => abrunden10 (preisMehrspurig p t * 40 / 100)

/-- Die Preisgrundlage aus § 12 Abs 2 Z 2 BStMG (96,40 Euro; gilt für 2024). -/
def preise2024 : Preise := ⟨9640⟩

/-- Befund: Aus den 96,40 Euro folgen mit Abs 3 und 4 die Preise 38,50 Euro (einspurig, wie in Abs 2 Z 1),
    28,90, 11,50 und 8,60 Euro für Zweimonats-, Zehntages- und Eintagesvignette (mehrspurig). -/
theorem preise_2024 :
    preis preise2024 .mehrspurig .jahres = 9640 ∧ preis preise2024 .einspurig .jahres = 3850 ∧
    preis preise2024 .mehrspurig .zweimonats = 2890 ∧ preis preise2024 .mehrspurig .zehntages = 1150 ∧
    preis preise2024 .mehrspurig .eintages = 860 ∧ preis preise2024 .einspurig .zweimonats = 1150 := by
  decide

/-- Die Preise der Vignettenpreisverordnung 2025 (BGBl. II Nr. 225/2025, § 1: 106,80 Euro mehrspurig, für
    Vignetten ab 1. Dezember 2025; eine Verordnung für 2026 ist nicht kundgemacht). -/
def preise2025 : Preise := ⟨10680⟩

/-- Befund: Aus den 106,80 Euro folgen mit Abs 3 und 4 genau die Preise der §§ 1 bis 4 der Verordnung:
    mehrspurig 106,80 / 32,00 / 12,80 / 9,60 Euro, einspurig 42,70 / 12,80 / 5,10 / 3,80 Euro. -/
theorem preise_vpv_2025 :
    preis preise2025 .mehrspurig .jahres = 10680 ∧ preis preise2025 .mehrspurig .zweimonats = 3200 ∧
    preis preise2025 .mehrspurig .zehntages = 1280 ∧ preis preise2025 .mehrspurig .eintages = 960 ∧
    preis preise2025 .einspurig .jahres = 4270 ∧ preis preise2025 .einspurig .zweimonats = 1280 ∧
    preis preise2025 .einspurig .zehntages = 510 ∧ preis preise2025 .einspurig .eintages = 380 := by
  decide

/-- Befund: Ein höherer Jahrespreis macht keine Vignette billiger. -/
theorem preis_monoton (p q : Preise) (h : p.jahrMehrspurig ≤ q.jahrMehrspurig) (s : Spurigkeit)
    (t : Typ) : preis p s t ≤ preis q s t := by
  have hm : preisMehrspurig p t ≤ preisMehrspurig q t := by
    cases t <;> simp only [preisMehrspurig, abrunden10] <;> omega
  cases s
  · simp only [preis]
    generalize preisMehrspurig p t = x at hm ⊢
    generalize preisMehrspurig q t = y at hm ⊢
    simp only [abrunden10]
    omega
  · exact hm

/-- Befund: Je kürzer die Vignette, desto billiger (Eintages ≤ Zehntages ≤ Zweimonats ≤ Jahres), für
    jeden Jahrespreis und beide Spurigkeiten. -/
theorem kuerzere_vignette_nie_teurer (p : Preise) (s : Spurigkeit) :
    preis p s .eintages ≤ preis p s .zehntages ∧ preis p s .zehntages ≤ preis p s .zweimonats ∧
    preis p s .zweimonats ≤ preis p s .jahres := by
  have h1 : preisMehrspurig p .eintages ≤ preisMehrspurig p .zehntages ∧
      preisMehrspurig p .zehntages ≤ preisMehrspurig p .zweimonats ∧
      preisMehrspurig p .zweimonats ≤ preisMehrspurig p .jahres := by
    simp only [preisMehrspurig, abrunden10]
    omega
  obtain ⟨a, b, c⟩ := h1
  cases s
  · simp only [preis]
    simp only [abrunden10]
    omega
  · exact ⟨a, b, c⟩

/-! ## Ausnahmen (§ 5 Abs 1, § 13 Abs 2) -/

/-- Allgemeine Ausnahmen von der Mautpflicht nach § 5 Abs 1 BStMG. -/
inductive Befreiung where
  /-- Blaulichtfahrzeuge (§ 5 Abs 1 Z 1 mit § 20 Abs 1 Z 4 und Abs 5 KFG, bei Abs 5 nur mit Einhaltung
      der Auflagen). -/
  | blaulicht
  /-- Heeresfahrzeuge (Z 2). -/
  | heer
  /-- PfP-SOFA-Fahrzeuge (Z 3). -/
  | pfpSofa
  /-- Fahrzeuge der Friedenssicherung (Z 4). -/
  | friedenssicherung
  deriving DecidableEq, Repr

/-- § 5 Abs 1 BStMG: Alle diese Fahrzeuge sind von der Mautpflicht ausgenommen. -/
def mautpflichtig (b : Option Befreiung) : Bool := b.isNone

/-- Voraussetzungen der kostenlosen digitalen Jahresvignette nach § 13 Abs 2 Satz 1 BStMG. -/
structure BehindertenpassAnspruch where
  /-- Wohnsitz oder gewöhnlicher Aufenthalt im Inland. -/
  inland : Bool
  /-- Behindertenpass mit Eintragung der Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel oder
      der Blindheit. -/
  eintragung : Bool
  /-- Das Fahrzeug ist auf die Person zugelassen. -/
  aufSieZugelassen : Bool
  deriving DecidableEq, Repr

/-- § 13 Abs 2 Satz 1 BStMG: Anspruch auf eine kostenlose digitale Jahresvignette, nur für ein
    mehrspuriges Kraftfahrzeug bis 3,5 Tonnen. Die Zurverfügungstellung selbst regelt Abs 3 (über die
    Zulassungsstelle). -/
def kostenloseVignette (a : BehindertenpassAnspruch) (f : Kfz) : Bool :=
  a.inland && a.eintragung && a.aufSieZugelassen &&
    decide (f.spurWirksam = .mehrspurig) && decide (f.gesamtmasseKg ≤ 3500)

/-- Befund: Die kostenlose Vignette gibt es nie für ein Fahrzeug, das der fahrleistungsabhängigen Maut
    unterliegt. -/
theorem kostenlos_nur_zeitabhaengig (a : BehindertenpassAnspruch) (f : Kfz)
    (h : kostenloseVignette a f = true) : mautart f = .zeitabhaengig := by
  simp only [kostenloseVignette, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨_, hs⟩, hm⟩ := h
  simp [mautart, hs]
  omega

/-- Beispiele: Anspruch und kein Anspruch (zu schwer; Fahrzeug nicht auf die Person zugelassen). -/
example :
    kostenloseVignette ⟨true, true, true⟩ { spur := .mehrspurig, gesamtmasseKg := 1800 } = true ∧
    kostenloseVignette ⟨true, true, true⟩ { spur := .mehrspurig, gesamtmasseKg := 3600 } = false ∧
    kostenloseVignette ⟨true, true, false⟩ { spur := .mehrspurig, gesamtmasseKg := 1800 } = false ∧
    mautpflichtig (some .heer) = false ∧ mautpflichtig none = true := by
  decide

/-! ## Fahrleistungsabhängige Maut: Staffel nach Achsen (§ 9 Abs 5) -/

/-- § 9 Abs 5 Z 1 bis 3 BStMG: Faktor in vH des Grundtarifs nach der Zahl der Achsen. Weniger als zwei
    Achsen sind in der Staffel nicht genannt (`none`, nicht „kostenlos“). -/
def achsenfaktor (achsen : Nat) : Option Nat :=
  if achsen < 2 then none else if achsen = 2 then some 100 else if achsen = 3 then some 140 else some 210

/-- § 9 Abs 5 letzter Satz: Tarif des Fahrzeugs je Kilometer in hundertstel Cent, nach kaufmännischer
    Rundung. Der Grundtarif für zwei Achsen kommt aus der Verordnung (Parameter). -/
def tarifJeKm (grundtarif : Nat) (achsen : Nat) : Option Nat :=
  (achsenfaktor achsen).map fun f => (grundtarif * f + 50) / 100

/-- Befund: Mehr Achsen sind nie billiger (2 Achsen 100 vH, 3 Achsen 140 vH, ab 4 Achsen 210 vH). -/
theorem achsenfaktor_monoton (a b x y : Nat) (h : a ≤ b) (ha : achsenfaktor a = some x)
    (hb : achsenfaktor b = some y) : x ≤ y := by
  unfold achsenfaktor at ha hb
  repeat' (first | split at ha | split at hb)
  all_goals (simp only [reduceCtorEq, Option.some.injEq] at ha hb; try omega)

/-- Beispiele: Grundtarif 10 000 hundertstel Cent je Kilometer (angenommen, nicht aus dem RIS). -/
example : tarifJeKm 10000 2 = some 10000 ∧ tarifJeKm 10000 3 = some 14000 ∧
    tarifJeKm 10000 4 = some 21000 ∧ tarifJeKm 10000 1 = none := by
  decide

end AustrianLawLean.BStMG.Vignette
