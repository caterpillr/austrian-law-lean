import AustrianLawLean.PakStG.Steuer

/-!
# Paketsteuer: Erklärung, Fälligkeit, Festsetzung, Fiskalvertreter (§§ 6 bis 13 Paketsteuergesetz – PakStG)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0 (die Fassung vom 1. Juni 2028 ist wörtlich gleich, abgefragt). Paketsteuergesetz (PakStG, BGBl. I Nr. 62/2026 Art 44, Gesetzesnummer 20013257):
§ 6 (`NOR40280311`), § 7 (`NOR40280312`), § 8 (`NOR40280313`), § 9 (`NOR40280314`), § 10 (`NOR40280315`), § 11 (`NOR40280316`), § 12 (`NOR40280317`), § 13 (`NOR40280318`).

Zitate:
* **§ 6 PakStG:** „Der Versandhändler hat die Steuer selbst zu berechnen. Spätestens am letzten Tag des auf den Erklärungszeitraum (§ 7) folgenden Monats ist die Steuererklärung für diesen
  Erklärungszeitraum einzureichen. Die Übermittlung der Erklärung ist nur elektronisch im Verfahren FinanzOnline, und zwar im Weg der Datenstromübermittlung oder im Weg eines Webservices zulässig.“
* **§ 7 PakStG:** „Der Erklärungszeitraum ist das Kalendervierteljahr.“
* **§ 8 PakStG:** „Treten Gründe für eine Berichtigung nach der Einreichung der Erklärung gemäß § 6 ein, hat diese in der nächsten Erklärung zu erfolgen.“
* **§ 9 PakStG:** „(1) Versandhändler, die weder im Inland noch in einem anderen Mitgliedstaat der Europäischen Union oder einem sonstigen Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum
  Sitz, Ort der Geschäftsleitung oder Betriebsstätte haben, sind verpflichtet, zeitgerecht vor der Einreichung der ersten Steuererklärung gemäß § 6 einen zugelassenen Bevollmächtigten (Fiskalvertreter) im
  Sinn des Abs. 2, der auch Zustellungsbevollmächtigter sein muss, zu beauftragen und dem Finanzamt bekannt zu geben. Andere als im ersten Satz genannte Versandhändler können einen zugelassenen
  Bevollmächtigten (Fiskalvertreter) im Sinn des Abs. 2 beauftragen. (2) Zugelassene Fiskalvertreter sind Wirtschaftstreuhänder, Rechtsanwälte und Notare mit Wohnsitz oder Sitz im Inland.“
* **§ 10 PakStG:** „Die Steuer ist spätestens am letzten Tag (Fälligkeitstag) des auf den Erklärungszeitraum folgenden Monats zu entrichten.“
* **§ 11 PakStG:** „Unterlässt der Versandhändler die Einreichung der Steuererklärung pflichtwidrig oder erweist sich die Steuererklärung als unvollständig oder die Selbstberechnung als unrichtig, hat das
  zuständige Finanzamt die Steuer festzusetzen. Die festgesetzte Steuer hat den in § 10 genannten Fälligkeitstag.“
* **§ 12 PakStG:** „Für die Erhebung der Paketsteuer ist jenes Finanzamt zuständig, das für die Erhebung der Umsatzsteuer des Steuerschuldners zuständig ist.“
* **§ 13 PakStG:** „Der Versandhändler ist verpflichtet, Aufzeichnungen zur Feststellung der Steuer und der Grundlagen ihrer Berechnung zu führen und sieben Jahre aufzubewahren. Diese Aufzeichnungen sind
  über Aufforderung des zuständigen Finanzamts elektronisch zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine (siehe `PakStG.Steuer`).

## Befunde

* **Die Frist ist der letzte Tag des Folgemonats (`fristTag`, `frist_monat`):** Für das vierte Quartal 2026 (Oktober bis Dezember, das erste Quartal mit Paketsteuer) ist es der 31. Jänner 2027, für das erste Quartal 2027
  der 30. April 2027; Erklärung und Zahlung sind am selben Tag fällig (`faelligkeit`, Definitionssatz, ausgewiesen).
* **Nur Datenstrom und Webservice (`uebermittlungZulaessig`):** Das Gesetz lässt die Erklärung „nur“ „im Weg der Datenstromübermittlung oder im Weg eines Webservices“ zu; die Eingabe im FinanzOnline-Formular
  steht nicht im Wortlaut und ist nach dem „nur“ ausgeschlossen (Wortlaut; das Unternehmensserviceportal sagt dasselbe, Wegweiser). Papier ist ausgeschlossen.
* **Fiskalvertreter nur für Händler ohne Sitz im Raum der Union und des EWR (`fiskalvertreterPflicht`):** Nur Wirtschaftstreuhänder, Rechtsanwälte und Notare mit Wohnsitz oder Sitz im Inland sind zugelassen
  (`zugelassen`); ein Rechtsanwalt mit Sitz in einem anderen Mitgliedstaat ist es nicht.
* **Festsetzung bei drei Anlässen (`festsetzungNoetig`):** pflichtwidrig unterlassene Erklärung, unvollständige Erklärung, unrichtige Selbstberechnung; jeder genügt allein. Die festgesetzte Steuer hat denselben Fälligkeitstag.
* **Berichtigung in der nächsten Erklärung (`berichtigungsZeitraum`):** nicht in einer berichtigten Erklärung für den früheren Zeitraum.

**Annahmen:** (1) Die Steuer gehört dem Erklärungszeitraum an, in dem die Schuld entsteht (Annahme der Zahlung, § 5); der Wortlaut sagt nicht ausdrücklich, welchem Zeitraum die Steuer zugerechnet wird. (2) Die Aufbewahrung
von „sieben Jahren“ hat im Wortlaut keinen Beginn (nicht modelliert). (3) Die Zuständigkeit des Finanzamts ist Eingabe (§ 12). (4) Die Tage der Monate richten sich nach dem gregorianischen Kalender (Schaltjahr
für den Februar, der als Fristmonat nie vorkommt).

## Nicht modelliert

Beginn der Aufbewahrung (§ 13), die Elektronische Übermittlung der Aufzeichnungen im Einzelnen, Zustellungsbevollmächtigung im Einzelnen, Säumniszuschlag und Verspätungszuschlag nach BAO, Strafen, Vollziehung (§ 14),
Verweisungen (§ 15), Evaluierung (§ 16) und die Zuständigkeit im Einzelnen (§ 12).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PakStG.Verfahren

/-! ## Erklärungszeitraum und Frist (§§ 6, 7, 10) -/

/-- Der Erklärungszeitraum: ein Kalendervierteljahr (§ 7). -/
structure Quartal where
  jahr : Nat
  /-- Das Quartal 1 bis 4. -/
  nr : Nat
  deriving DecidableEq, Repr

/-- Das Quartal, dem ein Monat angehört (`1 ≤ mon ≤ 12`). -/
def quartalVon (jahr mon : Nat) : Quartal := ⟨jahr, (mon - 1) / 3 + 1⟩

/-- Schaltjahr nach dem gregorianischen Kalender. -/
def schaltjahr (jahr : Nat) : Bool := (jahr % 4 == 0 && jahr % 100 != 0) || jahr % 400 == 0

/-- Die Tage eines Monats. -/
def tageImMonat (jahr mon : Nat) : Nat :=
  if mon = 2 then (if schaltjahr jahr then 29 else 28)
  else if mon = 4 ∨ mon = 6 ∨ mon = 9 ∨ mon = 11 then 30 else 31

/-- § 6 Satz 2: Der letzte Tag des auf den Erklärungszeitraum folgenden Monats: als (Jahr, Monat, Tag). Auf das vierte Quartal folgt der Jänner des nächsten Jahres. -/
def fristTag (q : Quartal) : Nat × Nat × Nat :=
  let m := 3 * q.nr % 12 + 1
  let j := if q.nr = 4 then q.jahr + 1 else q.jahr
  (j, m, tageImMonat j m)

/-- § 10: Fälligkeitstag der Steuer: derselbe letzte Tag des Folgemonats (Definitionssatz, ausgewiesen). -/
def faelligkeit (q : Quartal) : Nat × Nat × Nat := fristTag q

/-- Definitionssatz, ausgewiesen (§ 6 und § 10): Erklärungsfrist und Fälligkeit fallen zusammen. -/
theorem faelligkeit_gleich_frist (q : Quartal) : faelligkeit q = fristTag q := rfl

/-- Das erste Quartal mit Paketsteuer ist das vierte Quartal 2026 (Oktober 2026): Frist 31. Jänner 2027. Weitere Beispiele: erstes Quartal 2027: 30. April; zweites: 31. Juli; drittes: 31. Oktober;
    viertes Quartal 2027: 31. Jänner 2028. -/
example : fristTag ⟨2026, 4⟩ = (2027, 1, 31) ∧ fristTag ⟨2027, 1⟩ = (2027, 4, 30) ∧ fristTag ⟨2027, 2⟩ = (2027, 7, 31) ∧
    fristTag ⟨2027, 3⟩ = (2027, 10, 31) ∧ fristTag ⟨2027, 4⟩ = (2028, 1, 31) ∧ quartalVon 2026 10 = ⟨2026, 4⟩ ∧ quartalVon 2026 12 = ⟨2026, 4⟩ ∧
    quartalVon 2027 1 = ⟨2027, 1⟩ := by decide

/-- Definitionssatz, ausgewiesen (§ 6 Satz 2): Der Fristtag ist immer der letzte Tag des Monats (für jedes Quartal 1 bis 4); der Gehalt liegt in den Beispielen oben (Jänner 31, April 30, Februar kommt als Fristmonat nie vor) und in `frist_monat`. -/
theorem frist_letzter_tag (q : Quartal) (h : 1 ≤ q.nr ∧ q.nr ≤ 4) : (fristTag q).2.2 = tageImMonat (fristTag q).1 (fristTag q).2.1 := by
  rcases q with ⟨j, n⟩
  obtain ⟨h1, h2⟩ := h
  simp only at h1 h2
  have h4 : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
  rcases h4 with rfl | rfl | rfl | rfl <;> simp [fristTag, tageImMonat]

/-- Die Frist liegt nach dem Ende des Quartals: Der Monat des Fristtags ist 1, 4, 7 oder 10 (nie ein Monat innerhalb des Erklärungszeitraums). -/
theorem frist_monat (q : Quartal) (h : 1 ≤ q.nr ∧ q.nr ≤ 4) : (fristTag q).2.1 = 1 ∨ (fristTag q).2.1 = 4 ∨ (fristTag q).2.1 = 7 ∨ (fristTag q).2.1 = 10 := by
  rcases q with ⟨j, n⟩
  obtain ⟨h1, h2⟩ := h
  simp only at h1 h2
  have h4 : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
  rcases h4 with rfl | rfl | rfl | rfl <;> simp [fristTag, tageImMonat]

/-- Die Berichtigung erfolgt in der nächsten Erklärung (§ 8): das Folgequartal. -/
def berichtigungsZeitraum (q : Quartal) : Quartal := if q.nr = 4 then ⟨q.jahr + 1, 1⟩ else ⟨q.jahr, q.nr + 1⟩

example : berichtigungsZeitraum ⟨2026, 4⟩ = ⟨2027, 1⟩ ∧ berichtigungsZeitraum ⟨2027, 2⟩ = ⟨2027, 3⟩ := by decide

/-- Die Frist der nächsten Erklärung liegt immer nach der Frist der Erklärung, die berichtigt wird: Die Berichtigung ist eine spätere Erklärung (für Quartale 1 bis 4, als Zahl `Jahr·10000 + Monat·100 + Tag`). -/
def datumsZahl (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

theorem berichtigung_spaeter (q : Quartal) (h : 1 ≤ q.nr ∧ q.nr ≤ 4) :
    datumsZahl (fristTag q) < datumsZahl (fristTag (berichtigungsZeitraum q)) := by
  rcases q with ⟨j, n⟩
  obtain ⟨h1, h2⟩ := h
  simp only at h1 h2
  have h4 : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
  rcases h4 with rfl | rfl | rfl | rfl <;> simp [fristTag, berichtigungsZeitraum, datumsZahl, tageImMonat] <;> omega

/-! ## Übermittlung (§ 6 Satz 3) -/

/-- Wege der Übermittlung der Erklärung. -/
inductive Weg where
  | datenstrom
  | webservice
  /-- Eingabe in das FinanzOnline-Formular durch den Versandhändler (nicht im Wortlaut genannt, daher nicht zulässig). -/
  | finanzOnlineFormular
  | papier
  deriving DecidableEq, Repr

/-- § 6 Satz 3: Nur elektronisch im Verfahren FinanzOnline, und zwar im Weg der Datenstromübermittlung oder im Weg eines Webservices. -/
def uebermittlungZulaessig : Weg → Bool
  | .datenstrom => true
  | .webservice => true
  | .finanzOnlineFormular => false
  | .papier => false

example : uebermittlungZulaessig .datenstrom = true ∧ uebermittlungZulaessig .webservice = true ∧ uebermittlungZulaessig .finanzOnlineFormular = false ∧
    uebermittlungZulaessig .papier = false := by decide

/-! ## Fiskalvertreter (§ 9) -/

/-- § 9 Abs 1 Satz 1: Verpflichtet sind Versandhändler, die weder im Inland noch in einem anderen Mitgliedstaat oder einem EWR-Vertragsstaat Sitz, Ort der Geschäftsleitung oder Betriebsstätte haben
    (Eingabe `imRaumUnionEWR`: einer dieser Anknüpfungspunkte besteht dort). -/
def fiskalvertreterPflicht (imRaumUnionEWR : Bool) : Bool := !imRaumUnionEWR

/-- Berufe, die Fiskalvertreter sein können (§ 9 Abs 2). -/
inductive Beruf where
  | wirtschaftstreuhaender
  | rechtsanwalt
  | notar
  | andere
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Zugelassen sind Wirtschaftstreuhänder, Rechtsanwälte und Notare mit Wohnsitz oder Sitz im Inland. -/
def zugelassen (b : Beruf) (wohnsitzOderSitzInland : Bool) : Bool :=
  wohnsitzOderSitzInland && (b = .wirtschaftstreuhaender || b = .rechtsanwalt || b = .notar)

example : zugelassen .rechtsanwalt true = true ∧ zugelassen .rechtsanwalt false = false ∧ zugelassen .andere true = false ∧
    fiskalvertreterPflicht false = true ∧ fiskalvertreterPflicht true = false := by decide

/-- Nur Versandhändler mit Anknüpfung im Raum Union und EWR sind von der Pflicht frei (Definitionssatz, ausgewiesen). -/
theorem keine_pflicht_im_raum : fiskalvertreterPflicht true = false := rfl

/-- Ein Versandhändler erfüllt die Pflicht, wenn er im Raum Union/EWR ansässig ist oder einen zugelassenen Fiskalvertreter rechtzeitig (vor der ersten Erklärung, als Zustellungsbevollmächtigten) beauftragt und
    dem Finanzamt bekannt gegeben hat (Eingaben). -/
def pflichtErfuellt (imRaumUnionEWR : Bool) (b : Beruf) (wohnsitzOderSitzInland zustellungsbevollmaechtigt rechtzeitigBeauftragtUndBekanntgegeben : Bool) : Bool :=
  !fiskalvertreterPflicht imRaumUnionEWR ||
    (zugelassen b wohnsitzOderSitzInland && zustellungsbevollmaechtigt && rechtzeitigBeauftragtUndBekanntgegeben)

/-- Jeder Ausgang kommt vor: ansässig im Raum (nichts nötig); Drittlandhändler mit zugelassenem, rechtzeitigem Vertreter; ohne Zustellungsbevollmächtigung nicht; mit Rechtsanwalt im Ausland nicht. -/
example : pflichtErfuellt true .andere false false false = true ∧ pflichtErfuellt false .rechtsanwalt true true true = true ∧
    pflichtErfuellt false .rechtsanwalt true false true = false ∧ pflichtErfuellt false .rechtsanwalt false true true = false ∧
    pflichtErfuellt false .rechtsanwalt true true false = false := by decide

/-! ## Festsetzung (§ 11) -/

/-- § 11: Das Finanzamt setzt die Steuer fest, wenn der Versandhändler die Erklärung pflichtwidrig unterlässt, die Erklärung unvollständig oder die Selbstberechnung unrichtig ist. -/
def festsetzungNoetig (unterlassenPflichtwidrig unvollstaendig unrichtig : Bool) : Bool := unterlassenPflichtwidrig || unvollstaendig || unrichtig

/-- Jeder der drei Anlässe genügt allein; ohne einen gibt es keine Festsetzung. -/
theorem festsetzung_jeder_anlass : festsetzungNoetig true false false = true ∧ festsetzungNoetig false true false = true ∧ festsetzungNoetig false false true = true ∧
    festsetzungNoetig false false false = false := by decide

/-- Aufbewahrungsdauer der Aufzeichnungen in Jahren (§ 13; Beginn im Wortlaut nicht bestimmt, nicht modelliert). -/
def aufbewahrungJahre : Nat := 7

/-- Ein Versandhändler stellt im November 2026 drei Bestellungen mit 2, 1 und 3 Paketen zu (fiktive Zahlen): je Paket 12 Euro, je Bestellung 6 Euro; Frist der Erklärung für das vierte Quartal ist der 31. Jänner 2027. -/
example : PakStG.Steuer.steuer .jePaket [2, 1, 3] = 1200 ∧ PakStG.Steuer.steuer .jeBestellung [2, 1, 3] = 600 ∧ fristTag (quartalVon 2026 11) = (2027, 1, 31) := by decide

end AustrianLawLean.PakStG.Verfahren
