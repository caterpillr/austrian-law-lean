import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VBG.Entgeltschemata

/-!
# Vertragsbedienstete des Bundes: Überleitung in die Entlohnungsschemata v und h, Verwendungsbezeichnungen (§§ 88, 89, 89a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 88 (`NOR12116864`), § 89 (`NOR40249750`), § 89a (`NOR40230514`).

Personenkreis: Vertragsbedienstete des Bundes der Entlohnungsschemata I und II (Gruppen a bis e und p 1 bis p 5). Beamtinnen und Beamte, Landes- und
Gemeindebedienstete und das Schema K sind nicht erfasst.

Zitate:
* **§ 88 VBG:** „Einstufungen auf Planstellen der Entlohnungsschemata I und II sind nach Ablauf des 31. Dezember 1998 nur mehr für Vertragsbedienstete zulässig, die einem dieser beiden Schemata bereits angehören.“
* **§ 89 Abs 1 Satz 1 und 2 VBG:** „Ein Vertragsbediensteter, der einer der Entlohnungsgruppen a bis e oder p 1 bis p 5 angehört, kann durch schriftliche Erklärung seine Überleitung in die Entlohnungsschemata v oder h bewirken. Eine solche schriftliche Erklärung kann rechtswirksam frühestens am 1. Juli 2002 abgegeben werden.“
* **§ 89 Abs 2 Satz 1 VBG:** „Die Überleitung in die Entlohnungsschemata v und h auf Grund einer nach Abs. 1 abgegebenen Erklärung wird mit dem Monatsersten wirksam, der der Abgabe der Erklärung folgt.“
* **§ 89 Abs 7 Z 2 VBG:** „der Vertragsbedienstete innerhalb dreier Monate ab der Bekanntgabe der für ihn nach Z 1 im neuen Schema tatsächlich maßgebenden Umstände die schriftliche Erklärung widerruft.“
* **§ 89 Abs 8 Satz 2 VBG:** „Gegen eine solche Bundesforderung kann guter Glaube nicht eingewendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: RIS Justiz, Rechtssätze zu §§ 88, 89 und 89a VBG. Zu §§ 88 und 89a kein Treffer. Zu § 89 ein Rechtssatz:
* **RS0117627** (8 ObA 190/02b): ergangen zum Bundesmuseen-Gesetz (Rechtswahrung und Verweis auf das VBG), nebenbei: »Für Vertragsbedienstete der Entlohnungsgruppe a bis e oder p 1 bis p 5 besteht die nunmehr unbefristete Möglichkeit, ab 1.7.2002 in die Entlohnungsschemata v oder h zu wechseln«. Deckt sich mit § 89 Abs 1; die weiteren Aussagen (Pensionskasse, Sonderverträge) betreffen andere Fragen und werden nicht verwendet.

VwGH und VfGH nicht abgefragt.

## Annahmen

* § 89 Abs 7 Z 1: „andere Entlohnungsgruppe“ ist auf die Mitteilung vor der Erklärung bezogen.
* § 89 Abs 7 Z 2: Zugang der Erklärung beim Dienstgeber; das Ende rückt wie bei Erklärungen im Zivilrecht (§ 903 ABGB, Art 5 Europäisches Fristenübereinkommen). Ein Widerruf vor der Bekanntgabe bleibt offen.
* § 89 Abs 4: Die 18 Monate werden vom Wirksamkeitsbeginn an gerechnet, ohne Verschiebung (Pflicht des Dienstgebers).
* § 89 Abs 6: Die Gruppen h1 bis h5 sind als Zahlen 1 bis 5 geführt; h1 ist die höchste.

## Mutation

Überlebt ist `<` gegen `≤` beim Filtern der niedrigeren h-Gruppen: gleichwertig, weil die eigene Gruppe davor schon behandelt ist.

## Nicht modelliert

@nicht-modelliert 10008115/p89/abs2/satz2: Anmerkung des RIS zum aufgehobenen Abs 3
@nicht-modelliert 10008115/p89/abs11: Übergang 2002 für Erklärungen auf Grund der Fassung bis 31. Dezember 2001; abgeschlossen
* Welche Entlohnungsgruppe der Verwendung entspricht (Abs 5) und welche Einstufungserfordernisse des § 65 Abs 6 erfüllt sind, ist Eingabe; die Verwendungsbezeichnungen-Verordnung nach § 140 Abs 4 BDG (Abs 2 des § 89a) ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 88, 89, 89a VBG (Überleitung in v und h, Widerruf, Verwendungsbezeichnungen), OGH RS0117627 | `vbg_ueberleitung_frist_drei_monate`, `vbg_h_ueberleitung_nie_hoeher`

namespace AustrianLawLean.VBG.Ueberleitung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VBG.Entgeltschemata (Zulagengruppe GruppeEins GruppeZwei)

/-- § 88: Einstufung auf eine Planstelle der Schemata I und II nach dem 31. Dezember 1998: für wen keinem dieser Schemata angehört, nein; sonst offen
    (die Vorschrift nennt nur eine notwendige Bedingung). Bis Ende 1998 offen.
    @key 10008115/p88/t1 -/
def einstufungIundIIZulaessig (tag : Datum) (gehoertSchemaIoderII : Bool) : Wertung :=
  if Datum.le tag ⟨1998, 12, 31⟩ then .offen else if gehoertSchemaIoderII then .offen else .nein

example : einstufungIundIIZulaessig ⟨1999, 1, 1⟩ false = .nein ∧ einstufungIundIIZulaessig ⟨1998, 12, 31⟩ false = .offen ∧
    einstufungIundIIZulaessig ⟨2027, 1, 2⟩ true = .offen ∧ einstufungIundIIZulaessig ⟨2027, 1, 2⟩ false = .nein := by decide

/-- § 89 Abs 1 und 10: Kann überhaupt übergeleitet werden? `gruppe`: Entlohnungsgruppe in I oder II (`none`: anderes Schema). `schemaKOderE`:
    Verwendung, die dem Schema K oder bei Beamten dem E-Schema zuzuordnen ist (Z 1); `uoMilitaerisch`: Unteroffiziersfunktion nach § 61 Abs 15 WG 2001
    auf militärischem Arbeitsplatz (Z 2); `beamterKarenziert`: Bundesbeamter mit Sondervertrag, karenziert (Z 3).
    @key 10008115/p89/abs1/satz1 @key 10008115/p89/abs10/satz1 @key 10008115/p89/abs10/z1 @key 10008115/p89/abs10/z2
    @key 10008115/p89/abs10/z3 -/
def ueberleitungMoeglich (gruppe : Option Zulagengruppe) (schemaKOderE uoFunktion militaerischerArbeitsplatz beamterKarenziert : Bool) : Bool :=
  gruppe.isSome && !schemaKOderE && !(uoFunktion && militaerischerArbeitsplatz) && !beamterKarenziert

/-- § 89 Abs 1: Ist die Erklärung rechtswirksam? Möglich, schriftlich, ohne Bedingung und nicht vor dem 1. Juli 2002.
    @key 10008115/p89/abs1/satz2 @key 10008115/p89/abs1/satz3 -/
def erklaerungWirksam (moeglich schriftlich bedingung : Bool) (abgegeben : Datum) : Bool :=
  moeglich && schriftlich && !bedingung && Datum.le ⟨2002, 7, 1⟩ abgegeben

example : ueberleitungMoeglich (some (.eins .a)) false false false false = true ∧ ueberleitungMoeglich (some (.zwei .p5)) false true false false = true ∧
    ueberleitungMoeglich (some (.eins .b)) false false true false = true ∧ ueberleitungMoeglich none false false false false = false ∧
    ueberleitungMoeglich (some (.eins .a)) true false false false = false ∧ ueberleitungMoeglich (some (.eins .a)) false true true false = false ∧
    ueberleitungMoeglich (some (.eins .a)) false false false true = false ∧ erklaerungWirksam true true false ⟨2002, 7, 1⟩ = true ∧
    erklaerungWirksam true true false ⟨2002, 6, 30⟩ = false ∧ erklaerungWirksam true false false ⟨2027, 1, 5⟩ = false ∧
    erklaerungWirksam true true true ⟨2027, 1, 5⟩ = false ∧ erklaerungWirksam false true false ⟨2027, 1, 5⟩ = false := by decide

/-- § 89 Abs 2: Wirksam mit dem Monatsersten, der der Abgabe folgt (auch bei Abgabe an einem Monatsersten erst mit dem nächsten).
    @key 10008115/p89/abs2/satz1 -/
def wirksamAb (abgegeben : Datum) : Datum := plusMonate ⟨abgegeben.jahr, abgegeben.monat, 1⟩ 1

example : wirksamAb ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ ∧ wirksamAb ⟨2027, 3, 31⟩ = ⟨2027, 4, 1⟩ ∧ wirksamAb ⟨2027, 12, 15⟩ = ⟨2028, 1, 1⟩ := by decide

/-- § 89 Abs 4: Bis wann die Ausbildung nach § 67 abschließbar sein muss (18 Monate ab Wirksamwerden), wenn der Dienstgeber sie anzubieten hat:
    laufendes Dienstverhältnis schon am 31. Dezember 1998 und noch keine Ausbildung. `none`: diese Pflicht besteht nicht. Für diesen Kreis ist
    auch § 4 Abs 2 Z 12 nicht anzuwenden.
    @key 10008115/p89/abs4/satz1 @key 10008115/p89/abs4/satz2 -/
def ausbildungBis (dienstverhaeltnisSchonEnde1998 ausbildungVorhanden : Bool) (wirksam : Datum) : Option Datum :=
  if dienstverhaeltnisSchonEnde1998 && !ausbildungVorhanden then some (plusMonate wirksam 18) else none

example : ausbildungBis true false ⟨2027, 2, 1⟩ = some ⟨2028, 8, 1⟩ ∧ ausbildungBis true true ⟨2027, 2, 1⟩ = none ∧
    ausbildungBis false false ⟨2027, 2, 1⟩ = none := by decide

/-- § 89 Abs 5 und 6: Überleitung in eine Entlohnungsgruppe des Schemas h. `verwendung`: Gruppe, der die am Wirksamkeitstag dauernd betraute
    Verwendung entspricht (1 bis 5); `erfuellt`: Gruppen, deren Einstufungserfordernisse (bei h2 die Ernennungserfordernisse) erfüllt sind. Ergebnis:
    Gruppe und (nur beim Fall h1/h2) die Bewertungsgruppe. Erfüllt er die Erfordernisse der eigenen Gruppe nicht, die höchste niedrigere, deren
    Erfordernisse erfüllt sind. `none`: keine, der Text sagt nichts. Für v gilt Abs 5 Satz 1 ohne diese Prüfung.
    @key 10008115/p89/abs5/satz1 @key 10008115/p89/abs5/satz2 @key 10008115/p89/abs6/satz1 @key 10008115/p89/abs6/satz2
    @key 10008115/p89/abs6/satz3 @key 10008115/p89/abs6/satz4 -/
def hUeberleitung (verwendung : Nat) (erfuellt : List Nat) : Option (Nat × Option Nat) :=
  if erfuellt.contains verwendung then some (verwendung, none)
  else match (erfuellt.filter (fun g => decide (verwendung < g))).min? with
    | some g => some (g, if verwendung = 1 ∧ g = 2 then some 3 else none)
    | none => none

/-- Befund: Die Überleitung führt nie in eine höhere Gruppe, als der Verwendung entspricht. -/
theorem vbg_h_ueberleitung_nie_hoeher (v g : Nat) (b : Option Nat) (l : List Nat) (h : hUeberleitung v l = some (g, b)) : v ≤ g := by
  unfold hUeberleitung at h
  split at h
  · simp only [Option.some.injEq, Prod.mk.injEq] at h
    omega
  · split at h
    · rename_i m hm
      simp only [Option.some.injEq, Prod.mk.injEq] at h
      have := List.min?_mem hm
      simp only [List.mem_filter, decide_eq_true_eq] at this
      omega
    · cases h

example : hUeberleitung 1 [1, 2] = some (1, none) ∧ hUeberleitung 1 [2, 4] = some (2, some 3) ∧ hUeberleitung 1 [4, 3] = some (3, none) ∧
    hUeberleitung 2 [1, 3] = some (3, none) ∧ hUeberleitung 3 [4, 5] = some (4, none) ∧ hUeberleitung 3 [1, 2] = none ∧
    hUeberleitung 2 [] = none := by decide

/-- § 89 Abs 7 Z 2: Letzter Tag für den Widerruf: drei Monate ab Bekanntgabe. -/
def widerrufBis (bekanntgabe : Datum) : Ende :=
  Fristfunktion.zivilrecht.ende argKalender (plusMonate bekanntgabe 3).toTag

/-- § 89 Abs 7 Z 2: Ist der Widerruf rechtzeitig? Vor der Bekanntgabe offen.
    @key 10008115/p89/abs7/z2 -/
def widerrufRechtzeitig (bekanntgabe widerruf : Datum) : Wertung :=
  if Datum.lt widerruf bekanntgabe then .offen else (widerrufBis bekanntgabe).rechtzeitig widerruf.toTag

/-- § 89 Abs 7: Tritt die Erklärung rückwirkend außer Kraft? Bei gleich gebliebenem Arbeitsplatz andere Entlohnungsgruppe, geringere oder entgegen der
    Mitteilung keine Funktionszulage (Z 1), und rechtzeitiger Widerruf (Z 2).
    @key 10008115/p89/abs7/satz1 @key 10008115/p89/abs7/z1/lita @key 10008115/p89/abs7/z1/litb -/
def erklaerungAusserKraft (arbeitsplatzGleich andereGruppe geringereFunktionszulage keineFunktionszulageEntgegenMitteilung : Bool)
    (widerruf : Wertung) : Wertung :=
  if arbeitsplatzGleich && (andereGruppe || geringereFunktionszulage || keineFunktionszulageEntgegenMitteilung) then widerruf else .nein

set_option maxRecDepth 100000 in
/-- Befund: Wer am 10. März 2027 die maßgebenden Umstände erfährt, kann bis 10. Juni widerrufen, danach nicht mehr. -/
theorem vbg_ueberleitung_frist_drei_monate :
    widerrufRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ = .ja ∧ widerrufRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 6, 11⟩ = .nein ∧
    widerrufRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .offen ∧ widerrufRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja := by
  decide +kernel

set_option maxRecDepth 100000 in
/-- Ende am Samstag (12. Juni 2027): Der Widerruf ist noch am Montag, 14. Juni rechtzeitig. -/
example : widerrufRechtzeitig ⟨2027, 3, 12⟩ ⟨2027, 6, 14⟩ = .ja ∧ widerrufRechtzeitig ⟨2027, 3, 12⟩ ⟨2027, 6, 15⟩ = .nein := by decide +kernel

example : erklaerungAusserKraft true true false false .ja = .ja ∧ erklaerungAusserKraft true false true false .ja = .ja ∧
    erklaerungAusserKraft true false false true .ja = .ja ∧ erklaerungAusserKraft true false false false .ja = .nein ∧
    erklaerungAusserKraft false true true true .ja = .nein ∧ erklaerungAusserKraft true true false false .nein = .nein ∧
    erklaerungAusserKraft true true false false .offen = .offen := by decide

/-- § 89 Abs 8: Muss ein Übergenuss ersetzt werden (dann auch ohne Einwand des guten Glaubens), weil er ausschließlich auf dem Widerruf beruht?
    `offen`: Dann gelten die allgemeinen Regeln.
    @key 10008115/p89/abs8/satz1 @key 10008115/p89/abs8/satz2 -/
def uebergenussOhneGutenGlauben (ausschliesslichDurchWiderruf : Bool) : Wertung := if ausschliesslichDurchWiderruf then .ja else .offen

example : uebergenussOhneGutenGlauben true = .ja ∧ uebergenussOhneGutenGlauben false = .offen := by decide

/-- Wie der Sondervertrag vor der Überleitung aussieht. -/
inductive Sondervertrag where
  /-- Sondervertragliches Dienstverhältnis. -/
  | gesamtesVerhaeltnis
  /-- Befristeter Sondervertrag im Rahmen eines unbefristeten Dienstverhältnisses. -/
  | befristetImUnbefristeten
  deriving DecidableEq, Repr

/-- Die Wirkung der Überleitung auf den Sondervertrag. -/
structure Wirkung where
  /-- Die vom VBG abweichenden Vertragsbestimmungen treten außer Kraft. -/
  abweichendeFallenWeg : Bool
  /-- Eine vereinbarte Befristung bleibt. -/
  befristungBleibt : Bool
  /-- Der Inhalt des Sondervertrags bleibt unberührt. -/
  inhaltUnberuehrt : Bool
  deriving DecidableEq, Repr

/-- § 89 Abs 9: Sondervertragliche Dienstverhältnisse verlieren die abweichenden Bestimmungen (Befristung bleibt); ein befristeter Sondervertrag im
    unbefristeten Verhältnis bleibt unberührt (die Person gilt als Schema v oder h).
    @key 10008115/p89/abs9/satz1 @key 10008115/p89/abs9/satz2 @key 10008115/p89/abs9/satz3 -/
def sondervertragWirkung : Sondervertrag → Wirkung
  | .gesamtesVerhaeltnis => ⟨true, true, false⟩
  | .befristetImUnbefristeten => ⟨false, true, true⟩

example : sondervertragWirkung .gesamtesVerhaeltnis = ⟨true, true, false⟩ ∧ sondervertragWirkung .befristetImUnbefristeten = ⟨false, true, true⟩ := by
  decide

/-! ## Verwendungsbezeichnungen (§ 89a) -/

/-- Die Stufen der Tabelle des § 89a Abs 1: Mindest-Besoldungsdienstalter in Monaten und Bezeichnung, aufsteigend. -/
def bezeichnungen : Zulagengruppe → List (Nat × String)
  | .eins .a => [(0, "Kommissärin oder Kommissär"), (120, "Rätin oder Rat"), (162, "Oberrätin oder Oberrat")]
  | .eins .b => [(0, "Revidentin oder Revident"), (120, "Oberrevidentin oder Oberrevident"), (198, "Amtsrätin oder Amtsrat")]
  | .eins .c => [(0, "Kontrollorin oder Kontrollor"), (120, "Oberkontrollorin oder Oberkontrollor"), (204, "Fachinspektorin oder Fachinspektor")]
  | .eins .d => [(0, "Amtsassistentin oder Amtsassistent"), (120, "Oberamtsassistentin oder Oberamtsassistent")]
  | .eins .e => [(0, "Amtswartin oder Amtswart"), (204, "Oberamtswartin oder Oberamtswart")]
  | .zwei .p1 => [(0, "Kontrollorin oder Kontrollor"), (120, "Oberkontrollorin oder Oberkontrollor"), (204, "Fachinspektorin oder Fachinspektor")]
  | .zwei .p2 => [(0, "Amtsassistentin oder Amtsassistent"), (120, "Oberamtsassistentin oder Oberamtsassistent"), (204, "Kontrollorin oder Kontrollor")]
  | .zwei .p3 => [(0, "Amtsassistentin oder Amtsassistent"), (204, "Oberamtsassistentin oder Oberamtsassistent")]
  | .zwei .p4 => [(0, "Amtswartin oder Amtswart"), (204, "Oberamtswartin oder Oberamtswart")]
  | .zwei .p5 => [(0, "Amtswartin oder Amtswart"), (204, "Oberamtswartin oder Oberamtswart")]

/-- § 89a Abs 1 und 2: Verwendungsbezeichnung nach Gruppe und Besoldungsdienstalter (Monate). `auslandsdienst`: österreichische Vertretungsbehörde
    im Ausland oder höherer auswärtiger Dienst im Inland, dann gilt die Bezeichnung der Verordnung nach § 140 Abs 4 BDG (`none`).
    @key 10008115/p89a/abs1 @key 10008115/p89a/abs2 -/
def verwendungsbezeichnung (g : Zulagengruppe) (bdaMonate : Nat) (auslandsdienst : Bool) : Option String :=
  if auslandsdienst then none
  else ((bezeichnungen g).filter (fun p => decide (p.1 ≤ bdaMonate))).getLast?.map Prod.snd

example : verwendungsbezeichnung (.eins .a) 119 false = some "Kommissärin oder Kommissär" ∧ verwendungsbezeichnung (.eins .a) 120 false = some "Rätin oder Rat" ∧
    verwendungsbezeichnung (.eins .a) 161 false = some "Rätin oder Rat" ∧ verwendungsbezeichnung (.eins .a) 162 false = some "Oberrätin oder Oberrat" ∧
    verwendungsbezeichnung (.eins .b) 119 false = some "Revidentin oder Revident" ∧ verwendungsbezeichnung (.eins .b) 120 false = some "Oberrevidentin oder Oberrevident" ∧
    verwendungsbezeichnung (.eins .b) 197 false = some "Oberrevidentin oder Oberrevident" ∧ verwendungsbezeichnung (.eins .b) 198 false = some "Amtsrätin oder Amtsrat" ∧
    verwendungsbezeichnung (.eins .c) 119 false = some "Kontrollorin oder Kontrollor" ∧ verwendungsbezeichnung (.eins .c) 203 false = some "Oberkontrollorin oder Oberkontrollor" ∧
    verwendungsbezeichnung (.eins .c) 204 false = some "Fachinspektorin oder Fachinspektor" ∧ verwendungsbezeichnung (.eins .d) 119 false = some "Amtsassistentin oder Amtsassistent" ∧
    verwendungsbezeichnung (.eins .d) 120 false = some "Oberamtsassistentin oder Oberamtsassistent" := by decide

example : verwendungsbezeichnung (.eins .e) 203 false = some "Amtswartin oder Amtswart" ∧ verwendungsbezeichnung (.eins .e) 204 false = some "Oberamtswartin oder Oberamtswart" ∧
    verwendungsbezeichnung (.zwei .p1) 120 false = some "Oberkontrollorin oder Oberkontrollor" ∧ verwendungsbezeichnung (.zwei .p1) 204 false = some "Fachinspektorin oder Fachinspektor" ∧
    verwendungsbezeichnung (.zwei .p2) 119 false = some "Amtsassistentin oder Amtsassistent" ∧ verwendungsbezeichnung (.zwei .p2) 203 false = some "Oberamtsassistentin oder Oberamtsassistent" ∧
    verwendungsbezeichnung (.zwei .p2) 204 false = some "Kontrollorin oder Kontrollor" ∧ verwendungsbezeichnung (.zwei .p3) 203 false = some "Amtsassistentin oder Amtsassistent" ∧
    verwendungsbezeichnung (.zwei .p3) 204 false = some "Oberamtsassistentin oder Oberamtsassistent" ∧ verwendungsbezeichnung (.zwei .p4) 0 false = some "Amtswartin oder Amtswart" ∧
    verwendungsbezeichnung (.zwei .p4) 204 false = some "Oberamtswartin oder Oberamtswart" ∧ verwendungsbezeichnung (.zwei .p5) 204 false = some "Oberamtswartin oder Oberamtswart" ∧
    verwendungsbezeichnung (.eins .a) 300 true = none := by decide

/-- Jede Gruppe beginnt mit dem Besoldungsdienstalter 0. -/
example : [Zulagengruppe.eins .a, .eins .b, .eins .c, .eins .d, .eins .e, .zwei .p1, .zwei .p2, .zwei .p3, .zwei .p4, .zwei .p5].map
    (fun g => verwendungsbezeichnung g 0 false) =
    [some "Kommissärin oder Kommissär", some "Revidentin oder Revident", some "Kontrollorin oder Kontrollor",
     some "Amtsassistentin oder Amtsassistent", some "Amtswartin oder Amtswart", some "Kontrollorin oder Kontrollor",
     some "Amtsassistentin oder Amtsassistent", some "Amtsassistentin oder Amtsassistent", some "Amtswartin oder Amtswart",
     some "Amtswartin oder Amtswart"] := by decide

example : verwendungsbezeichnung (.eins .c) 120 false = some "Oberkontrollorin oder Oberkontrollor" ∧
    verwendungsbezeichnung (.zwei .p1) 119 false = some "Kontrollorin oder Kontrollor" ∧
    verwendungsbezeichnung (.zwei .p1) 203 false = some "Oberkontrollorin oder Oberkontrollor" ∧
    verwendungsbezeichnung (.zwei .p2) 120 false = some "Oberamtsassistentin oder Oberamtsassistent" ∧
    verwendungsbezeichnung (.zwei .p4) 203 false = some "Amtswartin oder Amtswart" ∧
    verwendungsbezeichnung (.zwei .p5) 203 false = some "Amtswartin oder Amtswart" := by decide

end AustrianLawLean.VBG.Ueberleitung
