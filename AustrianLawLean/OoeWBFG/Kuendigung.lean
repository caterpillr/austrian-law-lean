import AustrianLawLean.StmkWFG.Eigentum

/-!
# Oö. Wohnbauförderungsgesetz 1993: Veräußerungsverbot, Kündigung, Einstellung und Fälligstellung (§§ 28 bis 30, 34)

Fassung: RIS, Landesrecht Oberösterreich, Oö. Wohnbauförderungsgesetz 1993 (Gesetzesnummer 10000366), abgefragt am 25. Dezember 2026. § 28 in
der Fassung ab 8. September 2021 (`LOO40022913`), § 29 ab 8. September 2021 (`LOO40022914`), § 30 ab 5. Februar 1993 (`LOO12005040`), § 34
ab 1. Jänner 2003 (`LOO40004023`).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 28 Abs 2** (`LOO40022913`): „Wurde ein Förderungsdarlehen im Sinne des § 9 zugesichert, so ist auf der Liegenschaft zugunsten des Landes ein
  Veräußerungsverbot einzuverleiben. Dieses wirkt gegen Dritte und bindet auch die Rechtsnachfolger.“
* **§ 28 Abs 3:** „Ist das Veräußerungsverbot einverleibt, so darf das Eigentum (Baurecht) an der Liegenschaft durch Rechtsgeschäft unter Lebenden
  nur mit schriftlicher Zustimmung des Landes übertragen werden.“
* **§ 28 Abs 4** (gekürzt): „Die Zustimmung gemäß Abs. 3 ist zu erteilen, wenn es sich beim Erwerber der Liegenschaft um einen Förderungswerber im
  Sinne des § 7 oder des § 13 handelt. […] Einer solchen Zustimmung bedarf es nicht, wenn 1. der Anteil am Mindestanteil (§ 13 Abs. 2
  Wohnungseigentumsgesetz 2002) an Ehegatten oder eingetragene Partner, die österreichische Staatsbürger oder diesen im Sinn des § 6 Abs. 9
  gleichgestellt sind, übertragen wird“
* **§ 28 Abs 5:** „Nach Ablauf von acht Jahren nach seiner Einverleibung hat das Land die Einwilligung zur Löschung des Veräußerungsverbotes zu
  erteilen, sofern das Förderungsdarlehen zurückgezahlt wurde bzw. keine Zuschüsse zu einem Darlehen mehr geleistet werden.“
* **§ 29 Abs 1** (`LOO40022914`, gekürzt): „In den Förderungsdarlehensverträgen (§ 9 und § 15) ist zu vereinbaren, daß das Förderungsdarlehen
  unter Einhaltung einer angemessenen Kündigungsfrist gekündigt wird, wenn 1. der Darlehensnehmer a) seine Zahlungsverpflichtungen trotz Mahnung
  nicht einhält, b) das Förderungsdarlehen oder die geförderte Wohnung widmungswidrig verwendet oder c) Bedingungen und Auflagen der Zusicherung
  nicht erfüllt; 2. der Eigentümer oder Mieter die geförderte Wohnung nicht dauernd bewohnt.“
* **§ 29 Abs 2 Z 1:** „im Zusammenhang mit Abs. 1 Z 2 der Eigentümer oder Mieter die geförderte Wohnung aus berücksichtigungswürdigen Gründen, wie
  z. B. wegen eines Kur- oder Krankenhausaufenthaltes oder aus zwingenden beruflichen Gründen, vorübergehend nicht bewohnt;“
* **§ 29 Abs 3** (gekürzt): „Die Zuschüsse zu einem Darlehen (§ 10 und § 16) sind einzustellen und zu Unrecht erhaltene Zuschüsse zurückzufordern
  wenn 1. das bezuschußte Hypothekardarlehen oder das Förderungsdarlehen gekündigt wurde“
* **§ 29 Abs 4:** „Die Bauzuschüsse (§ 16a) sind zurückzufordern, wenn Bedingungen und Auflagen der Zusicherung nicht eingehalten wurden.“
* **§ 30** (`LOO12005040`): „Das Förderungsdarlehen kann ohne Kündigung fällig gestellt werden, wenn über das Vermögen des Darlehensschuldners der
  Konkurs oder das Ausgleichsverfahren eröffnet wird und schutzwürdige Interessen von Wohnungsinhabern oder künftigen Wohnungsinhabern durch die
  Fälligkeit nicht gefährdet werden.“
* **§ 34 Abs 2** (`LOO40004023`, gekürzt): „Auf Bauvorhaben, denen die Zusicherungen nach den als Landesgesetz geltenden Bestimmungen des
  Wohnbauförderungsgesetzes 1954, der Wohnbauförderungsgesetze 1968 und 1984 und des Wohnhaussanierungsgesetzes sowie des
  Wohnungsverbesserungsgesetzes erteilt wurden, sind die Kündigungs- und Einstellungsgründe gemäß § 29“
* **§ 34 Abs 3:** „§ 28 Abs. 4 gilt sinngemäß auch für Darlehen, die auf Grund des Wohnbauförderungsgesetzes 1954 oder der als Landesgesetz
  geltenden Bestimmungen der Wohnbauförderungsgesetze 1968 und 1984 sowie des Wohnhaussanierungsgesetzes gewährt worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 28 und 29 gelten in der zitierten Fassung ab 8. September 2021 (LGBl. Nr. 91/2021). Die Fassungen davor (`LOO40018294`, `LOO40018295`,
abgerufen mit Stand 7. September 2021) nennen in § 28 Abs 5 und § 29 Abs 3 „Annuitäten- oder Zinsenzuschüsse“ statt der „Zuschüsse zu einem
Darlehen“. Eine Übergangsbestimmung der Novelle 2021 ist im konsolidierten Text nicht enthalten. Die Funktionen zu §§ 28 und 29 geben vor dem
8. September 2021 keine Antwort, § 30 vor dem 5. Februar 1993. § 34 Abs 2 und 3 gelten seit 1. Jänner 2003.

## Rechtsprechung

Abgefragt (25. 12. 2026): `ris.py judikatur "Oö. WFG 1993 §28"` und `§29` bei `Justiz`, `Vwgh` und `Lvwg`, die Suchworte ‚Oö.
Wohnbauförderungsgesetz Veräußerungsverbot‘ bei `Justiz` und `Vwgh`: keine Treffer. Es gibt deshalb keinen Rechtsprechungssatz in dieser Datei.

## Befunde

* **Das Veräußerungsverbot hängt am Förderungsdarlehen nach § 9** (`verbot_nur_darlehen`): Für ein Sanierungsdarlehen nach § 15 oder einen
  Zuschuss allein ordnet § 28 Abs 2 kein Verbot an. Die Steiermark knüpft an jede rückzahlbare Förderung (`StmkWFG.Eigentum`).
* **Partner ohne Staatsbürgerschaft brauchen für den Mindestanteil die Zustimmung** (`mindestanteil_partner_ohne_gleichstellung`): Anders als
  die Steiermark verlangt Oberösterreich die österreichische Staatsbürgerschaft oder die Gleichstellung.
* **§ 34 nennt das Oö. Gesetz von 1990 nicht** (`altrecht_1990_ungeregelt`): § 34 Abs 2 zählt die Gesetze 1954, 1968 und 1984, das
  Wohnhaussanierungsgesetz und das Wohnungsverbesserungsgesetz auf, § 31 Abs 1 nennt daneben das Oö. Wohnbauförderungsgesetz 1990. Das Modell
  antwortet dafür „nicht geregelt“; § 34 Abs 1 und § 35 sagen dazu nichts.

## Nicht modelliert

* @nicht-modelliert 10000366/p28/abs1: Verfügungs- und Pfändungsverbot über den Anspruch aus der Zusicherung.
* @nicht-modelliert 10000366/p28/abs6: Löschung des Belastungsverbots nach § 7 Abs 3 Z 2 mit der Endabrechnung.
* Die Frist der Kündigung: „angemessen“, vom Vertrag bestimmt.
* Die Bedingungen, von denen das Land die Zustimmung nach § 28 Abs 4 Satz 2 abhängig machen kann, und die Verordnungen nach § 33.
* Wer „Förderungswerber im Sinne des § 7 oder des § 13“ ist, ist eine Eingabe (siehe `OoeWBFG.Foerderungswerber`).
* Die Lesart, ob „bzw.“ in § 28 Abs 5 „und“ oder „oder“ meint: Das Modell verlangt jede Bedingung, die nach den gewährten Förderarten in Betracht
  kommt (**Lesart**).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28, 29, 30, 34 Abs 2 und 3 Oö. WBFG 1993 | `zustimmung`, `kuendigungsgrund`, `loeschung`

namespace AustrianLawLean.OoeWBFG.Kuendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StmkWFG.Eigentum (Uebertragung Zustimmung)
open AustrianLawLean.TirWFG.Kuendigung (ausWertung Folge)

/-- Beginn der zitierten Fassung der §§ 28 und 29 (LGBl. Nr. 91/2021). -/
def fassung2021 : Datum := ⟨2021, 9, 8⟩

/-- Beginn der zitierten Fassung des § 30. -/
def fassung30 : Datum := ⟨1993, 2, 5⟩

/-- Nach welchem Recht die Förderung zugesichert wurde (§ 34). -/
inductive Recht where
  | oowbfg1993
  /-- Die in § 34 Abs 2 genannten Gesetze: 1954, 1968, 1984, Wohnhaussanierungsgesetz. -/
  | wfg1954bis1984
  | wohnungsverbesserung
  /-- Oö. Wohnbauförderungsgesetz 1990: in § 34 nicht genannt. -/
  | oowbfg1990
  deriving DecidableEq, Repr

/-- § 34 Abs 2: Gelten die Kündigungs- und Einstellungsgründe des § 29? `none`: § 34 sagt dazu nichts. -/
def paragraph29Anwendbar : Recht → Option Bool
  | .oowbfg1993 => some true
  | .wfg1954bis1984 => some true
  | .wohnungsverbesserung => some true
  | .oowbfg1990 => none

/-- § 34 Abs 3: Gilt § 28 Abs 4 (sinngemäß) für das Darlehen? Für das Wohnungsverbesserungsgesetz nennt Abs 3 es nicht. -/
def paragraph28Abs4Anwendbar : Recht → Option Bool
  | .oowbfg1993 => some true
  | .wfg1954bis1984 => some true
  | .wohnungsverbesserung => none
  | .oowbfg1990 => none

/-- § 28 Abs 2: Einverleibung des Veräußerungsverbots bei zugesichertem Förderungsdarlehen nach § 9. `none` vor dem 8. September 2021.
    @key p28/abs2 -/
def verbotEinzuverleiben (stichtag : Datum) (darlehenParagraph9 : Bool) : Option Bool :=
  if Datum.lt stichtag fassung2021 then none else some darlehenParagraph9

/-- § 28 Abs 3 und 4: Zustimmung zur Übertragung. `verbot`: das Verbot ist einverleibt. `anBeguenstigte b`: Erwerber ist Förderungswerber im Sinn
    des § 7 oder § 13 (`b`); beim Mindestanteil sagt `partnerOesterreichischOderGleichgestellt`, ob der Partner die Voraussetzung erfüllt.
    `none` vor dem 8. September 2021, oder wenn § 34 Abs 3 für das Recht der Förderung § 28 Abs 4 nicht anordnet.
    @key p28/abs3
    @key p28/abs4
    @key p34/abs3 -/
def zustimmung (recht : Recht) (stichtag : Datum) (verbot : Bool) (u : Uebertragung)
    (partnerOesterreichischOderGleichgestellt : Bool) : Option Zustimmung :=
  if Datum.lt stichtag fassung2021 then none
  else if (paragraph28Abs4Anwendbar recht).isNone then none
  else if !verbot then some .nichtErforderlich
  else some (match u with
    | .anBeguenstigte true => .zuErteilen
    | .anBeguenstigte false => .erforderlich
    | .anSonstige => .erforderlich
    | .mindestanteilAnPartner => if partnerOesterreichischOderGleichgestellt then .nichtErforderlich else .erforderlich
    | .aufteilungNachTrennung => .nichtErforderlich
    | .vonTodesWegen => .nichtErforderlich)

/-- § 28 Abs 5: Einwilligung zur Löschung des Verbots. `none` vor dem 8. September 2021.
    § 34 ordnet Abs 5 für frühere Förderungen nicht an: dort `none`.
    @key p28/abs5 -/
def loeschung (recht : Recht) (stichtag einverleibt : Datum) (eigenheim : Bool) (s : AustrianLawLean.StmkWFG.Eigentum.Stand) :
    Option AustrianLawLean.StmkWFG.Eigentum.Loeschung :=
  if Datum.lt stichtag fassung2021 || recht != .oowbfg1993 then none
  else if !s.erfuellt then some .keinAnspruch
  else if Datum.lt (Datum.plusJahre einverleibt 8) stichtag then some .zuErteilen
  else if eigenheim then some .moeglich
  else some .keinAnspruch

/-- Die Gründe des § 29 Abs 1. -/
inductive Grund where
  /-- Z 1 lit a: Zahlungsverpflichtungen trotz Mahnung nicht eingehalten. -/
  | zahlung (gemahnt nichtEingehalten : Bool)
  /-- Z 1 lit b: Darlehen oder Wohnung widmungswidrig verwendet. -/
  | widmungswidrig
  /-- Z 1 lit c: Bedingungen oder Auflagen der Zusicherung nicht erfüllt. -/
  | auflagen
  /-- Z 2: Eigentümer oder Mieter bewohnt die geförderte Wohnung nicht dauernd; `beruecksichtigungswuerdigVoruebergehend` (Abs 2 Z 1),
      `zustimmungZurVermietung` (Abs 2 Z 2). -/
  | nichtBewohnt (beruecksichtigungswuerdigVoruebergehend zustimmungZurVermietung : Wertung)

/-- § 29 Abs 1 und 2: Ist zu kündigen (`kuendigen`), darf abgesehen werden (`absehenMoeglich`) oder liegt kein Grund vor? Die Kündigungsfrist
    ist „angemessen“ und steht im Vertrag. `none` vor dem 8. September 2021 oder wenn § 34 das Recht nicht nennt.
    @key p29/abs1
    @key p29/abs2
    @key p34/abs2 -/
def kuendigungsgrund (recht : Recht) (stichtag : Datum) (g : Grund) : Option Folge :=
  if Datum.lt stichtag fassung2021 then none
  else if (paragraph29Anwendbar recht).isNone then none
  else some (match g with
    | .zahlung gemahnt offen => if gemahnt && offen then .kuendigen else .keinGrund
    | .widmungswidrig => .kuendigen
    | .auflagen => .kuendigen
    | .nichtBewohnt vor zust => match Wertung.oder vor zust with
        | .ja => .absehenMoeglich
        | .nein => .kuendigen
        | .offen => .offen)

/-- Die Tatsachen zu den Gründen des § 29 Abs 3 und 4. -/
structure Zuschusslage where
  /-- Abs 3 Z 1: das bezuschusste Hypothekardarlehen oder das Förderungsdarlehen wurde gekündigt. -/
  gekuendigt : Bool
  /-- Abs 3 Z 2: Eigentum oder Baurecht ohne Zustimmung des Landes durch Rechtsgeschäft unter Lebenden übertragen. -/
  uebertragenOhneZustimmung : Bool
  /-- Abs 3 Z 3: das Hypothekardarlehen oder das Förderungsdarlehen wurde zurückgezahlt. -/
  zurueckgezahlt : Bool
  /-- Abs 3 Z 4 und Abs 4: Bedingungen oder Auflagen der Zusicherung nicht eingehalten. -/
  auflagenVerletzt : Bool

/-- § 29 Abs 3: Die Zuschüsse zu einem Darlehen sind einzustellen (und zu Unrecht erhaltene zurückzufordern), sobald einer der vier Gründe
    vorliegt. `none` vor dem 8. September 2021 oder wenn § 34 Abs 2 das Recht nicht nennt.
    @key p29/abs3 -/
def zuschussEinzustellen (recht : Recht) (stichtag : Datum) (l : Zuschusslage) : Option Bool :=
  if Datum.lt stichtag fassung2021 || (paragraph29Anwendbar recht).isNone then none
  else some (l.gekuendigt || l.uebertragenOhneZustimmung || l.zurueckgezahlt || l.auflagenVerletzt)

/-- § 29 Abs 4: Bauzuschüsse (§ 16a) sind nur wegen nicht eingehaltener Bedingungen und Auflagen zurückzufordern; die anderen Gründe des Abs 3
    nennt Abs 4 nicht.
    @key p29/abs4 -/
def bauzuschussZurueck (recht : Recht) (stichtag : Datum) (l : Zuschusslage) : Option Bool :=
  if Datum.lt stichtag fassung2021 || (paragraph29Anwendbar recht).isNone then none else some l.auflagenVerletzt

/-- § 30: Fälligstellung ohne Kündigung bei Konkurs oder Ausgleich ist eine Befugnis, wenn schutzwürdige Interessen nicht gefährdet werden.
    § 34 nennt § 30 für frühere Förderungen nicht: dort `none`.
    @key p30 -/
def faelligstellungBeiKonkurs (recht : Recht) (stichtag : Datum) (eroeffnet : Bool) (interessenGefaehrdet : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassung30 || recht != .oowbfg1993 then none else some (Wertung.und (Wertung.ofBool eroeffnet) (Wertung.nicht interessenGefaehrdet))

/-! ## Sätze -/

/-- Ohne Förderungsdarlehen nach § 9 kein Veräußerungsverbot. -/
theorem verbot_nur_darlehen (s : Datum) (h : Datum.lt s fassung2021 = false) :
    verbotEinzuverleiben s false = some false ∧ verbotEinzuverleiben s true = some true := by
  simp [verbotEinzuverleiben, h]

example : verbotEinzuverleiben ⟨2026, 3, 2⟩ true = some true ∧ verbotEinzuverleiben ⟨2021, 9, 7⟩ true = none := by decide

/-- Der Partner ohne österreichische Staatsbürgerschaft oder Gleichstellung braucht auch für den Mindestanteil die Zustimmung. -/
theorem mindestanteil_partner_ohne_gleichstellung (s : Datum) (h : Datum.lt s fassung2021 = false) :
    zustimmung .oowbfg1993 s true .mindestanteilAnPartner false = some .erforderlich
    ∧ zustimmung .oowbfg1993 s true .mindestanteilAnPartner true = some .nichtErforderlich := by
  simp [zustimmung, h, paragraph28Abs4Anwendbar]

example : zustimmung .oowbfg1993 ⟨2026, 3, 2⟩ true (.anBeguenstigte true) false = some .zuErteilen := by decide
example : zustimmung .oowbfg1993 ⟨2026, 3, 2⟩ true .anSonstige false = some .erforderlich := by decide
example : zustimmung .oowbfg1993 ⟨2026, 3, 2⟩ true (.anBeguenstigte false) false = some .erforderlich := by decide
example : zustimmung .oowbfg1993 ⟨2026, 3, 2⟩ true .aufteilungNachTrennung false = some .nichtErforderlich := by decide
example : zustimmung .oowbfg1993 ⟨2026, 3, 2⟩ false .anSonstige false = some .nichtErforderlich := by decide
example : zustimmung .oowbfg1993 ⟨2026, 3, 2⟩ true .vonTodesWegen false = some .nichtErforderlich := by decide
example : zustimmung .wfg1954bis1984 ⟨2026, 3, 2⟩ true (.anBeguenstigte true) false = some .zuErteilen := by decide
example : zustimmung .wohnungsverbesserung ⟨2026, 3, 2⟩ true .anSonstige false = none := by decide
example : zustimmung .oowbfg1993 ⟨2021, 9, 7⟩ true .anSonstige false = none := by decide

/-- Löschung erst nach dem achten Jahrestag, beim Eigenheim vorher „möglich“. -/
example : loeschung .oowbfg1993 ⟨2026, 3, 2⟩ ⟨2018, 3, 2⟩ false ⟨some true, none, none⟩ = some .keinAnspruch := by decide
example : loeschung .oowbfg1993 ⟨2026, 3, 3⟩ ⟨2018, 3, 2⟩ false ⟨some true, none, none⟩ = some .zuErteilen := by decide
example : loeschung .oowbfg1993 ⟨2026, 3, 2⟩ ⟨2024, 3, 2⟩ true ⟨some true, none, none⟩ = some .moeglich := by decide
example : loeschung .oowbfg1993 ⟨2026, 3, 2⟩ ⟨2010, 3, 2⟩ true ⟨none, some false, none⟩ = some .keinAnspruch := by decide

example : loeschung .wfg1954bis1984 ⟨2026, 3, 3⟩ ⟨2010, 3, 2⟩ false ⟨some true, none, none⟩ = none := by decide

/-- Das Gesetz von 1990 fehlt in § 34: keine Antwort, weder für die Kündigungsgründe noch für die Zustimmung. -/
theorem altrecht_1990_ungeregelt (s : Datum) (g : Grund) (u : Uebertragung) (v p : Bool) :
    paragraph29Anwendbar .oowbfg1990 = none ∧ kuendigungsgrund .oowbfg1990 s g = none
    ∧ zustimmung .oowbfg1990 s v u p = none := by
  refine ⟨rfl, ?_, ?_⟩
  · simp [kuendigungsgrund, paragraph29Anwendbar]
  · simp [zustimmung, paragraph28Abs4Anwendbar]

example : paragraph29Anwendbar .wfg1954bis1984 = some true ∧ paragraph29Anwendbar .wohnungsverbesserung = some true
    ∧ paragraph28Abs4Anwendbar .wohnungsverbesserung = none := by decide

/-- Die Kündigung wegen Nichtbewohnens: berücksichtigungswürdig und vorübergehend erlaubt das Absehen, sonst ist zu kündigen. -/
example : kuendigungsgrund .oowbfg1993 ⟨2026, 3, 2⟩ (.nichtBewohnt .ja .nein) = some .absehenMoeglich := by decide
example : kuendigungsgrund .oowbfg1993 ⟨2026, 3, 2⟩ (.nichtBewohnt .nein .nein) = some .kuendigen := by decide
example : kuendigungsgrund .oowbfg1993 ⟨2026, 3, 2⟩ (.nichtBewohnt .offen .nein) = some .offen := by decide
example : kuendigungsgrund .oowbfg1993 ⟨2026, 3, 2⟩ (.zahlung true true) = some .kuendigen := by decide
example : kuendigungsgrund .oowbfg1993 ⟨2026, 3, 2⟩ (.zahlung false true) = some .keinGrund := by decide
example : kuendigungsgrund .oowbfg1993 ⟨2026, 3, 2⟩ .widmungswidrig = some .kuendigen
    ∧ kuendigungsgrund .oowbfg1993 ⟨2026, 3, 2⟩ .auflagen = some .kuendigen := by decide
example : kuendigungsgrund .oowbfg1993 ⟨2021, 9, 7⟩ .auflagen = none := by decide

/-- Die Rückzahlung des Darlehens beendet die Zuschüsse, fordert aber keinen Bauzuschuss zurück. -/
theorem bauzuschuss_nur_bei_auflagen (s : Datum) (g u z : Bool) (h : Datum.lt s fassung2021 = false) :
    bauzuschussZurueck .oowbfg1993 s ⟨g, u, z, false⟩ = some false ∧ bauzuschussZurueck .oowbfg1993 s ⟨g, u, z, true⟩ = some true
    ∧ zuschussEinzustellen .oowbfg1993 s ⟨false, false, true, false⟩ = some true := by
  simp [zuschussEinzustellen, bauzuschussZurueck, h, paragraph29Anwendbar]

/-- Jeder der vier Gründe allein genügt für die Einstellung, ohne Grund keine. -/
example : zuschussEinzustellen .oowbfg1993 ⟨2026, 3, 2⟩ ⟨true, false, false, false⟩ = some true
    ∧ zuschussEinzustellen .oowbfg1993 ⟨2026, 3, 2⟩ ⟨false, true, false, false⟩ = some true
    ∧ zuschussEinzustellen .oowbfg1993 ⟨2026, 3, 2⟩ ⟨false, false, false, true⟩ = some true
    ∧ zuschussEinzustellen .oowbfg1993 ⟨2026, 3, 2⟩ ⟨false, false, false, false⟩ = some false
    ∧ zuschussEinzustellen .oowbfg1993 ⟨2021, 9, 7⟩ ⟨true, true, true, true⟩ = none := by decide
example : faelligstellungBeiKonkurs .oowbfg1993 ⟨2026, 3, 2⟩ true .nein = some .ja
    ∧ faelligstellungBeiKonkurs .oowbfg1993 ⟨2026, 3, 2⟩ true .ja = some .nein
    ∧ faelligstellungBeiKonkurs .oowbfg1993 ⟨1993, 2, 4⟩ true .nein = none := by decide

example : zuschussEinzustellen .wohnungsverbesserung ⟨2026, 3, 2⟩ ⟨true, false, false, false⟩ = some true
    ∧ zuschussEinzustellen .oowbfg1990 ⟨2026, 3, 2⟩ ⟨true, false, false, false⟩ = none
    ∧ bauzuschussZurueck .oowbfg1990 ⟨2026, 3, 2⟩ ⟨false, false, false, true⟩ = none
    ∧ faelligstellungBeiKonkurs .wfg1954bis1984 ⟨2026, 3, 2⟩ true .nein = none := by decide

end AustrianLawLean.OoeWBFG.Kuendigung
