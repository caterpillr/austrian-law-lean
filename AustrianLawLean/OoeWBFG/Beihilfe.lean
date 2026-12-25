import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Wohnbauförderungsgesetz 1993: Wohnbeihilfe und Pflichten nach der Zusicherung (§§ 23 bis 25, 27)

Fassung: RIS, Landesrecht Oberösterreich, Oö. Wohnbauförderungsgesetz 1993 (Gesetzesnummer `10000366`), abgefragt am 25. Dezember 2026. §§ 23
und 24 in der Fassung ab 8. September 2021 (`LOO40022909`, `LOO40022910`), § 25 ab 8. September 2021 (`LOO40022911`) und davor (`LOO40004020`,
1. Jänner 2003 bis 7. September 2021), § 27 ab 1. Jänner 2018 (`LOO40018293`).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 23 Abs 1** (`LOO40022909`): „Dem Hauptmieter einer geförderten Wohnung kann eine Wohnbeihilfe gewährt werden, wenn der Förderungswerber 1.
  durch den Wohnungsaufwand unzumutbar belastet wird, 2. die geförderte Wohnung zur Befriedigung seines Wohnbedürfnisses dauernd bewohnt, 3.
  sonstige Zuschüsse zur Minderung des Wohnungsaufwandes (§ 24 Abs. 1), auf die er einen Rechtsanspruch besitzt, beantragt hat und 4. die
  Rückzahlung des Förderungsdarlehens (§ 9) oder eines bezuschussten Hypothekardarlehens (§ 10) bereits eingesetzt hat.“
* **§ 23 Abs 2:** „Dem Hauptmieter einer nicht geförderten Wohnung kann eine Wohnbeihilfe bei Vorliegen der Voraussetzungen gemäß Abs. 1 Z 1
  bis 3 gewährt werden, wenn das Mietverhältnis nicht mit einer nahestehenden Person abgeschlossen wurde.“
* **§ 23 Abs 2a** (gekürzt): „Wohnbeihilfe kann auch bei Vorliegen von Untermietverträgen gewährt werden, sofern der Untermietvertrag mit einer
  Einrichtung der Wohnungssicherung errichtet wird, die ihrerseits einen zugrundeliegenden Hauptmietvertrag abgeschlossen hat.“
* **§ 23 Abs 4** (gekürzt): „Die Gewährung einer Wohnbeihilfe ist unzulässig, wenn der Förderungswerber kein Einkommen (Abs. 5 iVm. § 2 Z 11)
  über der Geringfügigkeitsgrenze gemäß § 5 Abs. 2 ASVG erzielt und auch kein im gemeinsamen Haushalt lebender Ehegatte, eingetragene Partner,
  Lebensgefährte oder im gemeinsamen Haushalt lebendes Kind ein solches erzielt“
* **§ 23 Abs 6:** „Abs. 4 gilt nicht für Personen, die 1. auf Grund einer körperlichen, geistigen oder psychischen Beeinträchtigung kein
  ausreichendes Einkommen erzielen können oder 2. eine nahestehende Person mit Pflegegeld mindestens der Stufe 3 oder eine nachweislich
  demenziell erkrankte, pflegebedürftige Person mit Pflegegeld mindestens der Stufe 1 nach dem Bundespflegegeldgesetz pflegen oder eine
  nahestehende Person pflegen, für die erhöhte Familienbeihilfe bezogen wird oder 3. eine Geldleistung nach den §§ 18a, 21a oder 21c
  Bundespflegegeldgesetz beziehen.“
* **§ 24 Abs 1** (`LOO40022910`, gekürzt): „in der Höhe gewährt werden, die sich aus dem Unterschiedsbetrag zwischen dem anrechenbaren und dem
  zumutbaren Wohnungsaufwand ergibt. Der anrechenbare Wohnungsaufwand in diesem Sinne ist der um sonstige Zuschüsse […] verminderte
  Wohnungsaufwand des Förderungswerbers.“
* **§ 24 Abs 3a:** „Studierenden, die Studienbeihilfe gemäß § 1 Abs. 1 Studienförderungsgesetz 1992 beziehen, kann eine Wohnbeihilfe in voller
  Höhe gewährt werden. Studierenden, die keine Studienbeihilfe gemäß § 1 Abs. 1 Studienförderungsgesetz 1992 beziehen, kann eine um 50 %
  verminderte Wohnbeihilfe gewährt werden.“
* **§ 24 Abs 4:** „Die Wohnbeihilfe ist höchstens auf die Dauer eines Jahres zu gewähren; sie ist monatlich auszuzahlen.“
* **§ 25 Abs 1** (`LOO40022911`): „Die Wohnbeihilfe ist zu ändern, einzustellen oder zurückzufordern, wenn die Voraussetzungen im Sinn der §§ 23
  und 24 nicht vorliegen oder sich erheblich geändert haben.“
* **§ 25 Abs 1** in der früheren Fassung (`LOO40004020`): „Die Wohnbeihilfe kann geändert, eingestellt oder rückgefordert werden, wenn sich die
  Voraussetzungen im Sinn der §§ 23 und 24 erheblich geändert haben.“
* **§ 25 Abs 2** (beide Fassungen): „Der Bezieher der Wohnbeihilfe ist verpflichtet, sämtliche Tatsachen, die eine Änderung der Höhe der
  Wohnbeihilfe oder den Verlust des Anspruchs zur Folge haben können, innerhalb eines Monats nach deren Bekanntwerden zu melden.“
* **§ 27 Abs 1** (`LOO40018293`, gekürzt): „Dem Förderungswerber ist jedenfalls vorzuschreiben, dass die Endabrechnung ohne Verzug nach Abschluss
  der Bauausführung, längstens aber zwölf Monate nach Bezug der Wohnung, vorzulegen ist. Eine natürliche Person hat ihre Rechte an der bisher
  von ihr dauernd bewohnten Wohnung binnen sechs Monaten nach Bezug der geförderten Wohnung aufzugeben.“
* **§ 27 Abs 2** (gekürzt): „Mit der Bauausführung darf vor Annahme der Zusicherung durch den Förderungswerber nicht begonnen werden, es sei
  denn, es handelt sich um die Sanierung von Wohnungen und Wohnhäusern bis zu drei Wohnungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 23 und 24 rechnet das Modell ab dem 8. September 2021; die früheren Fassungen (ab 1. August 2014 und ab 1. Jänner 2018) erlaubten die
Wohnbeihilfe auch Wohnungseigentumsbewerbern und Eigentümern bzw. kannten den Bonus des § 24 Abs 3b nicht und sind nicht modelliert. § 25
ändert sich am selben Tag von einer Befugnis („kann“) zu einer Pflicht („ist zu“): Das Modell führt beide Fassungen ab 1. Jänner 2003.
Maßgeblich ist der Tag der Entscheidung über die Änderung (**Lesart**; eine Übergangsbestimmung der Novelle LGBl. Nr. 91/2021 steht nicht im
konsolidierten Text). § 27 Abs 1 und 2 rechnet das Modell ab 1. Jänner 2018.

## Rechtsprechung

Abgefragt (25. 12. 2026): `ris.py judikatur "Oö. WFG 1993 §23"` bei `Justiz`, `Vwgh` und `Lvwg` sowie die Suchworte ‚Oö.
Wohnbauförderungsgesetz Wohnbeihilfe‘ bei `Justiz` und `Vwgh`: keine Treffer. Es gibt deshalb keinen Rechtsprechungssatz in dieser Datei.

## Befunde

* **Die Änderungspflicht gilt erst seit 2021** (`aenderung_pflicht_seit_2021`): Fehlt heute eine Voraussetzung, ist die Beihilfe zu ändern,
  einzustellen oder zurückzufordern, auch ohne erhebliche Änderung; vor dem 8. September 2021 war das eine Befugnis und setzte eine erhebliche
  Änderung voraus.
* **Kein Einkommen über der Geringfügigkeitsgrenze schließt aus, außer in den genannten Fällen** (`ohne_einkommen_unzulaessig`): „über“ heißt
  mehr als die Grenze; ein Einkommen genau in Höhe der Grenze genügt nicht.
* **Die Wohnbeihilfe ist der Unterschied zwischen anrechenbarem und zumutbarem Aufwand** (`hoehe_nie_ueber_anrechenbar`): sie übersteigt den
  anrechenbaren Aufwand nie und ist null, wenn dieser das Zumutbare nicht übersteigt.

## Nicht modelliert

* @nicht-modelliert 10000366/p27/abs4: Widerruf der Zusicherung vor der Zuzählung (Befugnis); nicht Teil dieses Pakets.
* @nicht-modelliert 10000366/p23/abs3: aufgehoben.
* @nicht-modelliert 10000366/p23/abs5: Einkommensbegriff (Unterhalt, Waisenrenten im angemessenen Ausmaß); die Einkommen sind Eingaben.
* @nicht-modelliert 10000366/p24/abs2: Festlegung des zumutbaren Aufwands durch Verordnung; er ist eine Eingabe.
* @nicht-modelliert 10000366/p24/abs3: Ober- und Untergrenze durch Verordnung.
* **Annahme:** Der eingegebene Wohnungsaufwand ist schon auf das angemessene Ausmaß der Nutzfläche (§ 24 Abs 1) beschränkt.
* @nicht-modelliert 10000366/p27/abs3: Überwachung der Mittelverwendung, ohne eigene Rechtsfolge.
* Schüler, Personen in Berufsausbildung, Präsenz- und Zivildienstleistende: Die Sonderregelung steht in der Verordnung; das Modell gibt dafür
  `offen` (Lesart).
* Die Frage, was eine Änderung der Voraussetzungen „erheblich“ macht (Wertung), und die Höhe der Rückforderung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 25, 27 Abs 1 und 2 Oö. WBFG 1993 | `aenderung_pflicht_seit_2021`, `ohne_einkommen_unzulaessig`, `hoehe_nie_ueber_anrechenbar`

namespace AustrianLawLean.OoeWBFG.Beihilfe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)

/-- Beginn der geltenden Fassung der §§ 23 bis 25 (LGBl. Nr. 91/2021). -/
def fassung2021 : Datum := ⟨2021, 9, 8⟩

/-- Beginn der früheren Fassung des § 25 (`LOO40004020`). -/
def fassung25Alt : Datum := ⟨2003, 1, 1⟩

/-- Beginn der geltenden Fassung des § 27 (`LOO40018293`). -/
def fassung27 : Datum := ⟨2018, 1, 1⟩

/-- Das Mietverhältnis, auf das sich der Antrag stützt (§ 23 Abs 1, 2, 2a). -/
inductive Wohnung where
  /-- Abs 1: Hauptmiete einer geförderten Wohnung; `rueckzahlungBegonnen` ist die Z 4. -/
  | gefoerdert (rueckzahlungBegonnen : Bool)
  /-- Abs 2: Hauptmiete einer nicht geförderten Wohnung. -/
  | nichtGefoerdert (mitNahestehender : Bool)
  /-- Abs 2a: Untermiete von einer Einrichtung der Wohnungssicherung mit eigenem Hauptmietvertrag. -/
  | untermiete (einrichtungDerWohnungssicherung : Bool)
  deriving DecidableEq, Repr

/-- Wer zum Kreis mit Einkommen zählt, und die Ausnahmen des § 23 Abs 4 und 6. -/
structure Einkommenslage where
  /-- Monatliche Einkommen in Cent des Förderungswerbers und der im gemeinsamen Haushalt lebenden Ehegatten, eingetragenen Partner,
      Lebensgefährten und Kinder (andere Personen zählen nicht und gehören nicht in die Liste). -/
  einkommenCent : List Nat
  /-- Abs 6 Z 1 bis 3: Beeinträchtigung, Pflege oder Geldleistung nach dem BPGG. -/
  ausnahmeAbs6 : Bool
  /-- Abs 4: Studierender (Sonderregel des § 24 Abs 3a). -/
  studierend : Bool
  /-- Abs 4: Schüler, in Berufsausbildung, Präsenz- oder Zivildienst (Sonderregel nur nach Verordnung). -/
  verordnungsSonderfall : Bool

/-- § 23 Abs 4 und 6: Steht das Einkommen der Gewährung nicht entgegen? `grenzeCent` ist die Geringfügigkeitsgrenze nach § 5 Abs 2 ASVG.
    @key p23/abs4
    @key p23/abs6 -/
def einkommenGenuegt (grenzeCent : Nat) (l : Einkommenslage) : Wertung :=
  if l.einkommenCent.any (fun e => decide (grenzeCent < e)) || l.ausnahmeAbs6 || l.studierend then .ja
  else if l.verordnungsSonderfall then .offen
  else .nein

/-- Die Voraussetzungen des § 23 Abs 1 Z 1 bis 3, die Abs 1 und 2 gemeinsam haben. -/
structure Grundlage where
  unzumutbarBelastet : Wertung
  bewohntDauernd : Wertung
  sonstigeZuschuesseBeantragt : Bool

/-- § 23: Darf eine Wohnbeihilfe gewährt werden („kann“)? `ja`: die Voraussetzungen des Gesetzes sind erfüllt, die Gewährung ist möglich, kein
    Anspruch. `none` vor dem 8. September 2021. Bei Untermiete (Abs 2a) sagt der Text nicht, welche Voraussetzungen des Abs 1 gelten, und
    verlangt die Weiterverrechnung des Wohnungsaufwands in gleicher Höhe (hier nicht abgefragt): Das Modell gibt dort höchstens `offen`.
    @key p23/abs1
    @key p23/abs2
    @key p23/abs2a -/
def gewaehrungMoeglich (stichtag : Datum) (grenzeCent : Nat) (w : Wohnung) (g : Grundlage) (l : Einkommenslage) : Option Wertung :=
  if Datum.lt stichtag fassung2021 then none
  else
    let z1bis3 := Wertung.und g.unzumutbarBelastet
      (Wertung.und g.bewohntDauernd (Wertung.ofBool g.sonstigeZuschuesseBeantragt))
    let mietverhaeltnis := match w with
      | .gefoerdert begonnen => Wertung.und z1bis3 (Wertung.ofBool begonnen)
      | .nichtGefoerdert nah => Wertung.und z1bis3 (Wertung.ofBool (!nah))
      | .untermiete einrichtung =>
          if einrichtung then Wertung.und z1bis3 .offen else .nein
    some (Wertung.und mietverhaeltnis (einkommenGenuegt grenzeCent l))

/-- § 24 Abs 1: Unterschiedsbetrag zwischen anrechenbarem und zumutbarem Wohnungsaufwand in Cent je Monat. -/
def unterschiedCent (aufwandCent sonstigeZuschuesseCent zumutbarCent : Nat) : Nat :=
  (aufwandCent - sonstigeZuschuesseCent) - zumutbarCent

/-- Anteil nach § 24 Abs 3a und 3b. `ausgleichszulageOderBonus`: Bezug eines Ausgleichszulagen- oder Pensionsbonus (volle Höhe). -/
inductive Personenkreis where
  | allgemein
  | studierendMitStudienbeihilfe
  | studierendOhneStudienbeihilfe
  | ausgleichszulageOderPensionsbonus
  deriving DecidableEq, Repr

/-- § 24 Abs 1, 3a und 3b: die Wohnbeihilfe in Cent je Monat. `aufwandCent` ist der anrechenbare Wohnungsaufwand, schon auf das angemessene
    Ausmaß der Nutzfläche (§ 24 Abs 1) beschränkt (Annahme, das Modell prüft die Nutzfläche nicht). (Rat, weil die Halbierung ganze Cent verlassen kann; die Rundung regelt das Gesetz
    nicht). `none` vor dem 8. September 2021.
    **Lesart:** Die Halbierung gilt nach dem Wortlaut des Abs 3a für alle Studierenden ohne Studienbeihilfe; § 23 Abs 4 nennt Abs 3a nur als
    Sonderregel für Studierende ohne ausreichendes Einkommen, was auch enger verstanden werden kann.
    @key p24/abs1
    @key p24/abs3a
    @key p24/abs3b -/
def wohnbeihilfe (stichtag : Datum) (k : Personenkreis) (aufwandCent sonstigeCent zumutbarCent : Nat) : Option Rat :=
  if Datum.lt stichtag fassung2021 then none
  else
    let u : Rat := unterschiedCent aufwandCent sonstigeCent zumutbarCent
    some (match k with
      | .studierendOhneStudienbeihilfe => u / 2
      | _ => u)

/-- § 24 Abs 4: Die Bewilligungsdauer in Monaten: höchstens ein Jahr.
    @key p24/abs4 -/
def dauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 12)

/-- Die Rechtsfolge einer veränderten Lage (§ 25 Abs 1). -/
inductive Aenderungsfolge where
  /-- Die Beihilfe ist zu ändern, einzustellen oder zurückzufordern. -/
  | pflicht
  /-- Sie kann geändert, eingestellt oder zurückgefordert werden. -/
  | befugnis
  | keine
  deriving DecidableEq, Repr

/-- § 25 Abs 1. `voraussetzungenFehlen`: die Voraussetzungen der §§ 23 und 24 liegen nicht vor; `erheblichGeaendert`: sie haben sich erheblich
    geändert. Ab 8. September 2021 Pflicht bei jedem der beiden, davor (ab 2003) Befugnis nur bei erheblicher Änderung. `none` vor 2003 und,
    in der früheren Fassung, wenn die Voraussetzungen fehlen, ohne dass sich etwas erheblich geändert hat: Dazu sagt der Satz nichts.
    @key p25/abs1 -/
def aenderung (stichtag : Datum) (voraussetzungenFehlen erheblichGeaendert : Bool) : Option Aenderungsfolge :=
  if Datum.lt stichtag fassung25Alt then none
  else if Datum.lt stichtag fassung2021 then
    (if erheblichGeaendert then some .befugnis else if voraussetzungenFehlen then none else some .keine)
  else some (if voraussetzungenFehlen || erheblichGeaendert then .pflicht else .keine)

/-- Ist eine Handlung am Tag `handlung` innerhalb von `monate` Monaten ab `beginn` gesetzt? Zwischen dem rechnerischen und dem nach der
    Zivilrechtsregel verschobenen Ende offen. Vor 2000 zählt der Kalender nicht: ein solcher Beginn gibt `offen`, eine so frühe Handlung nach
    späterem Beginn liegt jedenfalls vor dem Ende. -/
def rechtzeitigBis (k : Fristkalender) (beginn : Datum) (monate : Nat) (handlung : Datum) : Wertung :=
  if Datum.lt beginn ⟨2000, 1, 1⟩ then .offen
  else if Datum.lt handlung ⟨2000, 1, 1⟩ then .ja
  else
    let tag := Datum.toTag (Datum.plusMonate beginn monate)
    (Ende.aus tag (Regel.zivilrecht.ende k tag).spaet).rechtzeitig (Datum.toTag handlung)

/-- § 25 Abs 2: Meldung innerhalb eines Monats nach dem Bekanntwerden. `none` vor dem 1. Jänner 2003.
    @key p25/abs2 -/
def meldungRechtzeitig (k : Fristkalender) (bekannt gemeldet : Datum) : Option Wertung :=
  if Datum.lt bekannt fassung25Alt then none else some (rechtzeitigBis k bekannt 1 gemeldet)

/-- § 27 Abs 1: Endabrechnung „längstens“ zwölf Monate nach dem Bezug (die Vorlage „ohne Verzug“ nach Bauende kann früher fällig sein).
    Natürliche Personen bei Eigenheimen erbringen stattdessen den Nachweis des Bezugs: dort `none` (keine Endabrechnung).
    @key p27/abs1 -/
def endabrechnungLaengstensGewahrt (k : Fristkalender) (eigenheimNatuerlich : Bool) (bezug vorgelegt : Datum) : Option Wertung :=
  if Datum.lt bezug fassung27 || eigenheimNatuerlich then none else some (rechtzeitigBis k bezug 12 vorgelegt)

/-- § 27 Abs 1: Aufgabe der Rechte an der bisherigen Wohnung binnen sechs Monaten nach dem Bezug. Die Pflicht trifft nur natürliche Personen,
    sonst `none`.
    @key p27/abs1 -/
def altwohnungRechtzeitigAufgegeben (k : Fristkalender) (natuerlichePerson : Bool) (bezug aufgegeben : Datum) : Option Wertung :=
  if Datum.lt bezug fassung27 || !natuerlichePerson then none else some (rechtzeitigBis k bezug 6 aufgegeben)

/-- Art des Bauvorhabens für den vorzeitigen Baubeginn (§ 27 Abs 2). -/
inductive Vorhaben where
  /-- Sanierung von Wohnungen und Wohnhäusern bis zu drei Wohnungen. -/
  | sanierungBisDrei
  /-- Errichtung eines Eigenheims durch eine natürliche Person. -/
  | eigenheimNatuerlich
  /-- Wohnhaussanierung bei Wohnhäusern mit mehr als drei Wohnungen. -/
  | sanierungUeberDrei
  | sonstiges
  deriving DecidableEq, Repr

/-- § 27 Abs 2: Darf vor der Annahme der Zusicherung begonnen werden? `zustimmung`: dem vorzeitigen Baubeginn wurde zugestimmt;
    `nachtraeglich`: erst nachträglich, `beruecksichtigungswuerdig`: die Umstände. Ohne Zustimmung bleibt es beim Verbot; Satz 4 erlaubt der
    Verordnung nur weitere Möglichkeiten für eine **Zustimmung**, deren Inhalt das Modell nicht kennt (`offen`). **Lesart:** Für das nachträgliche
    Zustimmen beim Eigenheim nimmt das Modell die Regel des Satzes 3 als abschließend.
    @key p27/abs2 -/
def baubeginnVorAnnahmeZulaessig (stichtag : Datum) (v : Vorhaben) (zustimmung nachtraeglich : Bool)
    (beruecksichtigungswuerdig : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassung27 then none
  else some (match v with
    | .sanierungBisDrei => .ja
    | .eigenheimNatuerlich =>
        if zustimmung then (if nachtraeglich then beruecksichtigungswuerdig else .ja) else .nein
    | .sanierungUeberDrei => if zustimmung then (if nachtraeglich then .offen else .ja) else .nein
    | .sonstiges => if zustimmung then .offen else .nein)

/-! ## Sätze -/

/-- Ohne Zustimmung darf außer bei der Sanierung bis zu drei Wohnungen nicht begonnen werden. -/
theorem ohne_zustimmung_kein_baubeginn (s : Datum) (v : Vorhaben) (n : Bool) (b : Wertung) (h : Datum.lt s fassung27 = false)
    (hv : v ≠ .sanierungBisDrei) : baubeginnVorAnnahmeZulaessig s v false n b = some .nein := by
  cases v <;> simp_all [baubeginnVorAnnahmeZulaessig]

/-- Ohne ein Einkommen über der Grenze, ohne Ausnahme und ohne Sonderfall ist die Gewährung unzulässig. Gleich der Grenze genügt nicht. -/
theorem ohne_einkommen_unzulaessig (grenze : Nat) (es : List Nat) (h : ∀ e ∈ es, e ≤ grenze) :
    einkommenGenuegt grenze ⟨es, false, false, false⟩ = .nein := by
  have : es.any (fun e => decide (grenze < e)) = false := by
    simp only [List.any_eq_false, decide_eq_true_eq]
    intro e he
    exact Nat.not_lt.mpr (h e he)
  simp [einkommenGenuegt, this]

example : einkommenGenuegt 55000 ⟨[55000, 40000], false, false, false⟩ = .nein := by decide
example : einkommenGenuegt 55000 ⟨[0, 55001], false, false, false⟩ = .ja := by decide
example : einkommenGenuegt 55000 ⟨[], true, false, false⟩ = .ja := by decide
example : einkommenGenuegt 55000 ⟨[], false, true, false⟩ = .ja := by decide
example : einkommenGenuegt 55000 ⟨[], false, false, true⟩ = .offen := by decide

/-- Gefördert: ohne begonnene Rückzahlung nein. Nicht gefördert: mit einer nahestehenden Person nein. -/
example : gewaehrungMoeglich ⟨2026, 3, 2⟩ 55000 (.gefoerdert false) ⟨.ja, .ja, true⟩ ⟨[200000], false, false, false⟩ = some .nein := by
  decide
example : gewaehrungMoeglich ⟨2026, 3, 2⟩ 55000 (.gefoerdert true) ⟨.ja, .ja, true⟩ ⟨[200000], false, false, false⟩ = some .ja := by
  decide
example : gewaehrungMoeglich ⟨2026, 3, 2⟩ 55000 (.nichtGefoerdert false) ⟨.ja, .ja, true⟩ ⟨[200000], false, false, false⟩ = some .ja := by
  decide
example : gewaehrungMoeglich ⟨2026, 3, 2⟩ 55000 (.nichtGefoerdert true) ⟨.ja, .ja, true⟩ ⟨[200000], false, false, false⟩ = some .nein := by
  decide
example : gewaehrungMoeglich ⟨2026, 3, 2⟩ 55000 (.untermiete true) ⟨.ja, .ja, true⟩ ⟨[200000], false, false, false⟩ = some .offen := by
  decide
example : gewaehrungMoeglich ⟨2026, 3, 2⟩ 55000 (.untermiete false) ⟨.ja, .ja, true⟩ ⟨[200000], false, false, false⟩ = some .nein := by
  decide
example : gewaehrungMoeglich ⟨2026, 3, 2⟩ 55000 (.gefoerdert true) ⟨.ja, .ja, false⟩ ⟨[200000], false, false, false⟩ = some .nein := by
  decide
example : gewaehrungMoeglich ⟨2021, 9, 7⟩ 55000 (.gefoerdert true) ⟨.ja, .ja, true⟩ ⟨[200000], false, false, false⟩ = none := by
  decide

/-- Die Wohnbeihilfe übersteigt den um die Zuschüsse verminderten Aufwand nie. -/
theorem hoehe_nie_ueber_anrechenbar (a s z : Nat) : unterschiedCent a s z ≤ a - s := by
  unfold unterschiedCent
  omega

theorem hoehe_null_bei_zumutbarem (a s z : Nat) (h : a - s ≤ z) : unterschiedCent a s z = 0 := by
  unfold unterschiedCent
  omega

example : unterschiedCent 80000 10000 40000 = 30000 ∧ unterschiedCent 40000 0 40000 = 0 := by decide
example : wohnbeihilfe ⟨2026, 3, 2⟩ .studierendOhneStudienbeihilfe 80001 10000 40000 = some (30001 / 2) := by
  simp [wohnbeihilfe, fassung2021, unterschiedCent, Datum.lt]
example : wohnbeihilfe ⟨2026, 3, 2⟩ .studierendMitStudienbeihilfe 80000 10000 40000 = some 30000 := by
  simp [wohnbeihilfe, fassung2021, unterschiedCent, Datum.lt]
example : wohnbeihilfe ⟨2021, 9, 7⟩ .allgemein 80000 10000 40000 = none := by
  simp [wohnbeihilfe, fassung2021, Datum.lt]

example : dauerZulaessig 12 = true ∧ dauerZulaessig 13 = false := by decide

/-- Seit 2021 reicht das Fehlen einer Voraussetzung für die Pflicht, davor war nur die erhebliche Änderung eine Befugnis. -/
theorem aenderung_pflicht_seit_2021 :
    aenderung ⟨2021, 9, 8⟩ true false = some .pflicht ∧ aenderung ⟨2021, 9, 7⟩ true false = none
    ∧ aenderung ⟨2021, 9, 7⟩ false false = some .keine
    ∧ aenderung ⟨2021, 9, 7⟩ false true = some .befugnis ∧ aenderung ⟨2026, 3, 2⟩ false true = some .pflicht
    ∧ aenderung ⟨2026, 3, 2⟩ false false = some .keine ∧ aenderung ⟨2002, 12, 31⟩ true true = none := by decide

/-- Meldung: ein Monat ab dem 2. März 2026 endet am 2. April 2026 (Donnerstag). -/
example : meldungRechtzeitig kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja := by decide
example : meldungRechtzeitig kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein := by decide
/-- Ein Monatsende an einem Samstag (4. April 2026, Karsamstag): dazwischen ist es offen. -/
example : meldungRechtzeitig kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 7⟩ = some .offen := by decide

example : endabrechnungLaengstensGewahrt kalender2026 false ⟨2025, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja
    ∧ endabrechnungLaengstensGewahrt kalender2026 false ⟨2025, 3, 2⟩ ⟨2026, 3, 3⟩ = some .nein
    ∧ endabrechnungLaengstensGewahrt kalender2026 false ⟨2017, 3, 2⟩ ⟨2018, 1, 1⟩ = none := by decide
example : altwohnungRechtzeitigAufgegeben kalender2026 true ⟨2025, 9, 2⟩ ⟨2026, 3, 2⟩ = some .ja
    ∧ altwohnungRechtzeitigAufgegeben kalender2026 true ⟨2025, 9, 2⟩ ⟨2026, 3, 3⟩ = some .nein := by decide

example : endabrechnungLaengstensGewahrt kalender2026 true ⟨2025, 3, 2⟩ ⟨2026, 3, 3⟩ = none
    ∧ altwohnungRechtzeitigAufgegeben kalender2026 false ⟨2025, 9, 2⟩ ⟨2026, 3, 3⟩ = none := by decide

/-- Eine Aufgabe vor 2000 liegt vor dem Ende der Frist. -/
example : altwohnungRechtzeitigAufgegeben kalender2026 true ⟨2025, 9, 2⟩ ⟨1999, 5, 1⟩ = some .ja := by decide

/-- Vorzeitiger Baubeginn. -/
example : baubeginnVorAnnahmeZulaessig ⟨2026, 3, 2⟩ .sanierungBisDrei false false .nein = some .ja := by decide
example : baubeginnVorAnnahmeZulaessig ⟨2026, 3, 2⟩ .eigenheimNatuerlich true false .nein = some .ja := by decide
example : baubeginnVorAnnahmeZulaessig ⟨2026, 3, 2⟩ .eigenheimNatuerlich true true .offen = some .offen := by decide
example : baubeginnVorAnnahmeZulaessig ⟨2026, 3, 2⟩ .eigenheimNatuerlich false false .ja = some .nein := by decide
example : baubeginnVorAnnahmeZulaessig ⟨2026, 3, 2⟩ .sanierungUeberDrei true true .ja = some .offen := by decide
example : baubeginnVorAnnahmeZulaessig ⟨2026, 3, 2⟩ .sanierungUeberDrei true false .nein = some .ja := by decide
example : baubeginnVorAnnahmeZulaessig ⟨2026, 3, 2⟩ .sonstiges false false .ja = some .nein := by decide
example : baubeginnVorAnnahmeZulaessig ⟨2026, 3, 2⟩ .sonstiges true false .ja = some .offen := by decide
example : baubeginnVorAnnahmeZulaessig ⟨2017, 12, 31⟩ .sanierungBisDrei false false .nein = none := by decide

/-! Grenztage der Fassungen. -/

example : aenderung ⟨2002, 12, 31⟩ false true = none ∧ aenderung fassung25Alt false true = some .befugnis := by decide

end AustrianLawLean.OoeWBFG.Beihilfe
