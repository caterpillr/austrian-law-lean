import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fliegen und Drohnen: Mindestalter (§ 3 ZLPV 2006, § 31 LFG, Unionsrecht)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026, CC BY 4.0. Zivilluftfahrt-Personalverordnung 2006 (ZLPV 2006, Gesetzesnummer 20004772):
§ 3 (`NOR40180637`), § 1a (`NOR40226337`), § 2 (`NOR40104535`). Luftfahrtgesetz (LFG, Gesetzesnummer 10011306): § 31 (`NOR40151576`).

Unionsrecht in den konsolidierten Fassungen von EUR-Lex (abgerufen am 25. Dezember 2026, nur zur Information, verbindlich ist das Amtsblatt):
Verordnung (EU) Nr. 1178/2011, Anhang I (`02011R1178-20260430`), Durchführungsverordnung (EU) 2018/1976, Anhang III (`02018R1976-20211115`),
Verordnung (EU) 2018/395, Anhang III (`02018R0395-20211115`), Durchführungsverordnung (EU) 2019/947, Art 9 (`02019R0947-20250501`),
Verordnung (EU) 2018/1139, Anhang I (`02018R1139-20260802`).

Zitate:
* **§ 3 Abs 1 ZLPV 2006:** „Es müssen vollendet haben: 1. das 14. Lebensjahr: Flugschüler, 2. das 15. Lebensjahr: Fallschirmspringer und Piloten
  von Hänge- beziehungsweise Paragleitern, 3. das 16. Lebensjahr: Segelflieger, 4. das 17. Lebensjahr: Ultraleichtpiloten, Freiballonfahrer,
  Inhaber von Berechtigungen gemäß § 64a (Berechtigung für Segelflieger zur Führung von Motorseglern im Motorflug) sowie Piloten von motorisierten
  Hänge- beziehungsweise Paragleitern, 5. das 18. Lebensjahr: Zivilfluglehrer, Bordfunker, Bordtelefonisten sowie Luftfahrzeugwarte 6. das
  21. Lebensjahr: Luftfahrzeugwarte 1. Klasse und Flugdienstberater.“
* **§ 3 Abs 3 ZLPV 2006:** „Die Ausbildung zum Fallschirmspringer und Hänge- beziehungsweise Paragleiterpiloten darf bereits nach Vollendung des
  14. Lebensjahres begonnen werden, wobei die zuständige Behörde vom Erfordernis der Vollendung des 14. Lebensjahres im Einzelfall absehen kann,
  wenn keine Umstände vorliegen, welche Zweifel an der Eignung des Bewerbers, mit der Ausbildung vor Vollendung des 14. Lebensjahres zu beginnen,
  hervorrufen.“
* **§ 31 Abs 1 LFG:** „Das Mindestalter für die Erlangung eines Zivilluftfahrerscheines beträgt mindestens 15 und höchstens 21 Jahre.“
* **§ 31 Abs 2 LFG:** „Nicht eigenberechtigten Personen ist ein Zivilluftfahrerschein nur zu erteilen, wenn sie das Einverständnis ihres
  gesetzlichen Vertreters zur Einbringung des Antrages auf Erteilung des Zivilluftfahrerscheines nachgewiesen haben.“
* **Teil-FCL, FCL.020 Buchstabe b:** ‚Vor dem ersten Alleinflug muss ein Flugschüler mindestens 16 Jahre alt sein.‘
* **Teil-FCL, FCL.100:** ‚Antragsteller für den Erwerb einer LAPL müssen mindestens 17 Jahre alt sein.‘
* **Teil-FCL, FCL.200:** ‚Antragsteller für den Erwerb einer PPL oder GPL müssen mindestens 17 Jahre alt sein.‘
* **Teil-FCL, FCL.300:** ‚Bewerber um eine CPL müssen mindestens 18 Jahre alt sein.‘
* **Teil-FCL, FCL.500:** ‚Bewerber um eine ATPL müssen mindestens 21 Jahre alt sein.‘
* **Teil-SFCL, SFCL.120:** ‚Antragsteller für den Erwerb einer SPL müssen mindestens 16 Jahre alt sein.‘
* **Teil-SFCL, SFCL.125 Buchstabe b:** ‚Flugschüler müssen mindestens 14 Jahre alt sein, um Alleinflüge durchführen zu dürfen.‘
* **Teil-BFCL, BFCL.120:** ‚Antragsteller für den Erwerb einer BPL müssen mindestens 16 Jahre alt sein.‘
* **Teil-BFCL, BFCL.125 Buchstabe b:** ‚Flugschüler müssen mindestens 14 Jahre alt sein, um Alleinflüge durchführen zu dürfen.‘
* **Art 9 Abs 1 bis 3 der Durchführungsverordnung (EU) 2019/947:** ‚Fernpiloten, die UAS in der „offenen“ und „speziellen“ Kategorie betreiben,
  müssen ein Mindestalter von 16 Jahren haben.‘ Kein Mindestalter gilt nach Abs 2 bei einem Spielzeug der Klasse C0 in der Unterkategorie A1, bei
  einem privat hergestellten UAS mit einer höchstzulässigen Startmasse von weniger als 250 g und unter der direkten Aufsicht eines Fernpiloten,
  der Abs 1 und Art 8 genügt. Nach Abs 3 können die Mitgliedstaaten das Alter in der offenen Kategorie um bis zu vier, in der speziellen um bis zu
  zwei Jahre senken.
* **Anhang I Nummer 1 Buchstabe h der Verordnung (EU) 2018/1139** (auf diese Luftfahrzeuge ist die Verordnung nicht anzuwenden): ‚Ballone und
  Luftschiffe mit einem oder zwei Plätzen und einem bauartbedingten maximalen Volumen von höchstens 1 200 m3 im Fall von Heißluft und 400 m3 im
  Fall anderer Traggase‘.

Quelle der RIS-Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Unionsrecht: EUR-Lex.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (VwGH: Rechtssätze zu § 3 ZLPV 2006 und § 31 LFG; Entscheidungstexte mit ‚Mindestalter Zivilluftfahrerschein‘ und
‚Freiballonfahrer Mindestalter‘; LVwG: ‚Fernpilot Mindestalter‘; OGH: ‚Drohne Mindestalter Pilot‘): keine Entscheidung zu einem dieser Alter
gefunden (die zwei Treffer der Textsuche betreffen andere Fragen).

## Zeitliches

Gerechnet wird das Recht am 25. Dezember 2026. Ältere Fassungen (etwa die Alterswerte der Stammfassung von Teil-FCL für Segelflug und Ballon) sind
nicht modelliert.

## Annahmen (Lesart)

* **Vollendung.** Ein Lebensjahr gilt mit Beginn des Geburtstags als erreicht (`genuegtAm`); das Unionsrecht sagt ‚Jahre alt‘, § 3 ZLPV ‚vollendet‘.
* **Österreich hat das Drohnenalter nicht gesenkt.** Am 25. Dezember 2026 fand sich weder in § 24j LFG noch bei der Suche im Bundesrecht nach
  ‚Fernpiloten‘ eine Senkung nach Art 9 Abs 3. Die Senkung ist darum Eingabe (`Drohnenflug.senkung`), die Übersichtsseite setzt null.

## Befunde

* `scheine_im_rahmen`: Alle Alter des § 3 Abs 1 ZLPV für Scheine liegen im Rahmen von 15 bis 21 Jahren des § 31 Abs 1 LFG; die 14 Jahre der
  Flugschüler sind kein Schein.
* `ballon_zwei_zahlen`: Für einen kleinen Heißluftballon (bis zwei Plätze, bis 1 200 m3) gelten 17 Jahre (ZLPV), für größere 16 (Teil-BFCL).

## Spannungen

### § 3 ZLPV nennt für Freiballonfahrer 17 Jahre, Teil-BFCL für die Ballonpilotenlizenz 16
**Art:** Unionsrecht

**Wortlaut:** § 3 Abs 1 Z 4 ZLPV 2006 nennt Freiballonfahrer beim 17. Lebensjahr (`NOR40180637`); BFCL.120 verlangt für die BPL nur 16 Jahre
(Teil-BFCL, `02018R0395-20211115`). § 1a Abs 1 ZLPV erklärt die Unionsbestimmungen für anwendbar, soweit sie Regeln enthalten.

**Rechtsprechung:** keine gefunden (Abschnitt ‚Rechtsprechung‘).

**Modell:** `freiballonMindestalter` gibt 17 für die vom Unionsrecht ausgenommenen Ballone (Anhang I Nummer 1 Buchstabe h) und 16 sonst. § 1a Abs 11
ZLPV lässt Inhaber einer Unionslizenz die Berechtigung auch für entsprechende nationale Tätigkeiten ausüben; das ist hier nicht gerechnet.

## Nicht modelliert

* Voraussetzungen außer dem Alter (Tauglichkeit, Ausbildung, Prüfung, Verlässlichkeit), Altersgrenzen nach oben (FCL.065) und die Ausnahmen des
  Unionsrechts von Art 9 für Flugmodell-Vereine (Art 9 Abs 5, Art 16).
* Die Zuordnung eines Segelflugzeugs oder Ultraleichtflugzeugs zu Anhang I der Verordnung (EU) 2018/1139 (Gewichtsgrenzen) und ob die Behörde
  Unionsregeln nach § 1a Abs 7 ZLPV auf ausgenommene Luftfahrzeuge erstreckt hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 ZLPV 2006, § 31 LFG, Art 9 DVO (EU) 2019/947, Teil-FCL, SFCL, BFCL | `scheine_im_rahmen`, `ballon_zwei_zahlen`, `drohne_ausnahmen`

namespace AustrianLawLean.ZLPV.Mindestalter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Lebensalter am Tag -/

/-- Ist am `tag` das `n`-te Lebensjahr vollendet (Lesart: mit Beginn des Geburtstags)? -/
def genuegtAm (n : Nat) (geburt tag : Datum) : Bool := Datum.vollendetAmAnfang geburt tag n

/-! ## Nationale Scheine: § 3 ZLPV 2006 -/

/-- Die in § 3 Abs 1 ZLPV 2006 genannten Personen. -/
inductive ZlpvSchein
  | flugschueler
  | fallschirm
  | haengeParagleiter
  | segelflieger
  | ultraleicht
  | freiballon
  | motorseglerBerechtigung
  | motorisierterParagleiter
  | zivilfluglehrer
  | bordfunker
  | bordtelefonist
  | luftfahrzeugwart
  | luftfahrzeugwartErsteKlasse
  | flugdienstberater
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 1 bis 6 ZLPV 2006: das vollendete Lebensjahr.

@key 20004772/p3/abs1
@nicht-modelliert 20004772/p3/abs2: Das Alter für den Sonderpilotenschein legt die Behörde im Einzelfall fest; der Text nennt keine Zahl. -/
def zlpvMindestalter : ZlpvSchein → Nat
  | .flugschueler => 14
  | .fallschirm | .haengeParagleiter => 15
  | .segelflieger => 16
  | .ultraleicht | .freiballon | .motorseglerBerechtigung | .motorisierterParagleiter => 17
  | .zivilfluglehrer | .bordfunker | .bordtelefonist | .luftfahrzeugwart => 18
  | .luftfahrzeugwartErsteKlasse | .flugdienstberater => 21

/-- Genügt das Alter in vollendeten Jahren? -/
def zlpvAlterGenuegt (s : ZlpvSchein) (alter : Nat) : Bool := decide (zlpvMindestalter s ≤ alter)

/-- § 3 Abs 1 Z 1 und Abs 3 ZLPV 2006: Darf die Ausbildung beginnen? Ab 14 ja. Darunter kann die Behörde nur beim Fallschirmspringen und beim
Hänge- und Paragleiten im Einzelfall vom Alter absehen (`abgesehen`: hat sie es getan). Ob Abs 3 auch die motorisierten Gleiter meint, sagt der
Text nicht: offen, wenn die Behörde nicht ablehnt.

@key 20004772/p3/abs3 -/
def ausbildungDarfBeginnen (s : ZlpvSchein) (alter : Nat) (abgesehen : Wertung) : Wertung :=
  if zlpvMindestalter .flugschueler ≤ alter then ja
  else match s with
    | .fallschirm | .haengeParagleiter => abgesehen
    | .motorisierterParagleiter => und abgesehen offen
    | _ => nein

/-- Die Personen des § 3 Abs 1, die einen Schein bekommen (nicht die Flugschüler). -/
def istSchein : ZlpvSchein → Bool
  | .flugschueler => false
  | _ => true

/-! ## Der Rahmen des Gesetzes: § 31 LFG -/

/-- § 31 Abs 1 LFG: „mindestens 15 und höchstens 21 Jahre“.

@key 10011306/p31/abs1 -/
def imRahmenLFG (alter : Nat) : Bool := decide (15 ≤ alter) && decide (alter ≤ 21)

/-- § 31 Abs 2 LFG: Wer nicht eigenberechtigt ist, bekommt den Schein nur mit nachgewiesenem Einverständnis des gesetzlichen Vertreters zum
Antrag. § 2 Abs 1 Z 6 ZLPV verlangt dazu die Zustimmungserklärung.

@key 10011306/p31/abs2
@key 20004772/p2/abs1/z6
@nicht-modelliert 20004772/p2/abs1/satz1: Form des Antrags, keine Altersfrage.
@nicht-modelliert 20004772/p2/abs1/satz2: Einleitung der Unterlagenliste.
@nicht-modelliert 20004772/p2/abs1/z1: Lichtbildausweis, keine Altersfrage.
@nicht-modelliert 20004772/p2/abs1/z2: Strafregisterbescheinigung, keine Altersfrage.
@nicht-modelliert 20004772/p2/abs1/z3: Tauglichkeitszeugnis, keine Altersfrage.
@nicht-modelliert 20004772/p2/abs1/z4: Ausbildungsnachweis, keine Altersfrage.
@nicht-modelliert 20004772/p2/abs1/z5: Zustellbevollmächtigter, keine Altersfrage.
@nicht-modelliert 20004772/p2/abs2: Ermessen zum Strafregisternachweis, keine Altersfrage. -/
def einverstaendnisGenuegt (eigenberechtigt einverstaendnisNachgewiesen : Bool) : Bool := eigenberechtigt || einverstaendnisNachgewiesen

/-! ## Unionsrecht: Lizenzen und erster Alleinflug -/

/-- Alterswerte der Teil-FCL, -SFCL und -BFCL. -/
inductive EuSchritt
  /-- FCL.020 Buchstabe b: erster Alleinflug nach Teil-FCL (Motorflug). -/
  | alleinflugMotor
  /-- SFCL.125 Buchstabe b. -/
  | alleinflugSegel
  /-- BFCL.125 Buchstabe b. -/
  | alleinflugBallon
  /-- SFCL.120: Segelflugpilotenlizenz. -/
  | spl
  /-- BFCL.120: Ballonpilotenlizenz. -/
  | bpl
  /-- FCL.100. -/
  | lapl
  /-- FCL.200: PPL und GPL. -/
  | ppl
  /-- FCL.300: Berufspilotenlizenz. -/
  | cpl
  /-- FCL.500: Lizenz für Verkehrspiloten. -/
  | atpl
  deriving DecidableEq, Repr

/-- Mindestalter in Jahren nach dem Unionsrecht (FCL.020, FCL.100, FCL.200, FCL.300, FCL.500, SFCL.120, SFCL.125, BFCL.120, BFCL.125). -/
def euMindestalter : EuSchritt → Nat
  | .alleinflugSegel | .alleinflugBallon => 14
  | .alleinflugMotor | .spl | .bpl => 16
  | .lapl | .ppl => 17
  | .cpl => 18
  | .atpl => 21

/-- Genügt das Alter in vollendeten Jahren? -/
def euAlterGenuegt (s : EuSchritt) (alter : Nat) : Bool := decide (euMindestalter s ≤ alter)

/-! ## Freiballon: welche Zahl gilt -/

/-- Anhang I Nummer 1 Buchstabe h der Verordnung (EU) 2018/1139: vom Unionsrecht ausgenommene Ballone. -/
def ballonAusgenommen (plaetze volumenM3 : Nat) (heissluft : Bool) : Bool :=
  decide (plaetze ≤ 2) && decide (volumenM3 ≤ if heissluft then 1200 else 400)

/-- Das Mindestalter für den Ballonschein: für die vom Unionsrecht ausgenommenen Ballone § 3 ZLPV, sonst BFCL.120.

@nicht-modelliert 20004772/p1a: Anwendung der Unionsbestimmungen samt Übergangsfristen (Abs 2 bis 6), behördlicher Erstreckung (Abs 7) und
Mitberechtigung (Abs 11); hier nur als Vorbemerkung zum Vorrang (Abs 1) verwendet. -/
def freiballonMindestalter (plaetze volumenM3 : Nat) (heissluft : Bool) : Nat :=
  if ballonAusgenommen plaetze volumenM3 heissluft then zlpvMindestalter .freiballon else euMindestalter .bpl

/-! ## Drohnen: Art 9 der Durchführungsverordnung (EU) 2019/947 -/

/-- Betriebskategorie. -/
inductive Kategorie
  | offen
  | speziell
  | zulassungspflichtig
  deriving DecidableEq, Repr

/-- Die für das Mindestalter erheblichen Tatsachen eines Drohnenflugs. `senkung`: um wie viele Jahre der Mitgliedstaat das Alter nach Abs 3
gesenkt hat. -/
structure Drohnenflug where
  kategorie : Kategorie
  spielzeugC0InA1 : Bool
  eigenbauUnter250g : Bool
  unterDirekterAufsicht : Bool
  senkung : Nat
  deriving DecidableEq, Repr

/-- Art 9 Abs 3: So weit darf ein Mitgliedstaat senken. -/
def hoechsteSenkung : Kategorie → Nat
  | .offen => 4
  | .speziell => 2
  | .zulassungspflichtig => 0

/-- Art 9 Abs 1 bis 3: das Mindestalter in Jahren; `some 0` heißt: kein Mindestalter. `none`: Art 9 regelt den Fall nicht (zulassungspflichtige
Kategorie) oder die Senkung übersteigt, was Abs 3 erlaubt. Ohne die Ausnahmen sind es 16 Jahre, verringert um die Senkung. -/
def fernpilotMindestalter (f : Drohnenflug) : Option Nat :=
  if f.kategorie = .zulassungspflichtig then none
  else if f.spielzeugC0InA1 || f.eigenbauUnter250g || f.unterDirekterAufsicht then some 0
  else if f.senkung ≤ hoechsteSenkung f.kategorie then some (16 - f.senkung) else none

/-- Darf die Person dem Alter nach fliegen (nur Art 9; das Können nach Art 8 ist nicht geprüft)? -/
def fernpilotAlterOk (f : Drohnenflug) (alter : Nat) : Wertung :=
  match fernpilotMindestalter f with
  | some m => Wertung.ofBool (decide (m ≤ alter))
  | none => offen

/-- Der gewöhnliche Flug in der offenen Kategorie ohne Ausnahme, Österreich ohne Senkung. -/
def beispielOffenerFlug : Drohnenflug :=
  { kategorie := .offen, spielzeugC0InA1 := false, eigenbauUnter250g := false, unterDirekterAufsicht := false, senkung := 0 }

/-! ## Sätze -/

/-- Art 9 Abs 1: Der gewöhnliche Flug in der offenen Kategorie ist dem Alter nach genau ab 16 erlaubt. -/
theorem fernpilot_ab (n : Nat) : decide (fernpilotAlterOk beispielOffenerFlug n = ja) = true ↔ 16 ≤ n := by
  have h : fernpilotMindestalter beispielOffenerFlug = some 16 := rfl
  simp only [fernpilotAlterOk, h, decide_eq_true_eq]
  by_cases h16 : 16 ≤ n <;> simp [Wertung.ofBool, h16]

/-- § 3 Abs 1 und § 31 Abs 1: Jeder Schein der ZLPV liegt im Rahmen von 15 bis 21 Jahren. -/
theorem scheine_im_rahmen (s : ZlpvSchein) (h : istSchein s = true) : imRahmenLFG (zlpvMindestalter s) = true := by
  cases s <;> first | rfl | exact absurd h (by decide)

/-- Die 14 Jahre der Flugschüler lägen außerhalb des Rahmens. -/
theorem flugschueler_kein_schein : imRahmenLFG (zlpvMindestalter .flugschueler) = false ∧ istSchein .flugschueler = false := by decide

/-- § 3 Abs 1: Die Stufen der Nummern 1 bis 6 (ein Vertreter je Person). -/
theorem zlpv_stufen :
    zlpvMindestalter .flugschueler = 14 ∧ zlpvMindestalter .fallschirm = 15 ∧ zlpvMindestalter .haengeParagleiter = 15 ∧
    zlpvMindestalter .segelflieger = 16 ∧ zlpvMindestalter .ultraleicht = 17 ∧ zlpvMindestalter .freiballon = 17 ∧
    zlpvMindestalter .motorseglerBerechtigung = 17 ∧ zlpvMindestalter .motorisierterParagleiter = 17 ∧
    zlpvMindestalter .zivilfluglehrer = 18 ∧ zlpvMindestalter .bordfunker = 18 ∧ zlpvMindestalter .bordtelefonist = 18 ∧
    zlpvMindestalter .luftfahrzeugwart = 18 ∧ zlpvMindestalter .luftfahrzeugwartErsteKlasse = 21 ∧
    zlpvMindestalter .flugdienstberater = 21 := by decide

/-- § 3 Abs 3: Unter 14 entscheidet beim Fallschirmspringen und Gleiten die Behörde; beim Segelflug beginnt man nicht vor 14, auch wenn sie
absähe; bei motorisierten Gleitern bleibt es offen, außer sie lehnt ab. -/
theorem ausbildung_unter_14 :
    ausbildungDarfBeginnen .fallschirm 13 ja = ja ∧ ausbildungDarfBeginnen .haengeParagleiter 13 nein = nein ∧
    ausbildungDarfBeginnen .haengeParagleiter 13 offen = offen ∧ ausbildungDarfBeginnen .segelflieger 13 ja = nein ∧
    ausbildungDarfBeginnen .motorisierterParagleiter 13 ja = offen ∧ ausbildungDarfBeginnen .motorisierterParagleiter 13 nein = nein ∧
    ausbildungDarfBeginnen .segelflieger 14 nein = ja := by decide

/-- § 31 Abs 2: Ohne Eigenberechtigung braucht es das Einverständnis. -/
theorem einverstaendnis_noetig :
    einverstaendnisGenuegt false false = false ∧ einverstaendnisGenuegt false true = true ∧ einverstaendnisGenuegt true false = true := by
  decide

/-- Beim Rahmen zählen beide Grenzen. -/
theorem lfg_rahmen_grenzen : imRahmenLFG 14 = false ∧ imRahmenLFG 15 = true ∧ imRahmenLFG 21 = true ∧ imRahmenLFG 22 = false := by decide

/-- Teil-FCL, -SFCL und -BFCL: alle Werte, je Stelle. -/
theorem eu_stufen :
    euMindestalter .alleinflugSegel = 14 ∧ euMindestalter .alleinflugBallon = 14 ∧ euMindestalter .alleinflugMotor = 16 ∧
    euMindestalter .spl = 16 ∧ euMindestalter .bpl = 16 ∧ euMindestalter .lapl = 17 ∧ euMindestalter .ppl = 17 ∧
    euMindestalter .cpl = 18 ∧ euMindestalter .atpl = 21 := by decide

/-- Alleinflug und Lizenz sind verschieden: Im Segelflug und im Ballon darf man zwei Jahre vor der Lizenz allein fliegen. -/
theorem alleinflug_vor_lizenz :
    euMindestalter .alleinflugSegel + 2 = euMindestalter .spl ∧ euMindestalter .alleinflugBallon + 2 = euMindestalter .bpl ∧
    euMindestalter .alleinflugMotor + 1 = euMindestalter .ppl := by decide

/-- Kleine Ballone (§ 3 ZLPV, 17) und größere (BFCL.120, 16); die Grenzen von Anhang I beidseitig. -/
theorem ballon_zwei_zahlen :
    freiballonMindestalter 2 1200 true = 17 ∧ freiballonMindestalter 2 1201 true = 16 ∧ freiballonMindestalter 3 1200 true = 16 ∧
    freiballonMindestalter 2 400 false = 17 ∧ freiballonMindestalter 2 401 false = 16 := by decide

/-- Art 9 Abs 1 und 2: gewöhnlicher Flug ab 16; mit jeder der drei Ausnahmen ohne Mindestalter. -/
theorem drohne_ausnahmen :
    fernpilotAlterOk beispielOffenerFlug 15 = nein ∧ fernpilotAlterOk beispielOffenerFlug 16 = ja ∧
    fernpilotAlterOk { beispielOffenerFlug with spielzeugC0InA1 := true } 0 = ja ∧
    fernpilotAlterOk { beispielOffenerFlug with eigenbauUnter250g := true } 5 = ja ∧
    fernpilotAlterOk { beispielOffenerFlug with unterDirekterAufsicht := true } 5 = ja := by decide

/-- Art 9 Abs 3: Ein Staat darf in der offenen Kategorie bis 12, in der speziellen bis 14 senken; mehr ist keine Senkung nach Abs 3. Die
zulassungspflichtige Kategorie regelt Art 9 nicht. -/
theorem drohne_senkung :
    fernpilotMindestalter { beispielOffenerFlug with senkung := 4 } = some 12 ∧
    fernpilotMindestalter { beispielOffenerFlug with senkung := 5 } = none ∧
    fernpilotMindestalter { beispielOffenerFlug with kategorie := .speziell, senkung := 2 } = some 14 ∧
    fernpilotMindestalter { beispielOffenerFlug with kategorie := .speziell, senkung := 3 } = none ∧
    fernpilotMindestalter { beispielOffenerFlug with kategorie := .zulassungspflichtig } = none ∧
    fernpilotAlterOk { beispielOffenerFlug with kategorie := .zulassungspflichtig } 30 = offen ∧
    fernpilotAlterOk { beispielOffenerFlug with kategorie := .zulassungspflichtig, unterDirekterAufsicht := true } 5 = offen ∧
    hoechsteSenkung .zulassungspflichtig = 0 := by decide

/-! ## Grenztage (Geburtstag am 10. Mai) -/

/-- Am Vortag des 14. bis 21. Geburtstags noch nicht, am Geburtstag schon. -/
theorem tag_grenzen :
    genuegtAm (euMindestalter .alleinflugSegel) ⟨2012, 5, 10⟩ ⟨2026, 5, 9⟩ = false ∧
    genuegtAm (euMindestalter .alleinflugSegel) ⟨2012, 5, 10⟩ ⟨2026, 5, 10⟩ = true ∧
    genuegtAm (zlpvMindestalter .haengeParagleiter) ⟨2011, 5, 10⟩ ⟨2026, 5, 9⟩ = false ∧
    genuegtAm (zlpvMindestalter .haengeParagleiter) ⟨2011, 5, 10⟩ ⟨2026, 5, 10⟩ = true ∧
    genuegtAm (euMindestalter .alleinflugMotor) ⟨2010, 5, 10⟩ ⟨2026, 5, 9⟩ = false ∧
    genuegtAm (euMindestalter .alleinflugMotor) ⟨2010, 5, 10⟩ ⟨2026, 5, 10⟩ = true ∧
    genuegtAm (euMindestalter .atpl) ⟨2005, 5, 10⟩ ⟨2026, 5, 9⟩ = false ∧
    genuegtAm (euMindestalter .atpl) ⟨2005, 5, 10⟩ ⟨2026, 5, 10⟩ = true := by decide

/-- Am Mindestalter genügt das Alter, ein Jahr darunter nicht (ZLPV und Unionsrecht). -/
theorem alter_an_der_grenze :
    zlpvAlterGenuegt .haengeParagleiter 15 = true ∧ zlpvAlterGenuegt .haengeParagleiter 14 = false ∧
    euAlterGenuegt .alleinflugSegel 14 = true ∧ euAlterGenuegt .alleinflugSegel 13 = false ∧
    istSchein .segelflieger = true := by decide

end AustrianLawLean.ZLPV.Mindestalter
