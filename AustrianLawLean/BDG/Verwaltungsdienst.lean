import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Allgemeiner Verwaltungsdienst, Aufnahme, Amtstitel und befristete Funktionen (§§ 136 bis 141b BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Beamtinnen und Beamte des Bundes im Allgemeinen Verwaltungsdienst, bei § 136a und § 136b auch Vertragsbedienstete, die
aufgenommen werden wollen. Nicht Landes- und Gemeindebedienstete, nicht Richterinnen und Richter.
§ 136 (`NOR12107874`), § 136a (`NOR40133735`), § 136b (`NOR40211998`), § 137 (`NOR40274174`), § 138 (`NOR40211986`),
§ 139 (`NOR40265554`), § 140 (`NOR40230019`), § 141 (`NOR40211988`), § 141a (`NOR40250372`), § 141b (`NOR40047307`).
Eine am 1. Juni 2029 abweichende Fassung dieser Paragrafen zeigt das RIS nicht.

Zitate:
* **§ 136a Abs 1 BDG:** „Die Aufnahme in das öffentlich-rechtliche Dienstverhältnis auf einer Planstelle des Allgemeinen
  Verwaltungsdienstes ist bei sonstiger Unwirksamkeit der Verleihung der Planstelle nur bis zum Ablauf einer tatsächlichen
  Bundesdienstzeit von fünf Jahren nach dem erstmaligen Eintritt einer Person in ein Dienstverhältnis zum Bund zulässig.“
* **§ 138 Abs 1 BDG:** „Unabhängig von der Zuordnung des Arbeitsplatzes zu einer Funktionsgruppe oder zur Grundlaufbahn sind die
  Beamten des Allgemeinen Verwaltungsdienstes am Beginn des Dienstverhältnisses bis zum Abschluß der Ausbildungsphase in die
  Grundlaufbahn einzustufen.“
* **§ 141 Abs 1 BDG:** „Die Arbeitsplätze der Funktionsgruppen 7 bis 9 der Verwendungsgruppe A 1 sind durch befristete Ernennung für
  einen Zeitraum von jeweils fünf Jahren zu besetzen.“
* **§ 141a Abs 4 BDG:** „Gründe, die von der Beamtin oder dem Beamten nicht zu vertreten sind, sind insbesondere“ Organisationsänderungen,
  nicht vorsätzlich herbeigeführte Krankheit oder Gebrechen und bestimmte Bewerbungen auf höher zugeordnete Arbeitsplätze.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §141a" --gericht Vwgh --text` (7 Treffer, alle gelesen).
* **VwGH Ro 2014/12/0035 (ECLI:AT:VWGH:2015:RO2014120035.J05):** »Die Bejahung der Rechtsfolge, dass ein Beamter seine Versetzung zu vertreten
  hat, erfordert eine schuldhafte Verletzung von Dienstgeberinteressen.« Das ist die Eingabe `schuldhaft` in `vertretenNach141a`.
* **VwGH Ro 2014/12/0035 (ECLI:AT:VWGH:2015:RO2014120035.J04):** Ein vorsätzlich herbeigeführtes, die Dienstausübung verhinderndes Gebrechen
  ist zu vertreten (so im Vergleich). Danach rechnet das Modell die vorsätzlich herbeigeführte Krankheit.
* **VwGH Ra 2023/12/0006 (ECLI:AT:VWGH:2024:RA2023120006.L04):** Die §§ 141a, 145b und 152c verlangen auch bei verschlechternder
  Versetzung innerhalb derselben Verwendungsgruppe in bestimmten Fällen die schriftliche Zustimmung; § 8 Abs 2 bleibt daneben anwendbar.
  Die Überstellung in eine niedrigere Verwendungsgruppe modelliert dieses Modul nicht.
* Zu den §§ 136 bis 140 und 141 nicht abgefragt.

## Spannungen

Keine belegte Spannung gefunden; Rechtsprechung nur wie oben abgefragt.

## Befunde

* **Wahrung (`bdg_wahrung_nur_fuer_vorher`, `bdg_vertreten_nur_grundlaufbahn`):** Der Schutz vor der Rückstufung gilt nur, wenn man zuvor mindestens in der
  geschützten Funktionsgruppe war und die Versetzung nicht zu vertreten hat; wer sie zu vertreten hat, ist nur auf die Grundlaufbahn geschützt.
* **Amtstitel (`bdg_hofrat_je_funktionsgruppe`):** Bei gleichem Besoldungsdienstalter hängt „Hofrätin“ von der Funktionsgruppe ab: in 7 bis 9 sofort,
  in 5 und 6 nach 17 Jahren und sechs Monaten, in 2 bis 4 nach 19 Jahren und sechs Monaten, in 1 und Grundlaufbahn nie.

## Annahmen

* § 136a Abs 1: ‚tatsächliche Bundesdienstzeit‘ wird in ganzen Monaten gezählt; ein angefangener Monat zählt nicht. Die Aufnahme ist bis
  einschließlich der vollendeten 60. Monate (samt Verlängerung) zulässig.
* § 136a Abs 2: Die Höchstgrenze der Z 1 (drei Jahre) gilt, wenn Zeiten nach lit. a vorliegen; Zeiten nach Z 2 zählen dann bis zwei Jahre mit
  (lit. b). Ohne Zeiten nach lit. a gilt die Grenze der Z 2 (zwei Jahre). Die Zeiten als Militärperson auf Zeit (Z 3) haben keine Grenze.
* § 141a Abs 2 und 3: „Grundlaufbahn“ ist die Funktionsgruppe 0.

## Nicht modelliert

* @nicht-modelliert 10008470/p136: Aufzählung der Verwendungs- und Funktionsgruppen; die Gruppen stehen als Typ im Modul, ohne eigene Rechtsfolge.
* @nicht-modelliert 10008470/p136a/abs4/z2: Vertragsbedienstete mit vor 1999 abgeschlossener Grundausbildung sind ausgenommen; Altfall, als Eingabe der Ausnahme geführt.
* @nicht-modelliert 10008470/p136a/abs5: Übergang für Anträge auf Grundausbildung vor dem 1. Juli 1998; nur noch für sehr alte Anträge, Folge: Ausnahme vom Fünfjahreslimit.
* @nicht-modelliert 10008470/p136a/abs6: Übergang für die Verwendung am 30. Juni 1998; nur noch für sehr alte Anträge, Folge: Ausnahme vom Fünfjahreslimit.
* @nicht-modelliert 10008470/p136b/abs1/satz1: Ermächtigung oberster Organe, besonders wichtige Funktionen festzulegen; Ergebnis ist die Eingabe besondereFunktion.
* @nicht-modelliert 10008470/p136b/abs4: Verweise auf das Recht der Vertragsbediensteten; Folge: in diesen Fällen gelten Bezug, Sozialversicherung (keine Pensionsversicherung) und Wiedereingliederungsteilzeit nach dem VBG, die nicht gerechnet werden.
* @nicht-modelliert 10008470/p136b/abs4a: Maßgaben zum BMSVG; Folge: Mitarbeitervorsorge nach § 35 Abs 1 VBG, Ruhestand zählt als Ende.
* @nicht-modelliert 10008470/p136b/abs4b: Abfertigung nach § 84 VBG bei vertraglichem Beginn vor 2003; Folge: Anrechnung und Gleichstellung, Höhe nicht gerechnet.
* @nicht-modelliert 10008470/p136b/abs5: Zuordnung zur höchsten Funktion, Antrag gilt auch als Definitivstellungsantrag, Ernennung für den Rest der Funktionsperiode; ohne Rechnung.
* @nicht-modelliert 10008470/p137/abs1: Zuständigkeit (Antrag der Bundesministerin oder des Bundesministers, Bewertung durch den Bundeskanzler) und Bedachtnahme auf Anlage 1; Folge: welche Gruppe ein Arbeitsplatz bekommt, ist Eingabe.
* @nicht-modelliert 10008470/p137/abs2: Begriff der Richtverwendungen (Anlage 1); ohne Rechtsfolge im Modell.
* @nicht-modelliert 10008470/p137/abs3: Bewertungsmerkmale (Wissen, Denkleistung, Verantwortung); wertende Maßstäbe, die Einstufung ist Eingabe.
* @nicht-modelliert 10008470/p137/abs4: Neubewertung bei Verlust der Identität des Arbeitsplatzes; Folge: neues Verfahren, als Eingabe gleicherSachverhalt in `neuerlichesAnbringenZurueckweisen`.
* @nicht-modelliert 10008470/p137/abs5: Zuständigkeit des Nationalratspräsidenten für die Parlamentsdirektion; ohne Rechtsfolge im Modell.
* @nicht-modelliert 10008470/p137/abs6: Dasselbe für Rechnungshof, Volksanwaltschaft, Präsidentschaftskanzlei und die Höchstgerichte.
* @nicht-modelliert 10008470/p137/abs7: Die Zuordnung steht im Personalplan; Eingabe imPersonalplan in `verwendungAufArbeitsplatz`.
* @nicht-modelliert 10008470/p137/abs10/satz1: Bewertung in ausgegliederten Einrichtungen durch die Geschäftsführung im Einvernehmen; Zuständigkeit.
* @nicht-modelliert 10008470/p137/abs10/satz2: Bindung an die Planstellen des Planstellenverzeichnisses 1b; Folge: Bewertung nur im Rahmen der Planstellen.
* @nicht-modelliert 10008470/p137/abs10/satz3: Verwendung zugewiesener Beamter nur bei freier Planstelle entsprechender Qualität; Folge: ohne freie Planstelle keine höhere Verwendung, nicht gerechnet.
* @nicht-modelliert 10008470/p139/abs3: Gleichstellung der tatsächlichen Betrauung mit der verlangten Einstufung; Eingabe betrautMitAufgaben in `zeitAlsErbracht`, daher dort geführt.
* @nicht-modelliert 10008470/p140/abs3: Verwendungsbezeichnungen je Funktion (Leitungsfunktionen, Behörden); Namen ohne Rechtsfolge. Für den höheren Dienst bei einer Landespolizeidirektion in Uniform gilt `lpdUniformBezeichnung`.
* @nicht-modelliert 10008470/p140/abs4: Verwendungsbezeichnungen im auswärtigen Dienst durch Verordnung; Verordnung nicht gelesen.
* @nicht-modelliert 10008470/p141/abs3/satz2: Dienstzuteilung bei Personalstand einer anderen Dienststelle; Folge: die Betrauung gilt als Dienstzuteilung.
* @nicht-modelliert 10008470/p141/abs4: Abberufung jederzeit ohne Gründe, ohne §§ 38 und 40; Folge: kein Versetzungsschutz, nicht gerechnet.
* @nicht-modelliert 10008470/p141/abs5: Weiterbestellungen sind zulässig; kein Anspruch darauf.
* @nicht-modelliert 10008470/p141/abs9/satz2: Dauer der Betrauung nach Abs 1, 2 und 5; gerechnet in `besetzungA1`.
* @nicht-modelliert 10008470/p141/abs11: Dienstbereiche mit Versetzungspflicht nach § 41: befristete Betrauung statt Ernennung, nur für A 1; Folge: `besetzungA1` gilt dort nicht.
* @nicht-modelliert 10008470/p141a/abs6/satz2: Dienstunfähigkeit (§ 14) bleibt unberührt; steht in `BDG.Ruhestand`.
* @nicht-modelliert 10008470/p141a/abs11: Abberufung jederzeit ohne Gründe aus der Kabinettsverwendung, ohne §§ 38 und 40; Folge: kein Versetzungsschutz.
* @nicht-modelliert 10008470/p141b: Verweis auf die Regeln für Universitätslehrer für wissenschaftliche Beamte an Universitäten; Folge: die Module zu den §§ 155 bis 160a und 182 und 183 gelten, soweit die Verwendung dem entspricht.
* @nicht-modelliert 10008470/p140/abs1/satz2: Anmerkung zur Aufhebung von Abs 2; kein Normgehalt.
* @nicht-modelliert 10008470/p141/abs9/satz3: Anmerkung zur Aufhebung von Abs 10; kein Normgehalt.
* @nicht-modelliert 10008470/p141a/abs6/satz3: Anmerkung zur Aufhebung von Abs 7; kein Normgehalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 136 bis 141b BDG (Aufnahme, Ausbildungsphase, Amtstitel, befristete Funktionen, Wahrung der Einstufung), VwGH Ro 2014/12/0035, Ra 2023/12/0006 | `bdg_wahrung_nur_fuer_vorher`, `bdg_vertreten_nur_grundlaufbahn`, `bdg_hofrat_je_funktionsgruppe`, `bdg_aufnahme_ueber_fuenf_jahre`

namespace AustrianLawLean.BDG.Verwaltungsdienst

open AustrianLawLean.Grundlagen.Wertung

/-- Die Verwendungsgruppen des Allgemeinen Verwaltungsdienstes (§ 136 Abs 1). -/
inductive AGruppe | a1 | a2 | a3 | a4 | a5 | a6 | a7
  deriving DecidableEq, Repr

/-- Rang der Verwendungsgruppe: A 1 ist die höchste. -/
def AGruppe.rang : AGruppe → Nat
  | .a1 => 1 | .a2 => 2 | .a3 => 3 | .a4 => 4 | .a5 => 5 | .a6 => 6 | .a7 => 7

/-! ## Aufnahme aus dem Vertragsdienst (§§ 136a, 136b) -/

/-- Die Zeiten, um die sich die Fünfjahresfrist des § 136a Abs 1 verlängert, in Monaten. -/
structure Verlaengerung where
  /-- Beschäftigungsverbot nach §§ 3 bis 5 MSchG und Karenz nach MSchG oder VKG (Z 1 lit a). -/
  mschgKarenz : Nat
  /-- Präsenz-, Ausbildungs- oder Zivildienst und Ausbildungskarenz nach § 29c VBG (Z 2). -/
  dienstUndAusbildung : Nat
  /-- Dienstverhältnis als Militärperson auf Zeit (Z 3). -/
  militaerperson : Nat
  deriving DecidableEq, Repr

/-- § 136a Abs 2: die Verlängerung in Monaten (Z 1 bis 3). Höchstens drei Jahre nach Z 1, zwei Jahre nach Z 2, unbegrenzt nach Z 3.
    @key p136a/abs2/satz1 @key p136a/abs2/z1 @key p136a/abs2/z2 @key p136a/abs2/z3 -/
def verlaengerungMonate (v : Verlaengerung) : Nat :=
  (if 0 < v.mschgKarenz then min 36 (v.mschgKarenz + min 24 v.dienstUndAusbildung) else min 24 v.dienstUndAusbildung)
    + v.militaerperson

/-- § 136a Abs 4: Die Frist gilt nicht für Vertragsbedienstete der Entlohnungsschemata I und II (Z 1) und für Altfälle mit Grundausbildung vor 1999 (Z 2).
    § 136b Abs 3: In den Fällen des § 136b Abs 1 und 2 und des § 9 Abs 2 und 3 BMG ist die Ernennung trotzdem zulässig.
    @key p136a/abs1 @key p136a/abs3 @key p136a/abs4/satz1 @key p136a/abs4/z1 @key p136b/abs3
    Ergebnis false heißt: die Verleihung der Planstelle ist unwirksam. -/
def aufnahmeZulaessig (dienstzeitMonate : Nat) (v : Verlaengerung) (vbSchemaIoderII altfallGrundausbildung sonderfall136b : Bool) : Bool :=
  vbSchemaIoderII || altfallGrundausbildung || sonderfall136b || decide (dienstzeitMonate ≤ 60 + verlaengerungMonate v)

/-- Befund: Ohne Verlängerung und ohne Ausnahme ist nach mehr als 60 Monaten Bundesdienst keine Aufnahme mehr möglich. -/
theorem bdg_aufnahme_ueber_fuenf_jahre (m : Nat) (h : 60 < m) :
    aufnahmeZulaessig m ⟨0, 0, 0⟩ false false false = false := by
  have h' : ¬ m ≤ 60 := by omega
  simp [aufnahmeZulaessig, verlaengerungMonate, h']

example :
    aufnahmeZulaessig 60 ⟨0, 0, 0⟩ false false false = true ∧ aufnahmeZulaessig 61 ⟨0, 0, 0⟩ false false false = false ∧
    aufnahmeZulaessig 61 ⟨0, 0, 0⟩ true false false = true ∧ aufnahmeZulaessig 61 ⟨0, 0, 0⟩ false true false = true ∧
    aufnahmeZulaessig 61 ⟨0, 0, 0⟩ false false true = true ∧
    -- 40 Monate Karenz: höchstens 36 Monate
    verlaengerungMonate ⟨40, 0, 0⟩ = 36 ∧
    -- 20 Monate Karenz und 30 Monate Zivildienst: nur 24 davon zählen, Summe 36 gedeckelt
    verlaengerungMonate ⟨10, 30, 0⟩ = 34 ∧ verlaengerungMonate ⟨20, 30, 0⟩ = 36 ∧
    -- ohne Karenz: Dienst höchstens zwei Jahre
    verlaengerungMonate ⟨0, 30, 0⟩ = 24 ∧ verlaengerungMonate ⟨0, 9, 0⟩ = 9 ∧
    verlaengerungMonate ⟨40, 30, 48⟩ = 84 ∧
    aufnahmeZulaessig 96 ⟨12, 0, 24⟩ false false false = true ∧ aufnahmeZulaessig 97 ⟨12, 0, 24⟩ false false false = false := by
  decide

/-- § 136b Abs 1 und 2: Anspruch auf Aufnahme in das öffentlich-rechtliche Dienstverhältnis (mit Antrag): Vertragsbedienstete mit einer besonders
    wichtigen Funktion oder als Rechtspfleger. false heißt nur, dass § 136b keinen Anspruch gibt.
    @key p136b/abs1/satz2 @key p136b/abs2 -/
def anspruchAufnahme136b (vertragsbediensteter besondereFunktion rechtspfleger antrag : Bool) : Bool :=
  vertragsbediensteter && (besondereFunktion || rechtspfleger) && antrag

example : anspruchAufnahme136b true true false true = true ∧ anspruchAufnahme136b true false true true = true ∧
    anspruchAufnahme136b true false false true = false ∧ anspruchAufnahme136b false true true true = false ∧
    anspruchAufnahme136b true true true false = false := by decide

/-! ## Bewertung der Arbeitsplätze (§ 137, gleich in §§ 143, 147) -/

/-- § 137 Abs 8 und 9 (wortgleich § 143 Abs 6 und 7, § 147 Abs 6 und 7): Verwendung nur auf einem Arbeitsplatz, der bewertet, zugeordnet und im
    Personalplan ausgewiesen ist. .nein, wenn es daran fehlt, sonst `.offen` (andere Regeln).
    @key p137/abs8 @key p143/abs5 @key p143/abs6 @key p147/abs5 @key p147/abs6 -/
def verwendungAufArbeitsplatz (bewertetZugeordnet imPersonalplan : Bool) : Wertung :=
  if bewertetZugeordnet && imPersonalplan then .offen else .nein

/-- § 137 Abs 9: Ist die Wertigkeit durch unanfechtbaren Bescheid festgestellt und der Sachverhalt derselbe, ist ein neuerliches Anbringen
    zurückzuweisen. Ergebnis `.ja` heißt: zurückzuweisen.
    @key p137/abs9 @key p143/abs7 @key p147/abs7 -/
def neuerlichesAnbringenZurueckweisen (bescheidFestgestellt rechtsmittelNochOffen : Bool) (gleicherSachverhalt : Wertung) : Wertung :=
  if bescheidFestgestellt && !rechtsmittelNochOffen then gleicherSachverhalt else .offen

example : verwendungAufArbeitsplatz true true = .offen ∧ verwendungAufArbeitsplatz false true = .nein ∧ verwendungAufArbeitsplatz true false = .nein ∧
    neuerlichesAnbringenZurueckweisen true false .ja = .ja ∧ neuerlichesAnbringenZurueckweisen true false .nein = .nein ∧
    neuerlichesAnbringenZurueckweisen true true .ja = .offen ∧ neuerlichesAnbringenZurueckweisen false false .ja = .offen := by decide

/-! ## Ausbildungsphase (§ 138) -/

/-- § 138 Abs 2: Dauer der Ausbildungsphase in Monaten; für A 6 und A 7 nennt das Gesetz keine.
    @key p138/abs2 -/
def ausbildungsphaseMonate : AGruppe → Option Nat
  | .a1 | .a2 => some 48
  | .a3 => some 24
  | .a4 | .a5 => some 12
  | _ => none

/-- § 138 Abs 1, 3 und 5: Ist die Beamtin oder der Beamte (noch) in die Grundlaufbahn einzustufen? `angerechnet` sind die tatsächlich angerechneten
    Vordienstzeiten (Abs 3 ist Ermessen). `leitung` und `kabinett` sind die Ausnahmen des Abs 5. none: für A 6 und A 7 keine Ausbildungsphase.
    @key p138/abs1 @key p138/abs3 @key p138/abs5 -/
def mussGrundlaufbahn (g : AGruppe) (dienstmonate angerechnet : Nat) (leitung kabinett : Bool) : Option Bool :=
  if leitung || kabinett then some false
  else (ausbildungsphaseMonate g).map (fun m => decide (dienstmonate + angerechnet < m))

/-- § 138 Abs 4: In der Ausbildungsphase keine Vertretungstätigkeiten, außer bei zwingenden Gründen; probeweise Verwendung zählt nicht als Vertretung.
    .nein heißt: nicht heranzuziehen; `.offen` heißt: das Gesetz verbietet es nicht.
    @key p138/abs4/satz1 @key p138/abs4/satz2 -/
def vertretungZulaessig (inAusbildungsphase nurProbeweise : Bool) (zwingendeGruende : Wertung) : Wertung :=
  if !inAusbildungsphase || nurProbeweise then .offen else if zwingendeGruende = .nein then .nein else .offen

example : mussGrundlaufbahn .a1 47 0 false false = some true ∧ mussGrundlaufbahn .a1 48 0 false false = some false ∧
    mussGrundlaufbahn .a2 30 18 false false = some false ∧ mussGrundlaufbahn .a3 23 0 false false = some true ∧
    mussGrundlaufbahn .a3 24 0 false false = some false ∧ mussGrundlaufbahn .a4 11 0 false false = some true ∧
    mussGrundlaufbahn .a5 12 0 false false = some false ∧ mussGrundlaufbahn .a6 0 0 false false = none ∧
    mussGrundlaufbahn .a7 0 0 false false = none ∧ mussGrundlaufbahn .a1 0 0 true false = some false ∧
    mussGrundlaufbahn .a1 0 0 false true = some false ∧
    vertretungZulaessig true false .nein = .nein ∧ vertretungZulaessig true false .ja = .offen ∧
    vertretungZulaessig true true .nein = .offen ∧ vertretungZulaessig false false .nein = .offen := by decide

/-! ## Gleichwertige Verwendungszeiten (§ 139) -/

/-- Die alten Verwendungs- und Entlohnungsgruppen des § 139 Abs 2. -/
inductive AlteGruppe | a | b | c | d | e | p1 | p2 | p3 | p4 | p5
  deriving DecidableEq, Repr

/-- § 139 Abs 2: Welche Verwendungsgruppen des Allgemeinen Verwaltungsdienstes entsprechen? Für D und P 3 sind es zwei (A 4 oder A 5).
    @key p139/abs2 -/
def entsprichtA : AlteGruppe → List AGruppe
  | .a => [.a1] | .b => [.a2] | .c => [.a3] | .d => [.a4, .a5] | .e => [.a7]
  | .p1 => [.a3] | .p2 => [.a4] | .p3 => [.a4, .a5] | .p4 => [.a6] | .p5 => [.a7]

/-- Wie die Verwendungszeit zurückgelegt wurde (§ 139 Abs 1 und 3). -/
inductive Zeit
  | verwendungsgruppe (g : AGruppe)
  | andereBesoldungsgruppe (gleichOderHoeher : Wertung)
  | vertragsbediensteter (gleichOderHoeher : Wertung)
  | alteGruppe (g : AlteGruppe)
  | betrautMitAufgaben (g : AGruppe)
  deriving DecidableEq, Repr

/-- § 139 Abs 1 bis 3: Gilt die in Anlage 1 verlangte Zeit in der Verwendungsgruppe `verlangt` als erbracht? Die eigene Gruppe zählt ohnehin;
    eine alte Gruppe zählt auch, wenn sie einer höheren als der verlangten Gruppe entspricht.
    @key p139/abs1 -/
def zeitAlsErbracht (verlangt : AGruppe) : Zeit → Wertung
  | .verwendungsgruppe g => if g.rang ≤ verlangt.rang then .ja else .offen
  | .andereBesoldungsgruppe w => w
  | .vertragsbediensteter w => w
  | .alteGruppe g => if (entsprichtA g).any (fun h => h.rang ≤ verlangt.rang) then .ja else .offen
  | .betrautMitAufgaben g => if g.rang ≤ verlangt.rang then .ja else .offen

/-- § 139 Abs 4: Die Grundausbildung für A, B, C, D oder P 3 ist einer für die vergleichbare Verwendungsgruppe gleichzuhalten.
    @key p139/abs4 -/
def grundausbildungGleich (alt : AlteGruppe) (g : AGruppe) : Bool :=
  (alt == .a || alt == .b || alt == .c || alt == .d || alt == .p3) && (entsprichtA alt).contains g

example : zeitAlsErbracht .a2 (.verwendungsgruppe .a1) = .ja ∧ zeitAlsErbracht .a2 (.verwendungsgruppe .a3) = .offen ∧
    zeitAlsErbracht .a2 (.andereBesoldungsgruppe .nein) = .nein ∧ zeitAlsErbracht .a2 (.vertragsbediensteter .ja) = .ja ∧
    zeitAlsErbracht .a4 (.alteGruppe .d) = .ja ∧ zeitAlsErbracht .a5 (.alteGruppe .d) = .ja ∧ zeitAlsErbracht .a6 (.alteGruppe .d) = .ja ∧
    zeitAlsErbracht .a3 (.alteGruppe .d) = .offen ∧ zeitAlsErbracht .a2 (.alteGruppe .a) = .ja ∧
    zeitAlsErbracht .a6 (.alteGruppe .p4) = .ja ∧ zeitAlsErbracht .a3 (.betrautMitAufgaben .a2) = .ja ∧
    entsprichtA .e = [.a7] ∧ entsprichtA .p5 = [.a7] ∧ entsprichtA .p2 = [.a4] ∧ entsprichtA .p1 = [.a3] ∧
    grundausbildungGleich .d .a5 = true ∧ grundausbildungGleich .p3 .a4 = true ∧ grundausbildungGleich .e .a7 = false ∧
    grundausbildungGleich .b .a1 = false := by decide

/-! ## Amtstitel (§ 140) -/

/-- Die Amtstitel der Tabelle des § 140 Abs 1. -/
inductive Amtstitel
  | kommissaer | rat | oberrat | hofrat | revident | oberrevident | amtsrat | amtsdirektor
  | kontrollor | oberkontrollor | fachinspektor | fachoberinspektor | amtsassistent | oberamtsassistent
  | amtswart | oberamtswart
  deriving DecidableEq, Repr

/-- § 140 Abs 1: Amtstitel nach Verwendungsgruppe, Funktionsgruppe (fg, 0 = Grundlaufbahn) und Besoldungsdienstalter in Monaten.
    nur1_12a: Das Hochschulerfordernis ist nur nach Z 1.12a der Anlage 1 erfüllt. „Hofrätin“ wird in der Parlamentsdirektion zur
    „Parlamentsrätin“, an den übrigen Zentralstellen zur „Ministerialrätin“ (`hofratStattMinisterialrat`). Die Wirkung eines höheren Dienstalters
    ruht während eines Disziplinarverfahrens (`titelwirkung`).
    @key p140/abs1/satz1 -/
def amtstitel (g : AGruppe) (fg bda : Nat) (nur1_12a : Bool) : Amtstitel :=
  match g with
  | .a1 =>
    let rat := if nur1_12a then 144 else 120
    let ober := if nur1_12a then 186 else 162
    let hofrat24 := if nur1_12a then 258 else 234
    let hofrat56 := if nur1_12a then 234 else 210
    if 7 ≤ fg then .hofrat
    else if 5 ≤ fg && hofrat56 ≤ bda then .hofrat
    else if 2 ≤ fg && fg ≤ 4 && hofrat24 ≤ bda then .hofrat
    else if ober ≤ bda then .oberrat else if rat ≤ bda then .rat else .kommissaer
  | .a2 => if 198 ≤ bda then (if fg ≤ 2 then .amtsrat else .amtsdirektor) else if 120 ≤ bda then .oberrevident else .revident
  | .a3 => if 204 ≤ bda then (if fg ≤ 2 then .fachinspektor else .fachoberinspektor) else if 120 ≤ bda then .oberkontrollor else .kontrollor
  | .a4 => if 204 ≤ bda then (if fg = 0 then .kontrollor else .oberkontrollor) else if 120 ≤ bda then .oberamtsassistent else .amtsassistent
  | .a5 => if 204 ≤ bda then .oberamtsassistent else .amtsassistent
  | .a6 | .a7 => if 204 ≤ bda then .oberamtswart else .amtswart

/-- In der Parlamentsdirektion heißt der Hofratstitel „Parlamentsrat“, an den übrigen Zentralstellen „Ministerialrat“, sonst „Hofrat“. -/
def hofratStattMinisterialrat (zentralstelle parlamentsdirektion : Bool) : String :=
  if parlamentsdirektion then "Parlamentsrätin oder Parlamentsrat"
  else if zentralstelle then "Ministerialrätin oder Ministerialrat" else "Hofrätin oder Hofrat"

/-- Befund: Dasselbe Besoldungsdienstalter (hier 17 Jahre sechs Monate) gibt je nach Funktionsgruppe verschiedene Titel. -/
theorem bdg_hofrat_je_funktionsgruppe :
    amtstitel .a1 7 0 false = .hofrat ∧ amtstitel .a1 5 210 false = .hofrat ∧ amtstitel .a1 4 210 false = .oberrat ∧
    amtstitel .a1 4 234 false = .hofrat ∧ amtstitel .a1 1 600 false = .oberrat ∧ amtstitel .a1 0 600 false = .oberrat := by decide

example : amtstitel .a1 0 119 false = .kommissaer ∧ amtstitel .a1 0 120 false = .rat ∧ amtstitel .a1 0 161 false = .rat ∧
    amtstitel .a1 0 162 false = .oberrat ∧ amtstitel .a1 0 143 true = .kommissaer ∧ amtstitel .a1 0 144 true = .rat ∧
    amtstitel .a1 0 185 true = .rat ∧ amtstitel .a1 0 186 true = .oberrat ∧ amtstitel .a1 2 233 false = .oberrat ∧
    amtstitel .a1 6 209 false = .oberrat ∧ amtstitel .a1 6 233 true = .oberrat ∧ amtstitel .a1 6 234 true = .hofrat ∧
    amtstitel .a1 4 257 true = .oberrat ∧ amtstitel .a1 4 258 true = .hofrat ∧
    amtstitel .a2 0 119 false = .revident ∧ amtstitel .a2 5 120 false = .oberrevident ∧ amtstitel .a2 2 197 false = .oberrevident ∧
    amtstitel .a2 2 198 false = .amtsrat ∧ amtstitel .a2 3 198 false = .amtsdirektor ∧
    amtstitel .a3 0 119 false = .kontrollor ∧ amtstitel .a3 0 120 false = .oberkontrollor ∧ amtstitel .a3 2 204 false = .fachinspektor ∧
    amtstitel .a3 3 204 false = .fachoberinspektor ∧ amtstitel .a3 3 203 false = .oberkontrollor ∧
    amtstitel .a4 0 119 false = .amtsassistent ∧ amtstitel .a4 1 120 false = .oberamtsassistent ∧
    amtstitel .a4 0 204 false = .kontrollor ∧ amtstitel .a4 1 204 false = .oberkontrollor ∧
    amtstitel .a5 0 203 false = .amtsassistent ∧ amtstitel .a5 0 204 false = .oberamtsassistent ∧
    amtstitel .a6 0 203 false = .amtswart ∧ amtstitel .a6 0 204 false = .oberamtswart ∧ amtstitel .a7 0 204 false = .oberamtswart ∧
    hofratStattMinisterialrat true false = "Ministerialrätin oder Ministerialrat" ∧
    hofratStattMinisterialrat true true = "Parlamentsrätin oder Parlamentsrat" ∧
    hofratStattMinisterialrat false false = "Hofrätin oder Hofrat" := by decide

/-- Die Verwendungsbezeichnung im höheren Dienst bei einer Landespolizeidirektion in Uniform (§ 140 Abs 3): bis zu einem Besoldungsdienstalter von
    fünfeinhalb Jahren „Kommissär“, ab dann bis zu 13 Jahren und sechs Monaten „Rat“; darüber nennt die Stelle keine.
    (Lesart: die obere Grenze ist eingeschlossen.) -/
def lpdUniformBezeichnung (bda : Nat) : Option Amtstitel :=
  if bda < 66 then some .kommissaer else if bda ≤ 162 then some .rat else none

example : lpdUniformBezeichnung 65 = some .kommissaer ∧ lpdUniformBezeichnung 66 = some .rat ∧ lpdUniformBezeichnung 162 = some .rat ∧
    lpdUniformBezeichnung 163 = none := by decide

/-- Wie ein Disziplinarverfahren ausging. -/
inductive Disziplinarausgang | laeuft | eingestelltOderFreispruch | schuldspruchOhneStrafe | schuldspruchMitStrafe
  deriving DecidableEq, Repr

/-- Wirkung eines höheren Dienstalters oder einer höheren Funktionsgruppe auf den Titel. -/
inductive Titelwirkung | tritEin | gehemmt | rueckwirkend | kannFestgestelltWerden | offen
  deriving DecidableEq, Repr

/-- § 140 Abs 5: Während eines Disziplinarverfahrens tritt die Wirkung nicht ein; bei Einstellung oder Freispruch rückwirkend; bei Schuldspruch ohne
    Strafe kann sie rückwirkend festgestellt werden, wenn die Schuld gering ist, keine oder nur unbedeutende Folgen eingetreten sind und keine
    dienstlichen Interessen entgegenstehen (geringeSchuld, unbedeutendeFolgen, keineDienstinteressen).
    @key p140/abs5 -/
def titelwirkung (verfahren : Option Disziplinarausgang) (geringeSchuld unbedeutendeFolgen keineDienstinteressen : Bool) : Titelwirkung :=
  match verfahren with
  | none => .tritEin
  | some .laeuft => .gehemmt
  | some .eingestelltOderFreispruch => .rueckwirkend
  | some .schuldspruchOhneStrafe => if geringeSchuld && unbedeutendeFolgen && keineDienstinteressen then .kannFestgestelltWerden else .offen
  | some .schuldspruchMitStrafe => .offen

example : titelwirkung none false false false = .tritEin ∧ titelwirkung (some .laeuft) true true true = .gehemmt ∧
    titelwirkung (some .eingestelltOderFreispruch) false false false = .rueckwirkend ∧
    titelwirkung (some .schuldspruchOhneStrafe) true true true = .kannFestgestelltWerden ∧
    titelwirkung (some .schuldspruchOhneStrafe) false true true = .offen ∧
    titelwirkung (some .schuldspruchOhneStrafe) true false true = .offen ∧
    titelwirkung (some .schuldspruchOhneStrafe) true true false = .offen ∧
    titelwirkung (some .schuldspruchMitStrafe) true true true = .offen := by decide

/-! ## Befristete Funktionen in A 1 (§ 141) -/

/-- Die Art, wie ein Arbeitsplatz in A 1, Funktionsgruppe 7 bis 9, besetzt wird. -/
inductive Funktionsart
  | regulaer | generalsekretaerErnennung | regierungssprecherErnennung
  | kabinettOderStaatssekretaerBuero | generalsekretaerBetrauung | regierungssprecherBetrauung | mitVerbleibAndereDienststelle
  deriving DecidableEq, Repr

/-- Das Ergebnis: Ernennung oder Betrauung, befristet auf `jahre` oder auf die Dauer einer Funktion oder Verwendung. -/
inductive Besetzung
  | ernennungFuenfJahre | ernennungDauerDerFunktion | betrauungDauerDerVerwendung | betrauungDauerDerFunktion | betrauungFuenfJahre
  deriving DecidableEq, Repr

/-- § 141 Abs 1, 1a, 2 und 9: Wer die Ernennungserfordernisse für A 1 nicht erfüllt, kann nur betraut werden (a1Erfordernisse = false), und zwar nur mit den
    in Abs 1 und 2 angeführten Arbeitsplätzen. none: Für die Ernennungsfälle des Abs 1a gibt Abs 9 keine Betrauung vor.
    @key p141/abs1/satz1 @key p141/abs1a @key p141/abs2 @key p141/abs9/satz1 -/
def besetzungA1 (a : Funktionsart) (a1Erfordernisse : Bool) : Option Besetzung :=
  match a, a1Erfordernisse with
  | .regulaer, true => some .ernennungFuenfJahre
  | .regulaer, false => some .betrauungFuenfJahre
  | .generalsekretaerErnennung, true | .regierungssprecherErnennung, true => some .ernennungDauerDerFunktion
  | .generalsekretaerErnennung, false | .regierungssprecherErnennung, false => none
  | .kabinettOderStaatssekretaerBuero, _ => some .betrauungDauerDerVerwendung
  | .generalsekretaerBetrauung, _ | .regierungssprecherBetrauung, _ => some .betrauungDauerDerFunktion
  | .mitVerbleibAndereDienststelle, _ => some .betrauungFuenfJahre

example : besetzungA1 .regulaer true = some .ernennungFuenfJahre ∧ besetzungA1 .regulaer false = some .betrauungFuenfJahre ∧
    besetzungA1 .generalsekretaerErnennung true = some .ernennungDauerDerFunktion ∧
    besetzungA1 .regierungssprecherErnennung false = none ∧
    besetzungA1 .kabinettOderStaatssekretaerBuero true = some .betrauungDauerDerVerwendung ∧
    besetzungA1 .generalsekretaerBetrauung false = some .betrauungDauerDerFunktion ∧
    besetzungA1 .regierungssprecherBetrauung true = some .betrauungDauerDerFunktion ∧
    besetzungA1 .mitVerbleibAndereDienststelle true = some .betrauungFuenfJahre := by decide

/-- § 141 Abs 1 Satz 2: Fällt die Besetzung nicht mit dem Tag der Ernennung zusammen, wirkt die Ernennung auf den Tag der Besetzung zurück. Tage als Ordinalzahl.
    @key p141/abs1/satz2 -/
def wirksamkeitErnennung (ernennung besetzung : Nat) : Nat := if besetzung < ernennung then besetzung else ernennung

example : wirksamkeitErnennung 10 5 = 5 ∧ wirksamkeitErnennung 10 10 = 10 ∧ wirksamkeitErnennung 5 10 = 5 := by decide

/-- § 141 Abs 6: Endet die befristete Funktion ohne Weiterbestellung und bleibt die Person im Dienststand, ist ein anderer Arbeitsplatz zuzuweisen; ohne
    schriftliche Zustimmung nicht unter Funktionsgruppe 4 von A 1. Ohne Zuweisung wird kraft Gesetzes in Funktionsgruppe 4 übergeleitet.
    @key p141/abs6 @key p141/abs3/satz1 -/
def endeFunktionEinstufung (neuerArbeitsplatzFg : Option Nat) (zustimmung : Bool) : Nat :=
  match neuerArbeitsplatzFg with
  | none => 4
  | some f => if zustimmung then f else max 4 f

/-- § 141 Abs 7 und 8: Abberufung aus der Kabinettsverwendung (Abs 2 Z 1). Wer drei Jahre auf Arbeitsplätzen der Funktionsgruppen 7 bis 9 (oder
    gleichwertigen) nachweist, fällt unter Abs 6; sonst bleibt mindestens die Einstufung vor der befristeten Funktion (`vorher`) geschützt.
    @key p141/abs7 @key p141/abs8 -/
def abberufungKabinettEinstufung (zeitInFg7bis9Monate vorher : Nat) (neuerArbeitsplatzFg : Option Nat) (zustimmung : Bool) : Nat :=
  if 36 ≤ zeitInFg7bis9Monate then endeFunktionEinstufung neuerArbeitsplatzFg zustimmung
  else match neuerArbeitsplatzFg with
    | none => vorher
    | some f => if zustimmung then f else max vorher f

example : endeFunktionEinstufung none false = 4 ∧ endeFunktionEinstufung (some 2) false = 4 ∧ endeFunktionEinstufung (some 2) true = 2 ∧
    endeFunktionEinstufung (some 6) false = 6 ∧
    abberufungKabinettEinstufung 35 6 (some 2) false = 6 ∧ abberufungKabinettEinstufung 36 6 (some 2) false = 4 ∧
    abberufungKabinettEinstufung 12 3 none false = 3 ∧ abberufungKabinettEinstufung 12 3 (some 1) true = 1 ∧
    abberufungKabinettEinstufung 12 3 (some 5) false = 5 := by decide

/-! ## Wahrung der Einstufung (§ 141a; Schema auch für §§ 145b, 152c) -/

/-- Der Grund der Versetzung oder Verwendungsänderung. -/
inductive Grund
  | organisationsaenderung
  | krankheit (vorsaetzlich : Bool)
  | bewerbungHoeher (neueFunktionsgruppeHoeher : Bool)
  | sonstiger (schuldhaft : Wertung)
  deriving DecidableEq, Repr

/-- Hat die Beamtin oder der Beamte den Grund zu vertreten (Abs 4 zu §§ 141a, 145b, 152c)? Bei sonstigen Gründen entscheidet die schuldhafte Verletzung von
    Dienstgeberinteressen (VwGH Ro 2014/12/0035). `.offen` bei einer Bewerbung ohne höhere Funktionsgruppe: Abs 4 Z 3 sagt dazu nichts.
    @key p141a/abs4 -/
def vertretenNach141a : Grund → Wertung
  | .organisationsaenderung => .nein
  | .krankheit v => if v then .ja else .nein
  | .bewerbungHoeher h => if h then .nein else .offen
  | .sonstiger w => w

example : vertretenNach141a .organisationsaenderung = .nein ∧ vertretenNach141a (.krankheit false) = .nein ∧
    vertretenNach141a (.krankheit true) = .ja ∧ vertretenNach141a (.bewerbungHoeher true) = .nein ∧
    vertretenNach141a (.bewerbungHoeher false) = .offen ∧ vertretenNach141a (.sonstiger .ja) = .ja ∧
    vertretenNach141a (.sonstiger .nein) = .nein ∧ vertretenNach141a (.sonstiger .offen) = .offen := by decide

/-- Die geschützte Funktionsgruppe (0 = Grundlaufbahn), unter die ohne schriftliche Zustimmung nicht unterschritten werden darf.
    `schwelle`: die in Abs 1 für die Verwendungsgruppe genannte Funktionsgruppe. `bisher`: die höchste innegehabte Funktionsgruppe. none: aus den
    Wahrungsregeln folgt keine Untergrenze (kein Schutz nach Abs 1 für niedrigere, oder offen, ob der Grund zu vertreten ist).
    Abs 1 (unverschuldet, Schutz bis zur Schwelle), Abs 2 (kein neuer Arbeitsplatz), Abs 3 (zu vertreten: nur Grundlaufbahn).
    @key p141a/abs2 @key p141a/abs3 -/
def wahrungsUntergrenze (schwelle bisher : Nat) (vertreten : Wertung) (neuerArbeitsplatz : Bool) : Option Nat :=
  match vertreten with
  | .ja => some 0
  | .nein => if schwelle ≤ bisher then some schwelle else if neuerArbeitsplatz then none else some 0
  | .offen => none

/-- § 141a Abs 1: die Schwellen je Verwendungsgruppe (A 5 bis A 7 sind nicht genannt).
    @key p141a/abs1 -/
def schwelle141a : AGruppe → Option Nat
  | .a1 => some 2 | .a2 => some 3 | .a3 => some 3 | .a4 => some 2 | _ => none

/-- Befund: Geschützt ist nur, wer zuvor mindestens die Schwelle erreicht hatte (beim neuen Arbeitsplatz sonst keine Untergrenze aus Abs 1). -/
theorem bdg_wahrung_nur_fuer_vorher (s b : Nat) (h : b < s) : wahrungsUntergrenze s b .nein true = none := by
  have h' : ¬ s ≤ b := by omega
  simp [wahrungsUntergrenze, h']

/-- Befund: Wer den Grund zu vertreten hat, ist nur auf die Grundlaufbahn geschützt. -/
theorem bdg_vertreten_nur_grundlaufbahn (s b : Nat) (n : Bool) : wahrungsUntergrenze s b .ja n = some 0 := rfl

example : schwelle141a .a1 = some 2 ∧ schwelle141a .a2 = some 3 ∧ schwelle141a .a3 = some 3 ∧ schwelle141a .a4 = some 2 ∧
    schwelle141a .a5 = none ∧ schwelle141a .a6 = none ∧ schwelle141a .a7 = none ∧
    wahrungsUntergrenze 2 2 .nein true = some 2 ∧ wahrungsUntergrenze 2 1 .nein true = none ∧ wahrungsUntergrenze 2 1 .nein false = some 0 ∧
    wahrungsUntergrenze 3 6 .nein false = some 3 ∧ wahrungsUntergrenze 2 5 .offen true = none := by decide

/-- § 141a Abs 5: Nach der Abberufung von einer befristeten Funktion nach § 141 gelten statt Abs 1 Z 1 die Regeln des § 141 Abs 6 bis 8.
    Die Untergrenze dafür liefert `endeFunktionEinstufung` bzw. `abberufungKabinettEinstufung`.
    @key p141a/abs5 -/
def nachBefristeterFunktion (zeitInFg7bis9Monate vorher : Nat) (kabinett : Bool) (neu : Option Nat) (zustimmung : Bool) : Nat :=
  if kabinett then abberufungKabinettEinstufung zeitInFg7bis9Monate vorher neu zustimmung else endeFunktionEinstufung neu zustimmung

example : nachBefristeterFunktion 12 6 true (some 2) false = 6 ∧ nachBefristeterFunktion 12 6 false (some 2) false = 4 := by decide

/-- § 141a Abs 6 Satz 1: Eine niedrigere Funktionsgruppe ohne schriftliche Zustimmung ist nur nach § 141 oder auf Grund eines Verfahrens nach §§ 38, 40
    zulässig, abgesehen von § 41 und Abs 12. .nein heißt: unzulässig. `.offen`: aus diesem Satz folgt keine Schranke.
    @key p141a/abs6/satz1 @key p141a/abs8 -/
def rueckstufungOhneZustimmung (verfahren38oder40 nachParagraf141 faellParagraf41 faellAbs12 geschuetzteStufeUnterschritten nichtZuVertreten : Bool) : Wertung :=
  if geschuetzteStufeUnterschritten && nichtZuVertreten then .nein
  else if faellParagraf41 || faellAbs12 then .offen
  else if verfahren38oder40 || nachParagraf141 then .offen else .nein

example : rueckstufungOhneZustimmung false false false false false false = .nein ∧
    rueckstufungOhneZustimmung true false false false false false = .offen ∧
    rueckstufungOhneZustimmung false true false false false false = .offen ∧
    rueckstufungOhneZustimmung false false true false false false = .offen ∧
    rueckstufungOhneZustimmung false false false true false false = .offen ∧
    rueckstufungOhneZustimmung true true true true true true = .nein ∧
    rueckstufungOhneZustimmung true false false false true false = .offen := by decide

/-- § 141a Abs 9, 10 und 12: Wer in ein Kabinett oder gleichgestelltes Büro betraut wird und mit keinem anderen Arbeitsplatz dauernd betraut ist,
    bleibt in der bisherigen Einstufung. In den ersten drei Jahren gilt die Betrauung nicht als dauernd; danach ist eine dauernde Betrauung
    zulässig, wenn die Person nicht anderswo dauernd betraut ist.
    `monateVerwendung`: volle Monate seit Beginn. Ebenso § 145b Abs 9 (Exekutivdienst) und § 152c Abs 12 (Militärischer Dienst).
    @key p141a/abs10 @key p145b/abs9 @key p152c/abs12 -/
def dauerndeBetrauungImKabinett (monateVerwendung : Nat) (andererDauernderArbeitsplatz : Bool) : Bool :=
  decide (36 ≤ monateVerwendung) && !andererDauernderArbeitsplatz

/-- § 141a Abs 9: Bleibt die bisherige Einstufung? Nur mit Betrauung in Kabinett oder Büro und ohne anderen dauernden Arbeitsplatz.
    Ebenso § 145b Abs 8 und § 152c Abs 11. @key p141a/abs9 @key p145b/abs8 @key p152c/abs11 -/
def einstufungBleibtImKabinett (betrautImKabinett andererDauernderArbeitsplatz : Bool) : Wertung :=
  if betrautImKabinett && !andererDauernderArbeitsplatz then .ja else .offen

/-- § 141a Abs 12: Abberufung aus der Kabinettsbetrauung, bevor die dauernde Betrauung eingetreten ist: geschützt ist die Einstufung vor der Betrauung
    (ohne schriftliche Zustimmung); ohne Zuweisung eines Arbeitsplatzes erfolgt die Überleitung auf diese Einstufung.
    @key p141a/abs12 -/
def abberufungAusKabinettEinstufung (vorher : Nat) (neu : Option Nat) (zustimmung : Bool) : Nat :=
  match neu with
  | none => vorher
  | some f => if zustimmung then f else max vorher f

example : dauerndeBetrauungImKabinett 35 false = false ∧ dauerndeBetrauungImKabinett 36 false = true ∧
    dauerndeBetrauungImKabinett 36 true = false ∧ einstufungBleibtImKabinett true false = .ja ∧
    einstufungBleibtImKabinett true true = .offen ∧ einstufungBleibtImKabinett false false = .offen ∧
    abberufungAusKabinettEinstufung 5 (some 3) false = 5 ∧ abberufungAusKabinettEinstufung 5 (some 3) true = 3 ∧
    abberufungAusKabinettEinstufung 5 none false = 5 ∧ abberufungAusKabinettEinstufung 2 (some 4) false = 4 := by decide

example : [AGruppe.a1, .a2, .a3, .a4, .a5, .a6, .a7].map AGruppe.rang = [1, 2, 3, 4, 5, 6, 7] ∧
    verlaengerungMonate ⟨1, 30, 0⟩ = 25 ∧ zeitAlsErbracht .a3 (.verwendungsgruppe .a3) = .ja ∧
    zeitAlsErbracht .a3 (.betrautMitAufgaben .a3) = .ja ∧ zeitAlsErbracht .a3 (.betrautMitAufgaben .a4) = .offen ∧
    grundausbildungGleich .a .a1 = true ∧ grundausbildungGleich .b .a2 = true ∧ entsprichtA .p3 = [.a4, .a5] ∧
    amtstitel .a1 2 234 false = .hofrat ∧ amtstitel .a1 1 234 false = .oberrat ∧ amtstitel .a1 4 234 false = .hofrat ∧
    amtstitel .a1 5 209 false = .oberrat ∧ amtstitel .a4 0 203 false = .oberamtsassistent ∧ amtstitel .a4 0 204 false = .kontrollor := by decide

end AustrianLawLean.BDG.Verwaltungsdienst
