import AustrianLawLean.Grundlagen.Fristende

/-!
# Oberösterreich: Anzeige, Rückerstattung, Kostenersatz, Verjährung und Strafe (§§ 13, 28 bis 35, 39 Oö. SOHAG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Oö. Sozialhilfe-Ausführungsgesetz (Oö.
SOHAG, Gesetzesnummer `20001049`) § 13 (`LOO40026610`), § 28 (`LOO40026616`, seit 1. Februar 2026; davor
`LOO40023703`, bis 2022 `LOO40020530`), § 30 (`LOO40020532`), § 31 (`LOO40020533`), § 33 (`LOO40020535`), § 35
(`LOO40020537`), § 39 (`LOO40020541`).

Zitate:
* **§ 13 Abs 4 Satz 2 Oö. SOHAG:** „Dabei darf im Rahmen der monatlichen Auszahlungen maximal ein Betrag in Höhe
  von 15 % der zuerkannten Richtsätze gemäß § 7 Abs. 2 bis 4 einbehalten werden.“
* **§ 28 Abs 1 Oö. SOHAG:** „unverzüglich nach deren Eintritt oder Bekanntwerden, längstens aber binnen zwei
  Wochen“
* **§ 28 Abs 2 Satz 2 Oö. SOHAG:** „Rückerstattungspflichten unterliegen nicht der Verjährung.“
* **§ 28 Abs 4 Satz 2 Oö. SOHAG:** „Dabei kann auch ausgesprochen werden, dass die Rückerstattung in Form einer
  Kürzung der laufenden Leistungen der Sozialhilfe im Ausmaß von bis zu 50 % erfolgt.“
* **§ 30 Abs 2 Z 2 Oö. SOHAG:** „Kosten für Sozialhilfe, deren Wert im Kalenderjahr in Summe das Sechsfache des
  Netto-Ausgleichszulagen-Richtsatzes für Alleinstehende nicht übersteigt,“
* **§ 31 Abs 2 Oö. SOHAG:** „Nicht zum Ersatz nach Abs. 1 herangezogen werden dürfen: 1. Großeltern, Kinder und
  Enkelkinder der leistungsbeziehenden Person; 2. Eltern von Personen, welche nach Erreichen der Volljährigkeit
  Leistungen bezogen haben.“
* **§ 33 Abs 1 Satz 1 Oö. SOHAG:** „Ersatzansprüche nach §§ 30 bis 32 verjähren, wenn seit dem Ablauf des
  Kalenderjahres, in dem die Hilfe geleistet worden ist, mehr als drei Jahre verstrichen sind.“
* **§ 35 Abs 2 Z 1 Oö. SOHAG:** „der Antrag auf Kostenersatz innerhalb von vier Monaten ab Beginn der
  Hilfeleistung bei der zuständigen Behörde eingebracht wurde,“
* **§ 39 Abs 2 Oö. SOHAG:** „Verwaltungsübertretungen sind mit einer Geldstrafe bis zu 220 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Januar 2020 (§ 45 Abs 1); Kostenersatz und Rückerstattung für frühere Leistungen richten
sich nach § 44 Abs 5 ebenfalls nach diesem Gesetz (§ 33 wird deshalb ohne Stichtag gerechnet). Die Änderungen
des § 28 Abs 2 und des § 13 Abs 5 gelten seit 1. Februar 2026 (LGBl. Nr. 98/2025); Artikel III dieser Novelle
enthält dafür keine Übergangsregel.

Berühren die Anzeigefrist (§ 28) oder die Antragsfrist Dritter (§ 35) den Zeitraum vom 22. März bis
30. April 2020 (COVID-19-Fristenhemmung, nicht gerechnet), so ist die Antwort nie `nein`.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (`ris.py judikatur "SHG AusführungsG OÖ 2020 §13|28|33|39" --gericht Vwgh`).
* **VwGH 21. 11. 2023, Ra 2022/10/0131** (`ECLI:AT:VWGH:2023:RA2022100131.L01`, `…L02`, `…L03`): »Wechselnde
  Einkommen« im Sinn des § 13 Abs 4 sind regelmäßige, verschieden hohe Einkünfte, nicht erst später
  anfallende. § 28 Abs 7 verpflichtet unabhängig von Abs 2 zur Rückerstattung und knüpft an die zulässige
  Aufrollung an.

## Befunde

* **Seit 2026 ohne Vorsatz (`bewusst_egal_ab_2026`):** Für Leistungen ab Februar 2026 kommt es beim Verschweigen
  nicht mehr darauf an, ob es bewusst geschah; davor schon. Auch falsche Angaben zu anderen wesentlichen
  Tatsachen als den eigenen Einkommens-, Vermögens- und Wohnverhältnissen zählen erst seit dann.
* **Altfälle mit unbewusstem Verschweigen sind offen (`altfall_unbewusst_offen`):** Wird über eine vor Februar 2026
  zugekommene Leistung danach entschieden, regelt das Gesetz den Übergang nicht.
* **Kein Unterhaltsersatz von Kindern und Enkeln:** Als unterhaltspflichtige
  Angehörige dürfen Kinder, Enkel und Großeltern nicht zum Ersatz herangezogen werden; als Erben haften sie bis
  zum Wert des Nachlasses (§ 30 Abs 3); für andere Ansprüche gegen sie gilt § 32 Abs 1.

**Annahmen:** (1) Die Grenze des § 30 Abs 2 Z 2 ist das Sechsfache des Basiswerts, der in Cent eingegeben wird.
(2) Der Eintritt der Verjährung an einem freien 31. Dezember: beide Enden (`offen` dazwischen). (3) Die
Verjährungsfrist läuft für die Hilfe jedes Kalenderjahres gesondert ab dessen Ende.

## Nicht modelliert

* § 44 Abs 5: Für Leistungen vor 2020 gilt dieses Gesetz; `rueckerstattung` gibt dafür trotzdem `offen`, weil
  Anzeigepflicht und Tatbestände damals aus dem früheren Recht stammten.
* § 28 Abs 3, 5, 6 und 8; § 29; § 30 Abs 1 (Sicherstellung) außer als Eingabe und Abs 3; § 31 Abs 1 (sittliche
  Rechtfertigung, Gefährdung des Erfolgs); § 32; § 33 Abs 1 Satz 2 (Wirkung der Unterbrechung); § 34; § 35 Abs 1
  und 2 Z 2 außer der Frist und der Höhe; § 39 Abs 1 (Tatbestand) und die Verjährung nach dem VStG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 28, 30, 31, 33, 35, 39 Oö. SOHAG (Anzeige, Rückerstattung, Kostenersatz, Strafe) | `bewusst_egal_ab_2026`, `sechsfaches_grenze`

namespace AustrianLawLean.SOHAG.Rueckerstattung

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung Grundlagen.Fristende

/-- § 45 Abs 1: Beginn des Gesetzes. -/
def geltungsbeginn : Datum := ⟨2020, 1, 1⟩

/-- Artikel III Abs 1 LGBl. Nr. 98/2025. -/
def novelle2026 : Datum := ⟨2026, 2, 1⟩

/-- Berührt eine Frist von `a` bis `b` den Zeitraum vom 22. März bis 30. April 2020 (COVID-19-Fristenhemmung), so
    wird ein `nein` zu `offen`: Die Verlängerung wird nicht gerechnet. -/
def mitFruehjahr2020 (a b : Datum) (w : Wertung) : Wertung :=
  if Datum.le a ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ b && decide (w = .nein) then .offen else w

/-! ## Aufrollung (§ 13 Abs 4) -/

/-- § 13 Abs 4 Satz 1: ob eine Aufrollung zum Ausgleich monatlicher Überbezüge vorgenommen werden kann: bei wechselnden
    Einkommen (nach VwGH Ra 2022/10/0131 regelmäßige, verschieden hohe), wechselnden Anspruchszeiten oder
    Vorschussleistungen. „kann“: keine Pflicht; in anderen Fällen schweigt der Satz, deshalb `offen`, nie `nein`
    (§ 13 Abs 5 wendet Abs 4 sinngemäß auf Leistungen Dritter an).
    @key p13/abs4/satz1
    @nicht-modelliert p13/abs4/satz3: Vorbehalt: Rückerstattung (§ 28) und Kostenersatz (§§ 30 bis 32) werden ohne Bezug zur Aufrollung gerechnet.
    @nicht-modelliert p13/abs4/satz4-5: Anmerkung des RIS zur Novelle (LGBl. Nr. 6/2020), kein Norminhalt. -/
def aufrollungErlaubt (wechselndesEinkommen wechselndeAnspruchszeiten vorschuss : Bool) : Wertung :=
  if wechselndesEinkommen || wechselndeAnspruchszeiten || vorschuss then .ja else .offen

/-- § 13 Abs 4 Satz 2: ob der monatliche Einbehalt die 15 % der zuerkannten Richtsätze nicht übersteigt.
    @key p13/abs4/satz2
    @nicht-modelliert p13/abs1: Auszahlung.
    @nicht-modelliert p13/abs2: Sachleistung bei unzweckmäßiger Verwendung, Wertung.
    @nicht-modelliert p13/abs3: Betrauung von Einrichtungen.
    @nicht-modelliert p13/abs5: sinngemäße Aufrollung nachträglicher Leistungen Dritter. -/
def einbehaltHoechstgrenzeEingehalten (richtsaetzeCent einbehaltCent : Nat) : Bool :=
  decide (einbehaltCent * 100 ≤ richtsaetzeCent * 15)

/-! ## Anzeigepflicht und Rückerstattung (§ 28) -/

/-- § 28 Abs 1: ob die Anzeige rechtzeitig war: unverzüglich und längstens binnen zwei Wochen nach Eintritt oder
    Bekanntwerden. Offen ist, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb das Ende rückt. @key p28/abs1 -/
def anzeigeRechtzeitig (eintritt anzeige : Datum) (unverzueglich : Wertung := .offen) : Wertung :=
  let ende := eintritt.plusTage 14
  und unverzueglich
    (mitFruehjahr2020 eintritt ende (rechtzeitigAvgOderArt5 ende anzeige))

/-- Die Umstände, unter denen Sozialhilfe zu Unrecht zugekommen ist (§ 28 Abs 2). -/
structure Unrecht where
  zuUnrecht : Bool
  /-- Z 1: wegen Verletzung der Anzeigepflicht. -/
  anzeigeVerletzt : Wertung
  /-- Z 2: auf Grund des Verschweigens oder einer fehlerhaften oder unvollständigen Angabe wesentlicher Tatsachen. -/
  verschwiegenOderFalsch : Wertung
  /-- Ob es um verschwiegene Einkünfte oder um Angaben zu den eigenen Einkommens-, Vermögens- und
      Wohnverhältnissen ging (nur in der Fassung bis 31. Januar 2026 erheblich). -/
  eigeneVerhaeltnisse : Wertung
  /-- Ob das bewusst geschah (nur in der Fassung bis 31. Januar 2026 erheblich). -/
  bewusst : Wertung

/-- § 28 Abs 2 in der Fassung bis 31. Januar 2026. -/
def pflichtAlt (u : Unrecht) : Wertung :=
  und (ofBool u.zuUnrecht)
    (oder u.anzeigeVerletzt (und u.verschwiegenOderFalsch (und u.bewusst u.eigeneVerhaeltnisse)))

/-- § 28 Abs 2 seit 1. Februar 2026: „bewusst“ und die Beschränkung auf die eigenen Verhältnisse sind entfallen. @key p28/abs2 -/
def pflichtNeu (u : Unrecht) : Wertung :=
  und (ofBool u.zuUnrecht) (oder u.anzeigeVerletzt u.verschwiegenOderFalsch)

/-- Ob nach § 28 Abs 2 zurückzuerstatten ist (§ 44 Abs 5 wendet dieses Gesetz auch auf frühere Leistungen an; hier nicht gerechnet, deshalb `offen`): nach dem Tag, an dem die Leistung zugekommen ist, und dem Tag des
    Bescheids. Zugekommen vor der Novelle und entschieden danach: nur wenn beide Fassungen gleich ausgehen, sonst
    `offen`. Vor 2020 `offen`.
    @nicht-modelliert p28/abs3: Vergleich.
    @nicht-modelliert p28/abs5: Teilbeträge, Wertung.
    @nicht-modelliert p28/abs6: Hinweispflicht der Behörde.
    @nicht-modelliert p28/abs8: Zuständigkeit. -/
def rueckerstattung (u : Unrecht) (zugekommen bescheid : Datum) : Wertung :=
  if Datum.lt zugekommen geltungsbeginn then .offen
  else if Datum.lt bescheid novelle2026 then pflichtAlt u
  else if !Datum.lt zugekommen novelle2026 then pflichtNeu u
  else if pflichtAlt u = pflichtNeu u then pflichtNeu u
  else .offen

/-- § 28 Abs 7: Überbezüge nach § 13 Abs 4, die nicht mehr einbehalten werden können, und zu Unrecht bezogene
    Soforthilfe sind unabhängig von Abs 2 zurückzuerstatten (VwGH Ra 2022/10/0131). @key p28/abs7 -/
def rueckerstattungAbs7 (nichtEinbehaltbarerUeberbezug unrechteSoforthilfe : Bool) : Bool :=
  nichtEinbehaltbarerUeberbezug || unrechteSoforthilfe

/-- § 28 Abs 2 Satz 2: ob die Rückerstattungspflicht nach Abs 2 verjährt ist. `nein` für Leistungen seit der
    Novelle; für frühere nur bei Z 2 (bewusstes Verschweigen), sonst `offen`. -/
def rueckerstattungVerjaehrt (u : Unrecht) (zugekommen : Datum) : Wertung :=
  if !Datum.lt zugekommen novelle2026 then .nein
  else if und u.verschwiegenOderFalsch (und u.bewusst u.eigeneVerhaeltnisse) = .ja then .nein
  else .offen

/-- § 28 Abs 4 Satz 1: ob die Behörde über die Rückerstattung mit Bescheid absprechen muss: auf Antrag des Trägers der
    Sozialhilfe, wenn kein Vergleich nach Abs 3 versucht wird oder zustande kommt. Ohne Antrag oder bei Vergleich
    schweigt der Satz (`offen`). @key p28/abs4/satz1 -/
def bescheidUeberRueckerstattung (vergleichZustande antragTraeger : Bool) : Wertung :=
  if !vergleichZustande && antragTraeger then .ja else .offen

/-- § 28 Abs 4 Satz 2: ob die Kürzung der laufenden Leistung zur Rückerstattung die 50 % nicht übersteigt.
    @key p28/abs4/satz2 -/
def kuerzungHoechstgrenzeEingehalten (laufendCent kuerzungCent : Nat) : Bool :=
  decide (kuerzungCent * 2 ≤ laufendCent)

/-! ## Kostenersatz (§§ 30, 31, 33, 35) -/

/-- § 30 Abs 2: ob der Ersatz gegenüber der leistungsbeziehenden Person nach diesem Absatz ausgeschlossen ist (`false`
    heißt nur, dass § 30 Abs 2 nicht greift: § 34 Abs 1 (wirtschaftliche Existenz) und Abs 5 (Nachsicht) bleiben): Leistungen für die
    Zeit vor der Volljährigkeit (Z 1), oder die Summe im Kalenderjahr übersteigt das Sechsfache des
    Richtsatzes nicht (Z 2). @key p30/abs2/satz1 @key p30/abs2/z1 @key p30/abs2/z2 @key p30/abs2/s1
    @nicht-modelliert p30/abs1: Ersatz bei erworbenem Vermögen, Voraussetzung im Aufrufer.
    @nicht-modelliert p30/abs3: Haftung der Erben bis zum Wert des Nachlasses. -/
def ersatzAusgeschlossen (vorVolljaehrigkeit : Bool) (summeImJahrCent basisCent : Nat) : Bool :=
  vorVolljaehrigkeit || decide (summeImJahrCent ≤ 6 * basisCent)

/-- Verhältnis einer angehörigen Person zur leistungsbeziehenden Person. -/
inductive Angehoeriger where
  | grosselternteil
  | kind
  | enkelkind
  | elternteil
  | sonstige
  deriving DecidableEq, Repr

/-- § 31 Abs 2: ob die angehörige Person nicht **nach § 31 Abs 1** (Unterhaltspflicht) zum Ersatz herangezogen
    werden darf. Ersatzpflichten aus anderem Grund bleiben, besonders aus Ansprüchen der leistungsbeziehenden
    Person gegen sie (§ 32 Abs 1, etwa aus einem Übergabsvertrag) und als Erbin oder Erbe (§ 30 Abs 3). `bezugNachVolljaehrigkeit`:
    die Person hat nach Erreichen der Volljährigkeit Leistungen bezogen. Ein `false` sagt nicht, dass Ersatz zu
    leisten ist (Abs 1). @key p31/abs2
    @nicht-modelliert p31/abs1: Ersatz im Rahmen der Unterhaltspflicht mit sittlicher Rechtfertigung, Wertung. -/
def angehoerigenErsatzVerboten (wer : Angehoeriger) (bezugNachVolljaehrigkeit : Bool) : Bool :=
  match wer with
  | .grosselternteil | .kind | .enkelkind => true
  | .elternteil => bezugNachVolljaehrigkeit
  | .sonstige => false

/-- § 33 Abs 1 Satz 1: letzter Tag, an dem ein Ersatzanspruch für Hilfe im Jahr `jahr` noch nicht verjährt ist. -/
def verjaehrungsEnde (jahr : Nat) : Datum := ⟨jahr + 3, 12, 31⟩

/-- § 33: ob der Anspruch am Tag `zugang` (Zugang der Geltendmachung) noch nicht verjährt ist. Nur dieser Zugang an die
    ersatzpflichtige Person unterbricht die Verjährung (Abs 1 Satz 2); was danach läuft, sagt der Text nicht.
    Sichergestellte Ansprüche (§ 16 Abs 2) verjähren nie (Abs 2). @key p33/abs1/satz1 @key p33/abs1/satz2 @key p33/abs2 -/
def geltendmachungRechtzeitig (jahr : Nat) (zugang : Datum) (sichergestellt : Bool) : Wertung :=
  if sichergestellt then .ja
  else rechtzeitigMitOderOhneVerschiebung (verjaehrungsEnde jahr) zugang

/-- § 35 Abs 2 Z 1: ob der Antrag der Person oder Einrichtung, die dringend geholfen hat, rechtzeitig ist: vier
    Monate ab Beginn der Hilfeleistung. @key p35/abs2/z1
    @nicht-modelliert p35/abs1: Anspruch dem Grunde nach (Dringlichkeit), Wertung. -/
def drittantragRechtzeitig (beginnHilfe antrag : Datum) : Wertung :=
  let ende := beginnHilfe.plusMonate 4
  mitFruehjahr2020 beginnHilfe ende (rechtzeitigMitOderOhneVerschiebung ende antrag)

/-- § 35 Abs 2: Ein Anspruch nach Abs 1 besteht „nur, wenn“ der Antrag rechtzeitig ist (Z 1) und die helfende Person Ersatz
    nach keiner anderen gesetzlichen Grundlage trotz angemessener Rechtsverfolgung erhält (Z 2). `nein`, wenn eine
    Voraussetzung fehlt; sonst `offen`, weil noch Abs 1 (Dringlichkeit) zu prüfen ist. `rechtzeitig`: Ergebnis von
    `drittantragRechtzeitig`; `andererErsatz`: sie erhält Ersatz aus anderem Grund; `rechtsverfolgung`: sie hat
    angemessen versucht, ihn dort zu bekommen. @key p35/abs2/satz1 @key p35/abs2/z2 -/
def drittanspruchNachAbs2 (rechtzeitig : Wertung) (andererErsatz : Bool) (rechtsverfolgung : Wertung) : Wertung :=
  if rechtzeitig = .nein || andererErsatz || rechtsverfolgung = .nein then .nein else .offen

/-- § 35 Abs 3: Ersatz höchstens bis zum Betrag, der bei Sozialhilfe aufgelaufen wäre. @key p35/abs3 -/
def drittersatzCent (kostenCent sozialhilfeCent : Nat) : Nat := min kostenCent sozialhilfeCent

/-! ## Strafe (§ 39) -/

/-- § 39 Abs 2: ob eine Geldstrafe im Rahmen bis 220 Euro liegt. @key p39/abs2
    @nicht-modelliert p39/abs1: Tatbestand der Auskunftspflichtverletzung nach § 23 Abs 3 und 4. -/
def strafeImRahmen (cent : Nat) : Bool := decide (cent ≤ 22000)

/-! ## Sätze -/

/-- **Satz (Novelle):** Für Leistungen seit Februar 2026 hängt die Rückerstattung nicht vom Bewusstsein ab. -/
theorem bewusst_egal_ab_2026 (u : Unrecht) (w : Wertung) (z b : Datum) (h1 : Datum.lt z geltungsbeginn = false)
    (hz : Datum.lt z novelle2026 = false) (hb : Datum.lt b novelle2026 = false) :
    rueckerstattung { u with bewusst := w } z b = rueckerstattung u z b := by
  simp [rueckerstattung, pflichtNeu, h1, hz, hb]

/-- **Satz:** Ein unbewusstes Verschweigen ohne Anzeigepflichtverletzung vor der Novelle ist bei einem Bescheid
    danach offen. -/
theorem altfall_unbewusst_offen (z b : Datum) (h1 : Datum.lt z geltungsbeginn = false)
    (hz : Datum.lt z novelle2026 = true) (hb : Datum.lt b novelle2026 = false) :
    rueckerstattung ⟨true, .nein, .ja, .nein, .ja⟩ z b = .offen := by
  simp [rueckerstattung, pflichtAlt, pflichtNeu, h1, hz, hb, ofBool, und, oder]

/-- **Ausgewiesen (entfaltet nur die Definition):** Als Unterhaltspflichtige dürfen Kinder, Enkel und Großeltern nicht zum Ersatz herangezogen werden. -/
theorem kinder_kein_unterhaltsersatz (b : Bool) : angehoerigenErsatzVerboten .kind b = true ∧
    angehoerigenErsatzVerboten .enkelkind b = true ∧ angehoerigenErsatzVerboten .grosselternteil b = true :=
  ⟨rfl, rfl, rfl⟩

/-- **Satz:** Eine Jahressumme bis zum Sechsfachen des Basiswerts ist nicht zu ersetzen; ein Cent mehr aus der
    Zeit der Volljährigkeit fällt nicht mehr unter diese Ausnahme. -/
theorem sechsfaches_grenze (basis : Nat) :
    ersatzAusgeschlossen false (6 * basis) basis = true ∧ ersatzAusgeschlossen false (6 * basis + 1) basis = false := by
  constructor <;> simp [ersatzAusgeschlossen]

/-- **Satz:** Der Ersatz an Dritte übersteigt weder die Kosten noch den Sozialhilfebetrag. -/
theorem drittersatz_grenzen (k s : Nat) : drittersatzCent k s ≤ k ∧ drittersatzCent k s ≤ s :=
  ⟨Nat.min_le_left k s, Nat.min_le_right k s⟩

/-! ## Beispiele -/

example : aufrollungErlaubt true false false = .ja ∧ aufrollungErlaubt false true false = .ja ∧
    aufrollungErlaubt false false true = .ja ∧ aufrollungErlaubt false false false = .offen ∧
    bescheidUeberRueckerstattung false true = .ja ∧ bescheidUeberRueckerstattung true true = .offen ∧
    bescheidUeberRueckerstattung false false = .offen ∧
    drittanspruchNachAbs2 .ja false .ja = .offen ∧ drittanspruchNachAbs2 .nein false .ja = .nein ∧
    drittanspruchNachAbs2 .ja true .ja = .nein ∧ drittanspruchNachAbs2 .ja false .nein = .nein ∧
    drittanspruchNachAbs2 .offen false .offen = .offen := by decide

example : einbehaltHoechstgrenzeEingehalten 100000 15000 = true ∧ einbehaltHoechstgrenzeEingehalten 100000 15001 = false ∧
    kuerzungHoechstgrenzeEingehalten 100000 50000 = true ∧ kuerzungHoechstgrenzeEingehalten 100000 50001 = false ∧
    strafeImRahmen 22000 = true ∧ strafeImRahmen 22001 = false ∧
    rueckerstattungAbs7 false true = true ∧ rueckerstattungAbs7 false false = false := by decide

/-- Eintritt am Montag, 2. März 2026: zwei Wochen enden am Montag, 16. März. -/
example : anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .ja = .ja ∧
    anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .ja = .nein ∧
    anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .offen ∧
    anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ .nein = .nein := by decide +kernel

/-- Muster: unbewusst falsche Angabe, Anzeigepflicht nicht verletzt. -/
def musterUnbewusst : Unrecht :=
  { zuUnrecht := true, anzeigeVerletzt := .nein, verschwiegenOderFalsch := .ja, bewusst := .nein,
    eigeneVerhaeltnisse := .ja }

example : rueckerstattung musterUnbewusst ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ = .nein ∧
    rueckerstattung musterUnbewusst ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ = .offen ∧
    rueckerstattung musterUnbewusst ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    rueckerstattung { musterUnbewusst with bewusst := .ja } ⟨2025, 6, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    rueckerstattung { musterUnbewusst with bewusst := .ja, eigeneVerhaeltnisse := .nein } ⟨2025, 6, 1⟩ ⟨2025, 7, 1⟩ = .nein ∧
    rueckerstattung { musterUnbewusst with zuUnrecht := false } ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .nein ∧
    rueckerstattung musterUnbewusst ⟨2019, 12, 31⟩ ⟨2026, 3, 1⟩ = .offen ∧
    rueckerstattungVerjaehrt musterUnbewusst ⟨2026, 2, 1⟩ = .nein ∧
    rueckerstattungVerjaehrt musterUnbewusst ⟨2026, 1, 31⟩ = .offen ∧
    rueckerstattungVerjaehrt { musterUnbewusst with bewusst := .ja } ⟨2025, 1, 1⟩ = .nein := by decide +kernel

/-- Hilfe im Jahr 2023: bis 31. Dezember 2026 nicht verjährt, ab 1. Jänner 2027 verjährt. Hilfe im Jahr 2025:
    der 31. Dezember 2028 ist ein Sonntag, der 2. Jänner 2029 offen. -/
example : geltendmachungRechtzeitig 2023 ⟨2026, 12, 31⟩ false = .ja ∧
    geltendmachungRechtzeitig 2023 ⟨2027, 1, 1⟩ false = .nein ∧
    geltendmachungRechtzeitig 2023 ⟨2030, 1, 1⟩ true = .ja ∧
    geltendmachungRechtzeitig 2025 ⟨2029, 1, 2⟩ false = .offen ∧
    geltendmachungRechtzeitig 2025 ⟨2029, 1, 3⟩ false = .nein := by decide +kernel

/-- Frühjahr 2020: nach dem rechnerischen Ende `offen`. -/
example : anzeigeRechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 4, 20⟩ .ja = .offen ∧
    drittantragRechtzeitig ⟨2019, 12, 1⟩ ⟨2020, 5, 4⟩ = .offen := by decide +kernel

/-- Dringende Hilfe ab 4. März 2026: vier Monate enden am Samstag, 4. Juli; Montag, 6. Juli, offen. -/
example : drittantragRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 7, 4⟩ = .ja ∧
    drittantragRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 7, 6⟩ = .offen ∧
    drittantragRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 7, 7⟩ = .nein ∧ drittersatzCent 50000 40000 = 40000 ∧
    angehoerigenErsatzVerboten .elternteil false = false ∧ angehoerigenErsatzVerboten .elternteil true = true ∧
    angehoerigenErsatzVerboten .sonstige true = false := by decide +kernel

end AustrianLawLean.SOHAG.Rueckerstattung
