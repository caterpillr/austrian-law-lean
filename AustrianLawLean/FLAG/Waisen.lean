import AustrianLawLean.FLAG.Ausland
import AustrianLawLean.FLAG.Familienbeihilfe
import AustrianLawLean.Grundlagen.Datum

/-!
# Familienbeihilfe für Vollwaisen und Kinder ohne überwiegenden Unterhalt der Eltern (§ 6 FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. § 6 FLAG 1967 (`NOR40269645`, ab 1. Jänner 2026), § 2 (`NOR40280887`, ab
17. Oktober 2026; Gesetzesnummer 10008220).

Zitate:
* **§ 6 Abs 1:** „Anspruch auf Familienbeihilfe haben auch minderjährige Vollwaisen, wenn a) sie im Inland einen Wohnsitz oder
  ihren gewöhnlichen Aufenthalt haben, b) ihnen nicht Unterhalt von ihrem Ehegatten oder ihrem früheren Ehegatten zu leisten
  ist und c) für sie keiner anderen Person Familienbeihilfe zu gewähren ist.“
* **§ 6 Abs 4:** „Als Vollwaisen gelten Personen, deren Vater verstorben, verschollen oder nicht festgestellt und deren Mutter
  verstorben, verschollen oder unbekannt ist.“
* **§ 6 Abs 5 Satz 1:** „Kinder, deren Eltern ihnen nicht überwiegend Unterhalt leisten und deren Unterhalt nicht zur Gänze aus
  Mitteln der Kinder- und Jugendhilfe oder nicht zur Gänze aus öffentlichen Mitteln zur Sicherung des Lebensunterhaltes und des
  Wohnbedarfes getragen wird, haben unter denselben Voraussetzungen Anspruch auf Familienbeihilfe, unter denen eine Vollwaise
  Anspruch auf Familienbeihilfe hat (Abs. 1 bis 3).“
* **§ 6 Abs 6:** „§ 6 Abs. 5 gilt nicht für Personen im Sinne des § 1 Z 3 und Z 4 des Strafvollzugsgesetzes, BGBl.
  Nr. 144/1969, sofern die Bestimmungen des Strafvollzugsgesetzes, BGBl. Nr. 144/1969, auf sie Anwendung finden.“
* **§ 6 Abs 3 Satz 1 und 2:** „Ein zu versteuerndes Einkommen (§ 33 Abs. 1 EStG 1988) einer Vollwaise führt bis zu einem Betrag
  von 17 212 € in einem Kalenderjahr nicht zum Wegfall der Familienbeihilfe. Übersteigt das zu versteuernde Einkommen
  (§ 33 Abs. 1 EStG 1988) der Vollwaise in einem Kalenderjahr, das nach dem Kalenderjahr liegt, in dem die Vollwaise das
  19. Lebensjahr vollendet hat, den Betrag von 17 212 €, so verringert sich die Familienbeihilfe, die der Vollwaise nach § 8
  Abs. 2 einschließlich § 8 Abs. 4 gewährt wird, für dieses Kalenderjahr um den 17 212 € übersteigenden Betrag.“

* **§ 2 Abs 8 Satz 1:** „Personen haben nur dann Anspruch auf Familienbeihilfe, wenn sie den Mittelpunkt der Lebensinteressen
  im Bundesgebiet haben.“
* **§ 2 Abs 10 Satz 2:** „Kein Anspruch auf Familienbeihilfe besteht für Kinder, die Leistungen aus der Grundversorgung
  erhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Unionsrecht

Ein Anspruch auf eine gleichartige ausländische Beihilfe aus einem EU- oder EWR-Staat oder der Schweiz schließt nicht einfach
aus (VO (EG) 883/2004, siehe `FLAG/Ausland.lean`): Sind die übrigen Voraussetzungen erfüllt, gibt `anspruch` `none`. Ein
Anspruch aus einem anderen Staat schließt aus (§ 4 Abs 1).

## Geltungsbeginn

Rechnet ab dem 1. Jänner 2026 (§ 55 Abs 69 Z 2: § 6 Abs 3 in der neuen Fassung), davor `none`. § 6 Abs 5 und 6 in der Fassung
BGBl. I Nr. 77/2018 gelten nach § 55 Abs 39 schon ab 1. Jänner 2016; die früheren Fassungen der anderen Absätze sind nicht
gelesen. § 2 Abs 10 steht in der Fassung ab 17. Oktober 2026 (BGBl. I Nr. 84/2026); bezieht das Kind Grundversorgung, gibt
`anspruch` für die Zeit davor `none` (frühere Rechtslage nicht gelesen).

## Rechtsprechung

Abgefragt: `ris.py judikatur "FamLAG 1967 §6 Abs5" --gericht Vwgh` (66 Treffer, 10 gezeigt).
* **VwGH Ro 2020/16/0048, 31. 1. 2023** (`ECLI:AT:VWGH:2023:RO2020160048.J03`): Ein Anspruch besteht nicht, wenn der Unterhalt
  zur Gänze von der öffentlichen Hand getragen wird; auf die Art der Unterbringung kommt es nicht an. Danach rechnet
  `AnspruchLage.unterhaltGanzOeffentlich`.
* **VwGH Ro 2014/16/0077, 16. 12. 2014** (Stammrechtssatz, wiedergegeben in `ECLI:AT:VWGH:2023:RA2022160025.L03`): Bei § 6
  Abs 5 kommt es auf die tatsächliche Unterhaltsleistung an, nicht auf eine Unterhaltspflicht.
* **VwGH Ra 2025/16/0041, 19. 3. 2026** (`ECLI:AT:VWGH:2026:RA2025160041.L01`, Stammrechtssatz): Für den Eigenanspruch eines
  Kindes nach § 6 Abs 5 gelten auch die Anforderungen des § 3 an Fremde; deshalb das Feld `staatsangehoerigkeitErfuellt`.
* **VwGH Ra 2024/16/0063, 17. 12. 2024** (`ECLI:AT:VWGH:2024:RA2024160063.L05`): Für den Eigenanspruch ist auf die Leistungen
  jedes Elternteils abzustellen.

## Spannungen

### „Nicht zur Gänze aus Mitteln der Kinder- und Jugendhilfe oder nicht zur Gänze aus öffentlichen Mitteln“
**Art:** Einschränkung

**Wortlaut:** § 6 Abs 5 (`NOR40269645`): zwei verneinte Halbsätze mit „oder“; wörtlich genügte schon, dass eine der beiden
Quellen nicht alles trägt.

**Rechtsprechung:** VwGH Ro 2020/16/0048, 31. 1. 2023: Es kommt ausschließlich auf die gänzliche Kostentragung durch die
öffentliche Hand an (`ECLI:AT:VWGH:2023:RO2020160048.J03`).

**Modell:** folgt dem Rechtssatz; `wortlaut_und_rechtsprechung` zeigt den Unterschied an einer Person, deren Unterhalt allein
die Kinder- und Jugendhilfe trägt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 6 Abs 1 nennt für die minderjährige Vollwaise keinen Ausschluss bei voller öffentlicher Tragung des Unterhalts. Ro 2020/16/0048
  spricht allgemein vom Unterhalt ‚einer Person‘; ob das Vollwaisen nach Abs 1 erfasst, ist nicht entschieden belegt: `anspruch`
  gibt dafür `none`.

## Befunde

* **Waisen ohne Eltern oder mit nicht zahlenden Eltern (`sozialwaise_wie_vollwaise`):** Wer keinen überwiegenden Unterhalt von
  den Eltern bekommt und nicht ganz aus öffentlichen Mitteln erhalten wird, steht wie eine Vollwaise.
* **Strafvollzug (`strafvollzug_nur_sozialwaise`):** Abs 6 nimmt nur die Fälle des Abs 5 aus, nicht die Vollwaisen.

## Nicht modelliert

* @nicht-modelliert 10008220/p2/abs1: Anspruch für Kinder bei Eltern, Begriffe und Dauer (§ 2), hier nicht Gegenstand; siehe `FLAG/Familienbeihilfe.lean`.
* @nicht-modelliert 10008220/p2/abs2: Anspruch für Kinder bei Eltern, Begriffe und Dauer (§ 2), hier nicht Gegenstand; siehe `FLAG/Familienbeihilfe.lean`.
* @nicht-modelliert 10008220/p2/abs3: Anspruch für Kinder bei Eltern, Begriffe und Dauer (§ 2), hier nicht Gegenstand; siehe `FLAG/Familienbeihilfe.lean`.
* @nicht-modelliert 10008220/p2/abs3a: Anspruch für Kinder bei Eltern, Begriffe und Dauer (§ 2), hier nicht Gegenstand; siehe `FLAG/Familienbeihilfe.lean`.
* @nicht-modelliert 10008220/p2/abs4: Anspruch für Kinder bei Eltern, Begriffe und Dauer (§ 2), hier nicht Gegenstand; siehe `FLAG/Familienbeihilfe.lean`.
* @nicht-modelliert 10008220/p2/abs5: Anspruch für Kinder bei Eltern, Begriffe und Dauer (§ 2), hier nicht Gegenstand; siehe `FLAG/Familienbeihilfe.lean`.
* @nicht-modelliert 10008220/p2/abs6: Anspruch für Kinder bei Eltern, Begriffe und Dauer (§ 2), hier nicht Gegenstand; siehe `FLAG/Familienbeihilfe.lean`.
* @nicht-modelliert 10008220/p2/abs7: Anspruch für Kinder bei Eltern, Begriffe und Dauer (§ 2), hier nicht Gegenstand; siehe `FLAG/Familienbeihilfe.lean`.
* @nicht-modelliert 10008220/p2/abs9: Anspruch für Kinder bei Eltern, Begriffe und Dauer (§ 2), hier nicht Gegenstand; siehe `FLAG/Familienbeihilfe.lean`.
* @nicht-modelliert 10008220/p2/abs8/satz2: Begriff des Mittelpunkts der Lebensinteressen: Eingabe `lebensmittelpunktInland`.
* @nicht-modelliert 10008220/p2/abs10/satz1: Ausschluss der Person selbst; beim Eigenanspruch ist sie das Kind (Satz 2).
* @nicht-modelliert 10008220/p2/abs10/satz3: Ausnahme bei erheblicher Behinderung, nicht modelliert.
* @nicht-modelliert 10008220/p6/abs2: Volljährige Vollwaisen (Ausbildung, Dienst, Behinderung): `anspruch` gibt dafür `none`.
* @nicht-modelliert 10008220/p6/abs7: COVID-Verlängerung der Anspruchsdauer für Volljährige, nicht modelliert.
* Die Volljährigen nach § 6 Abs 2 (lit a bis k, Ausbildung, Präsenz- und Zivildienst, Behinderung) und die
  COVID-Verlängerung nach Abs 7: Die Funktion beantwortet nur Minderjährige (`volljaehrig` gibt `none`).
* @nicht-modelliert 10008220/p6/abs5/satz2: Erheblich behinderte Kinder mit eigenständigem Haushalt: Die Bestimmung betrifft
  Kinder nach § 2 Abs 1 lit c, also Volljährige, die `anspruch` nicht beantwortet.
* @nicht-modelliert 10008220/p6/abs3/satz3: Ausschluss des § 10 Abs 2 bei der Einkommenskürzung, nicht modelliert.
* @nicht-modelliert 10008220/p6/abs3/satz4: Außer Ansatz bleibende Einkommen (lit a bis e): Das Einkommen ist eine Eingabe.
* @nicht-modelliert 10008220/p6/abs3/lita: Einkommen außerhalb von Anspruchszeiträumen: Teil der Eingabe Einkommen.
* @nicht-modelliert 10008220/p6/abs3/litb: Lehrlingsentschädigungen: Teil der Eingabe Einkommen.
* @nicht-modelliert 10008220/p6/abs3/litc: Waisenpensionen: Teil der Eingabe Einkommen.
* @nicht-modelliert 10008220/p6/abs3/litd: Ausgleichs- und Ergänzungszulagen: Teil der Eingabe Einkommen.
* @nicht-modelliert 10008220/p6/abs3/lite: Pauschalentschädigungen nach dem Heeresgebührengesetz: Teil der Eingabe Einkommen.
* Die Ausnahme vom Ausschluss der Grundversorgung bei erheblicher Behinderung (§ 2 Abs 10 Satz 3), der Wohnsitzbegriff
  (BAO § 26), die Ausnahmen der Einkommensermittlung in § 6 Abs 3 lit a bis e, das Alter nach § 10 Abs 2 (`FLAG/Kalender.lean`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 6 Abs 1, 3 bis 6 FLAG 1967: Vollwaisen und Kinder ohne überwiegenden Unterhalt | `sozialwaise_wie_vollwaise`, `wortlaut_und_rechtsprechung`

namespace AustrianLawLean.FLAG.Waisen

open AustrianLawLean.Grundlagen
open AustrianLawLean.FLAG.Ausland (Beihilfenstaat)

/-- § 6 in dieser Fassung ab 1. Jänner 2026. -/
def abFassung : Datum := ⟨2026, 1, 1⟩

/-- § 2 Abs 10 in dieser Fassung ab 17. Oktober 2026. -/
def abGrundversorgung : Datum := ⟨2026, 10, 17⟩

/-- Lage des Vaters (Abs 4). -/
inductive Vater where
  | lebtBekannt
  | verstorben
  | verschollen
  | nichtFestgestellt
  deriving DecidableEq, Repr

/-- Lage der Mutter (Abs 4). -/
inductive Mutter where
  | lebtBekannt
  | verstorben
  | verschollen
  | unbekannt
  deriving DecidableEq, Repr

/-- § 6 Abs 4: Vollwaise.

    @key 10008220/p6/abs4 -/
def vollwaise (v : Vater) (m : Mutter) : Bool := v != .lebtBekannt && m != .lebtBekannt

/-- Die Tatsachen für Abs 1, 5 und 6. -/
structure AnspruchLage where
  vater : Vater
  mutter : Mutter
  elternLeistenUeberwiegend : Bool
  /-- Die öffentliche Hand trägt den typischen Unterhalt zur Gänze. Trägt das Kind selbst zum Unterhalt bei, ist das nicht der
      Fall (VwGH Ro 2020/16/0048, `ECLI:AT:VWGH:2023:RO2020160048.J03`): dann `false`. Spenden Dritter an die Einrichtung ändern dagegen nichts, wenn die öffentliche
      Hand zur vollen Tragung verpflichtet ist (VwGH Ro 2020/16/0048, `ECLI:AT:VWGH:2023:RO2020160048.J01`): dann `true`. -/
  unterhaltGanzOeffentlich : Bool
  wohnsitzOderAufenthaltInland : Bool
  /-- Österreichisch oder gleichgestellt (§ 53 Abs 1), oder die Voraussetzungen des § 3 für Fremde sind erfüllt. -/
  staatsangehoerigkeitErfuellt : Bool
  unterhaltVomEhegattenZuLeisten : Bool
  andererPersonZuGewaehren : Bool
  /-- Strafgefangene und Untergebrachte (§ 1 Z 3 und 4 StVG), nach VwGH Ra 2022/16/0065 auch Untersuchungshaft und
      vorläufige Anhaltung. -/
  strafvollzug : Bool
  volljaehrig : Bool
  /-- Herkunft eines Anspruchs auf eine gleichartige ausländische Beihilfe (§ 4 Abs 1), `none` ohne Anspruch. -/
  auslandsbeihilfeAnspruch : Option Beihilfenstaat
  /-- Mittelpunkt der Lebensinteressen des Kindes im Bundesgebiet (§ 2 Abs 8). -/
  lebensmittelpunktInland : Bool
  /-- Bezieht das Kind Leistungen aus der Grundversorgung (§ 2 Abs 10 Satz 2)? -/
  grundversorgung : Bool

/-- § 6 Abs 5 Satz 1 mit Abs 6: Kind ohne überwiegenden Unterhalt der Eltern, nicht ganz öffentlich erhalten (VwGH
    Ro 2020/16/0048), nicht im Strafvollzug.

    @key 10008220/p6/abs5/satz1
    @key 10008220/p6/abs6 -/
def sozialwaise (l : AnspruchLage) : Bool :=
  !l.elternLeistenUeberwiegend && !l.unterhaltGanzOeffentlich && !l.strafvollzug

/-- § 6 Abs 1 und 5 mit § 2 Abs 8 und 10: die Voraussetzungen ohne den Ausschluss durch eine ausländische Beihilfe. -/
def voraussetzungen (l : AnspruchLage) : Bool :=
  (vollwaise l.vater l.mutter || sozialwaise l) && l.wohnsitzOderAufenthaltInland && l.staatsangehoerigkeitErfuellt &&
  !l.unterhaltVomEhegattenZuLeisten && !l.andererPersonZuGewaehren && l.lebensmittelpunktInland && !l.grundversorgung

/-- § 6 Abs 1 und 5 mit § 2 Abs 8 und 10: Anspruch eines Minderjährigen. `none`: vor dem 1. Jänner 2026, volljährig (Abs 2 nicht
    modelliert), eine Vollwaise, deren Unterhalt zur Gänze die öffentliche Hand trägt (offen, siehe Spannungen),
    Grundversorgung vor dem 17. Oktober 2026, oder eine ausländische Beihilfe aus EU, EWR oder der Schweiz, wenn sonst alles
    erfüllt ist.

    @key 10008220/p6/abs1
    @key 10008220/p2/abs8/satz1
    @key 10008220/p2/abs10/satz2 -/
def anspruch (stichtag : Datum) (l : AnspruchLage) : Option Bool :=
  if Datum.lt stichtag abFassung || l.volljaehrig || (vollwaise l.vater l.mutter && l.unterhaltGanzOeffentlich) ||
      (l.grundversorgung && Datum.lt stichtag abGrundversorgung) then none
  else match l.auslandsbeihilfeAnspruch with
    | none => some (voraussetzungen l)
    | some .drittstaat => some false
    | some .euEwrSchweiz => if voraussetzungen l then none else some false

/-- § 6 Abs 3: Die Jahresbeihilfe der Waise nach Abzug des übersteigenden Einkommens (wie § 5 Abs 1).

    @key 10008220/p6/abs3/satz1
    @key 10008220/p6/abs3/satz2 -/
def jahresbeihilfeCent (beihilfeCent einkommenEuro : Nat) (jahrNachNeunzehntem : Bool) : Nat :=
  Familienbeihilfe.jahresbeihilfeNachKuerzungCent beihilfeCent einkommenEuro jahrNachNeunzehntem

/-- Die wörtliche Lesart des Abs 5 (verneinte Halbsätze mit „oder“), nur zum Vergleich. -/
def wortlautUnterhalt (ganzKjh ganzSonstigOeffentlich : Bool) : Bool := !ganzKjh || !ganzSonstigOeffentlich

/-- Eine Person ohne überwiegenden Elternunterhalt und ohne ausländische Beihilfe hat den Anspruch unter den übrigen
    Voraussetzungen wie eine Vollwaise. -/
theorem sozialwaise_wie_vollwaise (s : Datum) (l : AnspruchLage) (hs : Datum.lt s abFassung = false)
    (h : l.volljaehrig = false) (hz : sozialwaise l = true)
    (hg : l.grundversorgung = false) (ha : l.auslandsbeihilfeAnspruch = none) :
    anspruch s l = some (l.wohnsitzOderAufenthaltInland && l.staatsangehoerigkeitErfuellt &&
      !l.unterhaltVomEhegattenZuLeisten && !l.andererPersonZuGewaehren &&
      l.lebensmittelpunktInland && !l.grundversorgung) := by
  have ho : l.unterhaltGanzOeffentlich = false := by
    simp [sozialwaise] at hz; exact hz.1.2
  simp [anspruch, voraussetzungen, hs, h, hz, ho, hg, ha, Bool.and_assoc]

/-- Die Ausnahme des Abs 6 trifft die Vollwaisen nicht. -/
theorem strafvollzug_nur_sozialwaise (s : Datum) (l : AnspruchLage) (hs : Datum.lt s abFassung = false)
    (h : l.volljaehrig = false) (hv : vollwaise l.vater l.mutter = true) :
    anspruch s { l with strafvollzug := true } = anspruch s { l with strafvollzug := false } := by
  simp [anspruch, voraussetzungen, hs, h, hv]

/-- Nach dem Wortlaut genügte, dass eine Quelle nicht alles trägt; nach der Rechtsprechung schließt die gänzliche Tragung aus. -/
theorem wortlaut_und_rechtsprechung :
    wortlautUnterhalt true false = true ∧
    anspruch ⟨2026, 12, 25⟩ ⟨.lebtBekannt, .lebtBekannt, false, true, true, true, false, false, false, false, none, true, false⟩ = some false := by
  decide

/-- Eine Vollwaise mit Wohnsitz im Inland. -/
def musterVollwaise : AnspruchLage := ⟨.verstorben, .unbekannt, false, false, true, true, false, false, false, false, none, true, false⟩

example : anspruch ⟨2026, 12, 25⟩ musterVollwaise = some true := by decide
example : anspruch ⟨2025, 12, 31⟩ musterVollwaise = none := by decide
example : anspruch ⟨2026, 1, 1⟩ musterVollwaise = some true := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with staatsangehoerigkeitErfuellt := false } = some false := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with auslandsbeihilfeAnspruch := some .drittstaat } = some false := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with auslandsbeihilfeAnspruch := some .euEwrSchweiz } = none := by decide
example : anspruch ⟨2026, 12, 25⟩ { ({ musterVollwaise with auslandsbeihilfeAnspruch := some .euEwrSchweiz } : AnspruchLage)
    with wohnsitzOderAufenthaltInland := false } = some false := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with volljaehrig := true } = none := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with wohnsitzOderAufenthaltInland := false } = some false := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with unterhaltVomEhegattenZuLeisten := true } = some false := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with andererPersonZuGewaehren := true } = some false := by decide
example : anspruch ⟨2026, 12, 25⟩ ⟨.lebtBekannt, .verstorben, true, false, true, true, false, false, false, false, none, true, false⟩ = some false := by
  decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with lebensmittelpunktInland := false } = some false := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with grundversorgung := true } = some false := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with unterhaltGanzOeffentlich := true } = none := by decide
example : anspruch ⟨2026, 10, 16⟩ { musterVollwaise with grundversorgung := true } = none := by decide
example : anspruch ⟨2026, 10, 17⟩ { musterVollwaise with grundversorgung := true } = some false := by decide
example : vollwaise .nichtFestgestellt .verschollen = true ∧ vollwaise .verstorben .lebtBekannt = false ∧
    vollwaise .lebtBekannt .verstorben = false := by decide
example : sozialwaise { musterVollwaise with strafvollzug := true } = false := by decide
example : anspruch ⟨2026, 12, 25⟩ { musterVollwaise with strafvollzug := true } =
    anspruch ⟨2026, 12, 25⟩ { musterVollwaise with strafvollzug := false } :=
  strafvollzug_nur_sozialwaise _ _ (by decide) rfl (by decide)
example : anspruch ⟨2026, 12, 25⟩ musterVollwaise = some (true && true && !false && !false && true && !false) :=
  sozialwaise_wie_vollwaise _ _ (by decide) rfl (by decide) rfl rfl
example : jahresbeihilfeCent 240480 17212 true = 240480 ∧ jahresbeihilfeCent 240480 17312 true = 230480 ∧
    jahresbeihilfeCent 240480 30000 false = 240480 := by decide

end AustrianLawLean.FLAG.Waisen
