import AustrianLawLean.DSG.Grundrecht

/-!
# Luftfahrtgesetz: Betrieb unbemannter Luftfahrzeuge, Klassen, Einflug, Betreiber (§§ 24f, 24g, 24j Abs 6 und 7, 24k, 24l LFG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Luftfahrtgesetz (LFG, Gesetzesnummer 10011306): § 24f
(`NOR40280129`), § 24g (`NOR40236146`), § 24j (`NOR40280183`, gilt bis 30. März 2027; die kundgemachte Fassung ab 31. März 2027 ist
`NOR40280187`, sie ändert nur Abs 8, siehe `LFG.Registrierung`), § 24k (`NOR40236150`), § 24l (`NOR40236151`).

**Rahmen.** Seit 2021 regelt die Union den Betrieb von Drohnen unmittelbar: Verordnung (EU) 2018/1139, delegierte Verordnung (EU) 2019/945
über unbemannte Luftfahrzeugsysteme und Durchführungsverordnung (EU) 2019/947 über Vorschriften und Verfahren für den Betrieb unbemannter
Luftfahrzeuge (Kategorien „offen“, „speziell“ und „zulassungspflichtig“, Registrierung der Betreiber nach Art 14, geografische UAS-Gebiete
nach Art 15, Modellflugvereinigungen nach Art 16), dazu die Durchführungsverordnung (EU) 2021/664 über den U-Space. Sie stehen nicht im
RIS-Bundesrecht und sind in diesem Paket **nicht modelliert**. Das LFG regelt daneben nur, was national bleibt: die Klassen 1 und 2
(Drohnen, die nicht dem Unionsrecht unterliegen), § 24j (Verweis auf das Unionsrecht, Zuständigkeit, Versicherung, Alter) und
Begleitregeln. Welche Drohne unter Unionsrecht fällt, ist hier ein Parameter (`unterliegtUnionsrecht`).

Zitate:
* **§ 24f Abs 1 LFG:** „Unbemannte Luftfahrzeuge der Klasse 1 sind nicht im Militärdienst verwendete und nicht dem Unionsrecht
  unterliegende unbemannte Fahrzeuge, die selbständig im Fluge verwendet werden können und in direkter, ohne technische Hilfsmittel
  bestehender Sichtverbindung zum Piloten betrieben werden.“
* **§ 24f Abs 2 LFG:** „Unbemannte Luftfahrzeuge der Klasse 1 dürfen nur mit Bewilligung der Austro Control GmbH oder einer auf Grund
  einer Übertragung gemäß § 140b zuständigen Behörde betrieben werden. Diese Bewilligung ist zu erteilen, wenn 1. vom Antragsteller
  glaubhaft gemacht werden kann, dass das unbemannte Luftfahrzeug der Klasse 1 den gemäß § 24h erlassenen Lufttüchtigkeits- und
  Betriebstüchtigkeitsanforderungen entspricht, sowie 2. durch den Betrieb des unbemannten Luftfahrzeuges der Klasse 1 das öffentliche
  Interesse der Sicherheit der Luftfahrt nicht gefährdet sowie keine Lärmbelästigung herbeigeführt wird.“
* **§ 24f Abs 3 Satz 2 LFG:** „Die Bewilligung ist zu widerrufen, wenn einer der Bewilligungsvoraussetzungen nicht oder nicht mehr gegeben
  ist oder gegen Auflagen verstoßen worden ist.“
* **§ 24g Abs 1 LFG:** „Unbemannte Luftfahrzeuge der Klasse 2 sind nicht im Militärdienst verwendete und nicht dem Unionsrecht
  unterliegende unbemannte Fahrzeuge, die selbständig im Fluge verwendet werden können und ohne Sichtverbindung betrieben werden.“
* **§ 24g Abs 2 Satz 1 LFG:** „Für unbemannte Luftfahrzeuge der Klasse 2 sind sämtliche für Zivilluftfahrzeuge und deren Betrieb geltende
  Bestimmungen dieses Bundesgesetzes oder von auf Grund dieses Bundesgesetzes erlassenen Verordnungen anzuwenden.“
* **§ 24j Abs 6 Satz 1 LFG:** „Der Betreiber im Sinne der in Abs. 1 genannten unionsrechtlichen Regelungen muss ein Mindestalter von 18
  Jahren haben.“
* **§ 24k LFG:** „Grenzüberschreitende Einflüge mit unbemannten Luftfahrzeugen der Klasse 1 und 2 in das Bundesgebiet dürfen nur
  durchgeführt werden, wenn diese die österreichische Staatszugehörigkeit besitzen oder die Einflüge auf Grund der in § 24j genannten
  unionsrechtlichen Regelungen zulässig sind oder für diese von der Austro Control GmbH eine Bewilligung erteilt worden ist. Diese
  Bewilligung darf nur erteilt werden, wenn im Herkunftsstaat des Betreibers oder im Registerstaat des unbemannten Luftfahrzeuges
  mindestens die gleichen Anforderungen wie gemäß § 24f und § 24g gestellt werden.“
* **§ 24l LFG:** „Die Zulässigkeit bzw. Genehmigung des Betriebes von unbemannten Luftfahrzeugen der Klasse 1 und 2 gemäß den §§ 24f bis
  24k entbinden die Betreiber bzw. Piloten nicht von ihrer Verpflichtung zur Wahrung der Persönlichkeitsrechte Dritter, wie zB zum Schutz
  personenbezogener Daten nach den Art. 5 ff der Verordnung (EU) 2016/679 […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LFG §24f" --gericht Vwgh` und `--gericht Justiz`, ebenso `"LFG §24j"` und `"Luftfahrtgesetz §24f"`: jeweils 0 Treffer.
Rechtsprechung zu den Klassen 1 und 2, zum Alter des Betreibers oder zum Einflug wurde nicht gefunden. Das Modell folgt dem Wortlaut.

## Annahmen (Lesart)

* **Zuordnung zu Klasse 1 oder 2.** Der Wortlaut kennt „in direkter, ohne technische Hilfsmittel bestehender Sichtverbindung“ (Klasse 1) und „ohne
  Sichtverbindung“ (Klasse 2). Wer nur mit technischem Hilfsmittel (Fernglas, Kamerabild) sieht, erfüllt nach dem Wortlaut keines von beiden;
  das Modell gibt dafür das Ergebnis `Einordnung.luecke`, nicht eine der beiden Klassen. Ob das Ergebnis Klasse 2 sein soll, ist offen.
* **„Ist zu erteilen, wenn“ als „nur, wenn“.** § 24f Abs 2 Satz 2 sagt, die Bewilligung „ist zu erteilen, wenn“ beide Voraussetzungen vorliegen; dass sie sonst zu
  versagen ist, folgt aus dem Zusammenhang (Abs 3 Satz 2: Widerruf bei Wegfall der „Bewilligungsvoraussetzungen“), steht aber nicht wörtlich da (**Lesart**).
* **Parameter.** `unterliegtUnionsrecht`, `militaerdienst` und `selbstaendigImFluge` sind Tatsachen, die das Modell nicht prüft.
  „Glaubhaft gemacht“ und „das öffentliche Interesse der Sicherheit der Luftfahrt nicht gefährdet“ (Abs 2) sind Parameter, keine Berechnung.

## Befunde

* `unionsrecht_vor_klassen`: Fällt eine nicht militärische Drohne unter das Unionsrecht, ist sie weder Klasse 1 noch Klasse 2, gleich, wie
  sie geflogen wird; die Klassen 1 und 2 sind das nationale Restgebiet.
* `sicht_entscheidet`: Bei einer Drohne im nationalen Restgebiet bestimmt allein die Sichtverbindung, ob Klasse 1 oder 2 gilt.
* `bewilligung_nur_bei_beidem`: Die Bewilligung für Klasse 1 ist nur zu erteilen, wenn Lufttüchtigkeit glaubhaft ist **und** Sicherheit und
  Lärm unbedenklich sind; fehlt eines, nennt das Ergebnis den Mangel.
* `betrieb_entbindet_nicht`: Ein nach §§ 24f bis 24k zulässiger Betrieb ist nicht automatisch datenschutzrechtlich zulässig (§ 24l); das
  Modell zeigt es mit `DSG.Grundrecht.verwendungZulaessig` als Beispiel (das Gesetz verweist auf Art 5 ff DSGVO, nicht auf § 1 DSG; siehe unten).
  Monotonie, Bestimmtheitserhalt und Exaktheit von `aufnahme` über `Datum` und `Eingriff` sind bewiesen (`aufnahme_monoton`,
  `aufnahme_bestimmt_bleibt`, `aufnahme_exakt`).
* `einflug_oesterreichisch`: Einflüge mit österreichischer Staatszugehörigkeit brauchen nie eine Bewilligung nach § 24k.

## Nicht modelliert

* Die Lufttüchtigkeits- und Betriebstüchtigkeitsanforderungen (§ 24h, Hinweise der Behörde), Auflagen und Befristungen, unbemannte Wetter- und
  Forschungsballone (§ 24i), die Kategorien des Unionsrechts, Registrierung und Versicherung (siehe `LFG.Registrierung` und `LFG.Versicherung`),
  das Kompetenzniveau von Fernpiloten (§ 24j Abs 7: Parameter in `fernpilotOffen`), Datenschutz im Einzelnen (die DSGVO ist nicht modelliert; das
  Beispiel verwendet § 1 DSG als Stellvertreter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LFG.Betrieb

/-! ## § 24f Abs 1, § 24g Abs 1: Klassen -/

/-- Sichtverbindung zum Piloten (§ 24f Abs 1, § 24g Abs 1). -/
inductive Sicht where
  /-- „in direkter, ohne technische Hilfsmittel bestehender Sichtverbindung“ (Klasse 1). -/
  | direktOhneHilfsmittel
  /-- Sichtverbindung nur durch ein technisches Hilfsmittel (Fernglas, Kamerabild): vom Wortlaut keiner Klasse zugeordnet. -/
  | nurMitHilfsmittel
  /-- „ohne Sichtverbindung“ (Klasse 2). -/
  | keine
  deriving DecidableEq, Repr

/-- Eine Drohne mit den Tatsachen, die § 24f Abs 1 und § 24g Abs 1 verwenden. -/
structure Fluggeraet where
  /-- „selbständig im Fluge verwendet werden können“. -/
  selbstaendigImFluge : Bool
  /-- „im Militärdienst verwendet“. -/
  militaerdienst : Bool
  /-- „dem Unionsrecht unterliegend“ (Parameter, siehe Dateikopf). -/
  unterliegtUnionsrecht : Bool
  /-- Sichtverbindung zum Piloten. -/
  sicht : Sicht
  deriving DecidableEq, Repr

/-- Wohin die Drohne nach § 24f Abs 1 und § 24g Abs 1 gehört. -/
inductive Einordnung where
  /-- Klasse 1 (§ 24f Abs 1). -/
  | klasse1
  /-- Klasse 2 (§ 24g Abs 1). -/
  | klasse2
  /-- Nicht Klasse 1 oder 2, weil sie dem Unionsrecht unterliegt (§ 24j Abs 1). -/
  | unionsrechtlich
  /-- Nicht Klasse 1 oder 2, weil sie im Militärdienst verwendet wird. -/
  | militaer
  /-- Nicht Klasse 1 oder 2, weil sie nicht selbständig im Fluge verwendet werden kann. -/
  | nichtSelbstaendig
  /-- Lücke: Sichtverbindung nur mit Hilfsmittel; weder Klasse 1 noch Klasse 2 nach dem Wortlaut. -/
  | luecke
  deriving DecidableEq, Repr

/-- § 24f Abs 1 und § 24g Abs 1 LFG: Einordnung nach Militärdienst, Unionsrecht, Selbständigkeit und Sichtverbindung. -/
def einordnung (g : Fluggeraet) : Einordnung :=
  if g.militaerdienst then .militaer
  else if g.unterliegtUnionsrecht then .unionsrechtlich
  else if !g.selbstaendigImFluge then .nichtSelbstaendig
  else
    match g.sicht with
    | .direktOhneHilfsmittel => .klasse1
    | .keine => .klasse2
    | .nurMitHilfsmittel => .luecke

/-- Befund: Eine nicht militärische Drohne, die dem Unionsrecht unterliegt, ist nie Klasse 1 oder 2, gleich welche Sicht. -/
theorem unionsrecht_vor_klassen (g : Fluggeraet) (hm : g.militaerdienst = false) (hu : g.unterliegtUnionsrecht = true) :
    einordnung g = .unionsrechtlich := by
  simp [einordnung, hm, hu]

/-- Befund: Bei einer nicht militärischen, selbständig fliegenden Drohne im nationalen Restgebiet entscheidet die Sichtverbindung über die
    Klasse: direkt ohne Hilfsmittel Klasse 1, keine Sicht Klasse 2. -/
theorem sicht_entscheidet (g : Fluggeraet) (hm : g.militaerdienst = false) (hu : g.unterliegtUnionsrecht = false)
    (hs : g.selbstaendigImFluge = true) :
    (g.sicht = .direktOhneHilfsmittel → einordnung g = .klasse1) ∧ (g.sicht = .keine → einordnung g = .klasse2) := by
  constructor <;> intro h <;> simp [einordnung, hm, hu, hs, h]

/-! ## Rechtsfolge der Einordnung -/

/-- Welcher Regelungsbereich greift nach der Einordnung? -/
inductive Regime where
  /-- Bewilligung der Austro Control GmbH nach § 24f Abs 2. -/
  | bewilligungAustroControl
  /-- Alle Bestimmungen für Zivilluftfahrzeuge nach § 24g Abs 2. -/
  | zivilluftfahrzeugRecht
  /-- Unionsrecht (§ 24j Abs 1); in diesem Modell nicht modelliert. -/
  | unionsrecht
  /-- Von §§ 24f und 24g nicht geregelt (Militär, nicht selbständig, Lücke). -/
  | nichtVonDiesenParagraphenGeregelt
  deriving DecidableEq, Repr

/-- § 24f Abs 2, § 24g Abs 2, § 24j Abs 1 LFG: Regelungsbereich je Einordnung. -/
def regime : Einordnung → Regime
  | .klasse1 => .bewilligungAustroControl
  | .klasse2 => .zivilluftfahrzeugRecht
  | .unionsrechtlich => .unionsrecht
  | _ => .nichtVonDiesenParagraphenGeregelt

/-! ## § 24f Abs 2 und 3: Bewilligung für Klasse 1 -/

/-- Ergebnis der Prüfung der Bewilligungsvoraussetzungen des § 24f Abs 2. -/
inductive Bewilligung where
  /-- Beide Voraussetzungen sind erfüllt: die Bewilligung ist zu erteilen. -/
  | zuErteilen
  /-- Z 1 fehlt: Die Lufttüchtigkeit und Betriebstüchtigkeit ist nicht glaubhaft gemacht. -/
  | fehltLufttuechtigkeit
  /-- Z 2 fehlt: Sicherheit der Luftfahrt gefährdet oder Lärmbelästigung. -/
  | fehltSicherheitOderLaermschutz
  /-- Beide Voraussetzungen fehlen. -/
  | fehltBeides
  deriving DecidableEq, Repr

/-- § 24f Abs 2 Satz 2 LFG: die Bewilligung ist zu erteilen, wenn Z 1 (Entsprechen der Anforderungen glaubhaft gemacht) und Z 2 (keine
    Gefährdung, keine Lärmbelästigung) erfüllt sind. Dass fehlende Voraussetzungen zur Versagung führen, ergibt sich aus Abs 3 Satz 2
    („Bewilligungsvoraussetzungen“, Widerruf bei Wegfall). -/
def bewilligung (lufttuechtigGlaubhaft sicherheitUndLaermOk : Bool) : Bewilligung :=
  match lufttuechtigGlaubhaft, sicherheitUndLaermOk with
  | true, true => .zuErteilen
  | false, true => .fehltLufttuechtigkeit
  | true, false => .fehltSicherheitOderLaermschutz
  | false, false => .fehltBeides

/-- Befund: Die Bewilligung ist nur zu erteilen, wenn beide Voraussetzungen vorliegen. -/
theorem bewilligung_nur_bei_beidem (a b : Bool) :
    bewilligung a b = .zuErteilen ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> simp [bewilligung]

/-- § 24f Abs 3 Satz 2 LFG: Die Bewilligung ist zu widerrufen, wenn eine Bewilligungsvoraussetzung nicht oder nicht mehr gegeben ist oder
    gegen Auflagen verstoßen worden ist. -/
def widerruf (voraussetzungenGegeben auflagenEingehalten : Bool) : Bool :=
  !voraussetzungenGegeben || !auflagenEingehalten

/-- Befund: Widerrufen werden muss genau dann nicht, wenn die Voraussetzungen weiter vorliegen und die Auflagen eingehalten sind. -/
theorem kein_widerruf_nur_wenn_alles_stimmt (v a : Bool) : widerruf v a = false ↔ v = true ∧ a = true := by
  cases v <;> cases a <;> simp [widerruf]

/-- Ergebnis zu § 24f Abs 2 Satz 1 (Betrieb einer Klasse-1-Drohne). -/
inductive Klasse1Betrieb where
  /-- Keine Bewilligung: der Betrieb ist nach Abs 2 Satz 1 nicht zulässig. -/
  | bewilligungFehlt
  /-- Bewilligung liegt vor: Abs 2 Satz 1 ist erfüllt (weitere Vorschriften, etwa die Luftverkehrsregeln, bleiben). -/
  | bewilligtErfuellt
  /-- Keine Drohne der Klasse 1: § 24f Abs 2 gilt nicht. -/
  | nichtKlasse1
  deriving DecidableEq, Repr

/-- § 24f Abs 2 Satz 1 LFG: Klasse-1-Drohnen dürfen nur mit Bewilligung betrieben werden. -/
def betriebKlasse1 (e : Einordnung) (hatBewilligung : Bool) : Klasse1Betrieb :=
  if e = .klasse1 then (if hatBewilligung then .bewilligtErfuellt else .bewilligungFehlt) else .nichtKlasse1

/-! ## § 24k: grenzüberschreitende Einflüge -/

/-- Ergebnis zu § 24k Satz 1. -/
inductive Einflug where
  /-- Der Einflug ist zulässig (österreichische Staatszugehörigkeit, unionsrechtlich zulässig oder bewilligt). -/
  | zulaessig
  /-- Keine der drei Voraussetzungen: der Einflug ist unzulässig, solange keine Bewilligung erteilt ist. -/
  | unzulaessigOhneBewilligung
  deriving DecidableEq, Repr

/-- § 24k Satz 1 LFG: Einflug nur mit österreichischer Staatszugehörigkeit, auf Grund des Unionsrechts zulässig oder mit Bewilligung der Austro
    Control GmbH. -/
def einflug (oesterreichisch unionsrechtlichZulaessig bewilligt : Bool) : Einflug :=
  if oesterreichisch || unionsrechtlichZulaessig || bewilligt then .zulaessig else .unzulaessigOhneBewilligung

/-- § 24k Satz 2 LFG: Die Bewilligung darf nur erteilt werden, wenn im Herkunftsstaat des Betreibers oder im Registerstaat mindestens die gleichen
    Anforderungen wie nach §§ 24f und 24g gelten. -/
def bewilligungErteilbar (herkunftsOderRegisterstaatMindestensGleich : Bool) : Bool :=
  herkunftsOderRegisterstaatMindestensGleich

/-- Befund: Einflüge mit österreichischer Staatszugehörigkeit sind immer zulässig, auch ohne Bewilligung und ohne Unionsrecht. -/
theorem einflug_oesterreichisch (u b : Bool) : einflug true u b = .zulaessig := by
  simp [einflug]

/-- Beispiele: Ausländische Drohne ohne Unionsrecht und ohne Bewilligung: unzulässig; mit Bewilligung oder nach Unionsrecht: zulässig;
    die Bewilligung gibt es nur bei gleichen Anforderungen im Herkunftsstaat. -/
theorem einflug_beispiele :
    einflug false false false = .unzulaessigOhneBewilligung ∧ einflug false false true = .zulaessig ∧
    einflug false true false = .zulaessig ∧ bewilligungErteilbar false = false ∧ bewilligungErteilbar true = true := by
  decide

/-! ## § 24j Abs 6 und 7: Betreiber und Fernpilot -/

/-- § 24j Abs 6 Satz 1 LFG: das Mindestalter des Betreibers, 18 Jahre. -/
def betreiberMindestalter : Nat := 18

/-- § 24j Abs 6 Satz 1 LFG: Der Betreiber im Sinn der unionsrechtlichen Regelungen muss mindestens 18 Jahre alt sein. -/
def betreiberAlterOk (alterInJahren : Nat) : Bool := decide (betreiberMindestalter ≤ alterInJahren)

/-- Befund: Wer als Betreiber zugelassen ist, bleibt es mit jedem weiteren Lebensjahr. -/
theorem alter_monoton (a b : Nat) (h : a ≤ b) : betreiberAlterOk a = true → betreiberAlterOk b = true := by
  simp only [betreiberAlterOk, decide_eq_true_eq]
  omega

/-- § 24j Abs 7 LFG: In der „offenen“ Kategorie dürfen Fernpiloten nur fliegen, wenn ihr Kompetenzniveau den Vorgaben des Unionsrechts
    mindestens gleichwertig ist (Parameter: das Kompetenzniveau wird nicht modelliert). -/
def fernpilotOffen (kompetenzMindestensGleichwertig : Bool) : Bool := kompetenzMindestensGleichwertig

/-! ## § 24l: Persönlichkeitsrechte -/

/-- Ergebnis der Gesamtprüfung einer Aufnahme mit einer Drohne. -/
inductive Aufnahme where
  /-- Schon der Betrieb ist nach §§ 24f bis 24k nicht zulässig. -/
  | betriebUnzulaessig
  /-- Der Betrieb ist zulässig, aber die Aufnahme verletzt die Rechte Dritter (§ 24l). -/
  | persoenlichkeitsrechteVerletzt
  /-- Der Betrieb ist zulässig, aber die datenschutzrechtliche Beurteilung ist offen (AP 177). -/
  | datenschutzOffen
  /-- Betrieb und Aufnahme sind nach diesem Modell zulässig. -/
  | zulaessig
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Aufnahme`: `datenschutzOffen` wird durch jedes bestimmte Ergebnis verfeinert. -/
def Aufnahme.Verfeinert (a b : Aufnahme) : Prop :=
  a = .datenschutzOffen ∨ a = b

/-- § 24l LFG als Beispiel: Zulässiger Betrieb und Wahrung der Persönlichkeitsrechte Dritter sind getrennt zu prüfen. Die Beurteilung des
    Datenschutzes verwendet hier `DSG.Grundrecht.verwendungZulaessig` (§ 1 Abs 1 und 2 DSG), stellvertretend für die Pflichten, auf die § 24l
    verweist (Art 5 ff DSGVO). Weil `verwendungZulaessig` exakt ist, liefert `aufnahme` bei feststehender Rechtfertigung (etwa `zustimmung = ja`)
    auch bei offenem `Datum` unmittelbar `zulaessig` und bei echter Unentschiedenheit ehrlich `datenschutzOffen`, nie voreilig `zulaessig`. -/
def aufnahme (betriebZulaessig : Bool) (d : DSG.Grundrecht.Datum) (e : DSG.Grundrecht.Eingriff) : Aufnahme :=
  if !betriebZulaessig then .betriebUnzulaessig
  else match DSG.Grundrecht.verwendungZulaessig d e with
    | .ja => .zulaessig
    | .nein => .persoenlichkeitsrechteVerletzt
    | .offen => .datenschutzOffen

/-- **Satz (Monotonie, `aufnahme`, AP 177).** -/
theorem aufnahme_monoton (betriebZulaessig : Bool) {d d' : DSG.Grundrecht.Datum}
    {e e' : DSG.Grundrecht.Eingriff} (hd : d.Verfeinert d') (he : e.Verfeinert e') :
    Aufnahme.Verfeinert (aufnahme betriebZulaessig d e) (aufnahme betriebZulaessig d' e') := by
  have hv := DSG.Grundrecht.verwendungZulaessig_monoton hd he
  unfold aufnahme
  cases betriebZulaessig
  · exact Or.inr rfl
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    cases h1 : DSG.Grundrecht.verwendungZulaessig d e <;>
      cases h2 : DSG.Grundrecht.verwendungZulaessig d' e' <;>
      simp_all [Aufnahme.Verfeinert, Grundlagen.Wertung.Wertung.Verfeinert]

/-- **Satz (bestimmt bleibt bestimmt, `aufnahme`, AP 177).** -/
theorem aufnahme_bestimmt_bleibt (betriebZulaessig : Bool) {d d' : DSG.Grundrecht.Datum}
    {e e' : DSG.Grundrecht.Eingriff} (hd : d.Verfeinert d') (he : e.Verfeinert e')
    (hb : aufnahme betriebZulaessig d e ≠ .datenschutzOffen) :
    aufnahme betriebZulaessig d' e' = aufnahme betriebZulaessig d e := by
  rcases aufnahme_monoton betriebZulaessig hd he with ho | heq
  · exact absurd ho hb
  · exact heq.symm

/-- **Satz (Exaktheit, `aufnahme`, AP 177):** Liefert `aufnahme betriebZulaessig d e` den Ausgang
    `datenschutzOffen`, so existieren zwei vollständig entschiedene Verfeinerungspaare `(d1, e1)` und
    `(d2, e2)` mit den Ergebnissen `zulaessig` und `persoenlichkeitsrechteVerletzt`. -/
theorem aufnahme_exakt (betriebZulaessig : Bool) (d : DSG.Grundrecht.Datum) (e : DSG.Grundrecht.Eingriff)
    (ho : aufnahme betriebZulaessig d e = .datenschutzOffen) :
    ∃ d1 d2 : DSG.Grundrecht.Datum, ∃ e1 e2 : DSG.Grundrecht.Eingriff,
      d.Verfeinert d1 ∧ d.Verfeinert d2 ∧ e.Verfeinert e1 ∧ e.Verfeinert e2 ∧
      d1.entschieden ∧ d2.entschieden ∧ e1.entschieden ∧ e2.entschieden ∧
      aufnahme betriebZulaessig d1 e1 = .zulaessig ∧
      aufnahme betriebZulaessig d2 e2 = .persoenlichkeitsrechteVerletzt := by
  cases betriebZulaessig
  · simp [aufnahme] at ho
  · have hvo : DSG.Grundrecht.verwendungZulaessig d e = .offen := by
      unfold aufnahme at ho
      cases hv : DSG.Grundrecht.verwendungZulaessig d e <;> simp_all
    obtain ⟨d1, d2, e1, e2, hd1, hd2, he1, he2, hed1, hed2, hee1, hee2, hv1, hv2⟩ :=
      DSG.Grundrecht.verwendungZulaessig_exakt d e hvo
    exact ⟨d1, d2, e1, e2, hd1, hd2, he1, he2, hed1, hed2, hee1, hee2,
      by simp [aufnahme, hv1], by simp [aufnahme, hv2]⟩

/-- Befund (§ 24l): Ein zulässiger Betrieb schließt eine Verletzung der Persönlichkeitsrechte nicht aus. -/
theorem betrieb_entbindet_nicht :
    aufnahme true DSG.Grundrecht.beispielDatum { DSG.Grundrecht.beispielPrivat with zustimmung := .nein }
      = .persoenlichkeitsrechteVerletzt := by
  decide

/-- Beispiele: jeder Ausgang von `aufnahme` (einschließlich `datenschutzOffen` und der exakten Freigabe bei
    Zustimmung trotz offenem `Datum`) kommt vor. -/
theorem aufnahme_beispiele :
    aufnahme false DSG.Grundrecht.beispielDatum DSG.Grundrecht.beispielPrivat = .betriebUnzulaessig ∧
    aufnahme false {} { eingreifer := .privat } = .betriebUnzulaessig ∧
    aufnahme true DSG.Grundrecht.beispielDatum { DSG.Grundrecht.beispielPrivat with zustimmung := .nein }
      = .persoenlichkeitsrechteVerletzt ∧
    aufnahme true {} { eingreifer := .privat } = .datenschutzOffen ∧
    aufnahme true DSG.Grundrecht.beispielDatum { eingreifer := .privat } = .datenschutzOffen ∧
    aufnahme true {} { eingreifer := .privat, zustimmung := .ja } = .zulaessig ∧
    aufnahme true DSG.Grundrecht.beispielDatum DSG.Grundrecht.beispielPrivat = .zulaessig ∧
    aufnahme true { allgemeinVerfuegbar := .ja } { eingreifer := .privat } = .zulaessig := by
  decide

/-! ## Beispiele zu §§ 24f, 24g -/

/-- Beispiele: jede Einordnung kommt vor. Dieselbe Drohne wird Klasse 1 bei direkter Sicht und Klasse 2 ohne Sicht; fällt sie unter Unionsrecht,
    gilt keine der beiden; im Militärdienst auch nicht; mit Hilfsmittel besteht die Lücke. -/
theorem einordnung_beispiele :
    einordnung ⟨true, false, false, .direktOhneHilfsmittel⟩ = .klasse1 ∧
    einordnung ⟨true, false, false, .keine⟩ = .klasse2 ∧
    einordnung ⟨true, false, true, .direktOhneHilfsmittel⟩ = .unionsrechtlich ∧
    einordnung ⟨true, true, false, .keine⟩ = .militaer ∧
    einordnung ⟨false, false, false, .keine⟩ = .nichtSelbstaendig ∧
    einordnung ⟨true, false, false, .nurMitHilfsmittel⟩ = .luecke ∧
    regime .klasse1 = .bewilligungAustroControl ∧ regime .klasse2 = .zivilluftfahrzeugRecht ∧
    regime .unionsrechtlich = .unionsrecht ∧ regime .luecke = .nichtVonDiesenParagraphenGeregelt := by
  decide

/-- Beispiele zur Bewilligung und zum Betrieb der Klasse 1: jeder Ausgang kommt vor; ein 18-Jähriger darf Betreiber sein, ein 17-Jähriger nicht. -/
theorem klasse1_beispiele :
    bewilligung true true = .zuErteilen ∧ bewilligung false true = .fehltLufttuechtigkeit ∧
    bewilligung true false = .fehltSicherheitOderLaermschutz ∧ bewilligung false false = .fehltBeides ∧
    widerruf true true = false ∧ widerruf true false = true ∧ widerruf false true = true ∧
    betriebKlasse1 .klasse1 false = .bewilligungFehlt ∧ betriebKlasse1 .klasse1 true = .bewilligtErfuellt ∧
    betriebKlasse1 .klasse2 false = .nichtKlasse1 ∧
    betreiberAlterOk 17 = false ∧ betreiberAlterOk 18 = true ∧ fernpilotOffen true = true := by
  decide

end AustrianLawLean.LFG.Betrieb
