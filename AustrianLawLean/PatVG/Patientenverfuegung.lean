/-!
# Patientenverfügung: verbindlich oder nur beachtlich (§§ 2 bis 11 PatVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Patientenverfügungs-Gesetz
(Gesetzesnummer 20004723): § 2 (`NOR40211860`), § 3 (`NOR40205085`), § 4 (`NOR40077276`), § 5
(`NOR40205086`), § 6 (`NOR40211861`), § 7 (`NOR40211862`), § 8 (`NOR40211863`), § 9
(`NOR40211864`), § 10 (`NOR40077282`), § 11 (`NOR40077283`).

Zitate:
* **§ 2 Abs 1 PatVG:** „Eine Patientenverfügung im Sinn dieses Bundesgesetzes ist eine Willenserklärung,
  mit der ein Patient eine medizinische Behandlung ablehnt und die dann wirksam werden soll, wenn er im
  Zeitpunkt der Behandlung nicht entscheidungsfähig ist.“
* **§ 3 PatVG:** „Eine Patientenverfügung kann nur höchstpersönlich errichtet werden. Der Patient muss
  bei Errichtung einer Patientenverfügung entscheidungsfähig sein.“
* **§ 4 PatVG:** „In einer verbindlichen Patientenverfügung müssen die medizinischen Behandlungen, die
  Gegenstand der Ablehnung sind, konkret beschrieben sein oder eindeutig aus dem Gesamtzusammenhang der
  Verfügung hervorgehen. Aus der Patientenverfügung muss zudem hervorgehen, dass der Patient die Folgen
  der Patientenverfügung zutreffend einschätzt.“
* **§ 5 Satz 1 PatVG:** „Der Errichtung einer verbindlichen Patientenverfügung muss eine umfassende
  ärztliche Aufklärung einschließlich einer Information über Wesen und Folgen der Patientenverfügung für
  die medizinische Behandlung vorangehen.“
* **§ 6 Abs 1 PatVG:** „Eine Patientenverfügung ist verbindlich, wenn sie schriftlich unter Angabe des
  Datums 1. vor einem Rechtsanwalt oder 2. vor einem Notar oder 3. vor einem rechtskundigen Mitarbeiter
  der Patientenvertretungen (§ 11e des Krankenanstalten- und Kuranstaltengesetzes, BGBl. Nr. 1/1957) oder
  4. nach Maßgabe technischer und personeller Möglichkeiten vor einem rechtskundigen Mitarbeiter eines
  Erwachsenenschutzvereins errichtet worden ist und der Patient über die Folgen einer verbindlichen
  Patientenverfügung sowie die Möglichkeit des jederzeitigen Widerrufs belehrt worden ist.“
* **§ 7 Abs 1 PatVG:** „Eine verbindliche Patientenverfügung verliert nach Ablauf von acht Jahren ab der
  Errichtung ihre Verbindlichkeit, sofern der Patient nicht eine kürzere Frist bestimmt hat. Sie kann
  nach entsprechender ärztlicher Aufklärung gemäß § 5 erneuert werden, wodurch die Frist von acht Jahren
  oder eine vom Patienten kürzer bestimmte Frist neu zu laufen beginnt.“ Abs 5: „Eine Patientenverfügung
  verliert nicht ihre Verbindlichkeit, solange sie der Patient mangels Entscheidungsfähigkeit nicht
  erneuern kann.“
* **§ 8 PatVG:** „Eine Patientenverfügung, die nicht alle Voraussetzungen der §§ 4 bis 7 erfüllt, ist
  dennoch der Ermittlung des Patientenwillens zu Grunde zu legen.“
* **§ 9 PatVG** (Auszug): „Eine Patientenverfügung gemäß § 8 ist bei der Ermittlung des
  Patientenwillens umso mehr zu berücksichtigen, je mehr sie die Voraussetzungen einer verbindlichen
  Patientenverfügung erfüllt.“
* **§ 10 PatVG:** „(1) Eine Patientenverfügung ist unwirksam, wenn 1. sie nicht frei und ernstlich
  erklärt oder durch Irrtum, List, Täuschung oder physischen oder psychischen Zwang veranlasst wurde, 2.
  ihr Inhalt strafrechtlich nicht zulässig ist oder 3. der Stand der medizinischen Wissenschaft sich im
  Hinblick auf den Inhalt der Patientenverfügung seit ihrer Errichtung wesentlich geändert hat. (2) Eine
  Patientenverfügung verliert ihre Wirksamkeit, wenn sie der Patient selbst widerruft oder zu erkennen
  gibt, dass sie nicht mehr wirksam sein soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PatVG §6" --gericht Justiz` (1 Treffer).
* **OGH RS0128219** (9Ob68/11g, `ECLI:AT:OGH0002:2012:RS0128219`): zitiert PatVG § 6 Abs 1 (und ABGB
  § 886); der Rechtssatz wurde nicht im Wortlaut ausgewertet und trägt hier nichts bei.

## Befunde

* **Ohne ärztliche Aufklärung nie verbindlich (`ohne_aufklaerung_nie_verbindlich`):** Eine
  Patientenverfügung, die beim Notar errichtet wurde, aber ohne die dokumentierte ärztliche Aufklärung
  nach § 5, ist nicht verbindlich. Sie wird nach § 8 trotzdem der Ermittlung des Patientenwillens zu
  Grunde gelegt (`beachtlich`), solange sie nicht nach § 10 unwirksam ist.
* **Acht Jahre (`verfristet_nur_beachtlich`):** Nach Ablauf der Frist (96 Monate, oder die kürzere,
  die der Patient bestimmt hat) ist die sonst vollständige Verfügung nicht mehr verbindlich, aber noch
  beachtlich. Wer die Entscheidungsfähigkeit innerhalb der Frist verliert und deshalb nicht erneuern kann,
  behält die Verbindlichkeit (`bleibt_ohne_erneuerungsmoeglichkeit_verbindlich`, § 7 Abs 5). Wer sie erst
  nach Ablauf der Frist verliert, hat nur noch eine beachtliche Verfügung
  (`verlust_nach_fristablauf_nur_beachtlich`): Die Erläuterungen zur Regierungsvorlage (1299 der Beilagen
  XXII. GP, zu § 7) nehmen vom Erneuerungserfordernis die Fälle aus, „in denen der Patient nach Errichtung
  der Patientenverfügung innerhalb der Gültigkeitsdauer die Einsichts- Urteils- oder Äußerungsfähigkeit
  verliert und deshalb eine zeitgerechte Erneuerung nicht stattfinden kann“ (damals Abs 3, der heutige
  Abs 5; die Frist betrug damals fünf Jahre). Das ist Materialie, keine Rechtsprechung; Rechtsprechung
  fand sich nicht.
* **Zeit macht nie verbindlicher (`verbindlich_frueher_auch`):** Ist die Verfügung nach `m` Monaten
  verbindlich, ist sie es auch nach weniger Monaten; die Erneuerung setzt die Zählung neu an (Parameter
  `monate` ist die Zeit seit Errichtung oder letzter Erneuerung).
* **Widerruf und Unwirksamkeit gehen vor (`widerruf_geht_vor`):** Eine widerrufene oder nach § 10 Abs 1
  unwirksame Verfügung ist weder verbindlich noch beachtlich.
* **Je mehr Voraussetzungen, desto mehr Gewicht (`gewicht_monoton`):** Im Zählmaß des Modells senkt jede
  zusätzlich erfüllte Voraussetzung das Gewicht nie (§ 9); es steigt sogar immer um genau 1.

**Annahmen:** Zeiten sind ganze Monate; „nach Ablauf von acht Jahren“ heißt „mindestens 96 Monate“. Eine
vom Patienten bestimmte Frist gilt nur, wenn sie kürzer als acht Jahre ist (Minimum).

## Nicht modelliert

* Der Inhalt im Einzelnen: ob eine Behandlung „konkret beschrieben“ ist oder „eindeutig aus dem
  Gesamtzusammenhang“ hervorgeht, ob der Patient die Folgen „zutreffend einschätzt“, ob er frei und
  ernstlich gehandelt hat, ob sich die medizinische Wissenschaft „wesentlich“ geändert hat (§ 10 Abs 1
  Z 3): alles Parameter.
* Die Erneuerung im Einzelnen (§ 7 Abs 2 bis 4), die Registrierung und ELGA (§ 6 Abs 2, §§ 14 ff),
  sonstige Inhalte (§ 11), Notfälle und die Reichweite der Ablehnung im konkreten Behandlungsfall
  (§ 12), das Zeugnis des Arztes über den Wegfall der Entscheidungsfähigkeit, die Gewichtung nach § 9
  jenseits eines Zählmaßes (die Z 5 und 6 über Zeit und Häufigkeit der Erneuerung fehlen im Gewicht).
* Der Vorrang einer verbindlichen Patientenverfügung gegenüber dem Vertreter steht in § 253 Abs 4 ABGB
  (siehe `ABGB.ErwachsenenschutzBehandlung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PatVG.Patientenverfuegung

/-- Eine Patientenverfügung mit den Merkmalen, auf die es ankommt. Wertungen (konkret, zutreffend
    eingeschätzt, ernstlich, wesentlich geändert) sind Parameter. -/
structure Verfuegung where
  /-- § 3 Satz 2: Der Patient war bei der Errichtung entscheidungsfähig. -/
  entscheidungsfaehigBeiErrichtung : Bool := true
  /-- § 3 Satz 1: Höchstpersönlich errichtet. -/
  hoechstpersoenlich : Bool := true
  /-- § 4 Satz 1: Die abgelehnten Behandlungen sind konkret beschrieben oder gehen eindeutig aus dem
      Gesamtzusammenhang hervor. -/
  konkretOderEindeutig : Bool := false
  /-- § 4 Satz 2: Es geht hervor, dass der Patient die Folgen zutreffend einschätzt. -/
  folgenZutreffendEingeschaetzt : Bool := false
  /-- § 5: Eine umfassende ärztliche Aufklärung ist vorangegangen und vom Arzt dokumentiert. -/
  aufklaerungDokumentiert : Bool := false
  /-- § 6 Abs 1: Schriftlich unter Angabe des Datums. -/
  schriftlichMitDatum : Bool := false
  /-- § 6 Abs 1 Z 1 bis 4: Errichtet vor Rechtsanwalt, Notar, rechtskundigem Mitarbeiter der
      Patientenvertretungen oder (nach Maßgabe der Möglichkeiten) eines Erwachsenenschutzvereins. -/
  vorBerufsperson : Bool := false
  /-- § 6 Abs 1: Der Patient ist über die Folgen und die Möglichkeit des Widerrufs belehrt worden. -/
  belehrt : Bool := false
  /-- § 6 Abs 2: Die Belehrung ist in der Verfügung dokumentiert. -/
  belehrungDokumentiert : Bool := false
  /-- § 7 Abs 1: Vom Patienten bestimmte kürzere Frist in Monaten, wenn es sie gibt. -/
  kuerzereFristMonate : Option Nat := none
  /-- § 7 Abs 5: Monat, gezählt seit der Errichtung oder letzten Erneuerung, in dem der Patient die
      Entscheidungsfähigkeit verloren hat und deshalb nicht mehr erneuern kann; `none`: nicht verloren. -/
  verlustMonat : Option Nat := none
  /-- § 10 Abs 1 Z 1: Nicht frei und ernstlich erklärt oder durch Irrtum, List, Täuschung oder Zwang
      veranlasst. -/
  nichtFreiOderErnstlich : Bool := false
  /-- § 10 Abs 1 Z 2: Der Inhalt ist strafrechtlich nicht zulässig. -/
  inhaltStrafrechtlichUnzulaessig : Bool := false
  /-- § 10 Abs 1 Z 3: Die medizinische Wissenschaft hat sich im Hinblick auf den Inhalt seit der
      Errichtung wesentlich geändert. -/
  wissenschaftWesentlichGeaendert : Bool := false
  /-- § 10 Abs 2: Der Patient hat widerrufen oder zu erkennen gegeben, dass sie nicht mehr wirksam sein
      soll. -/
  widerrufen : Bool := false
  deriving DecidableEq, Repr

/-- Der Status einer Patientenverfügung. -/
inductive Status where
  /-- Keine Patientenverfügung im Sinn des Gesetzes (§ 3: nicht höchstpersönlich oder Patient bei der
      Errichtung nicht entscheidungsfähig). -/
  | keinePatientenverfuegung
  /-- Unwirksam (§ 10). -/
  | unwirksam
  /-- Verbindlich (§§ 4 bis 7). -/
  | verbindlich
  /-- Nicht verbindlich, aber der Ermittlung des Patientenwillens zu Grunde zu legen (§ 8, § 9). -/
  | beachtlich
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Die Frist in Monaten: acht Jahre oder die kürzere, vom Patienten bestimmte. -/
def Verfuegung.fristMonate (v : Verfuegung) : Nat :=
  match v.kuerzereFristMonate with
  | none => 96
  | some k => min 96 k

/-- § 10: Die Verfügung ist unwirksam, widerrufen oder durch Wissenschaftsänderung überholt
    (Abs 1 Z 1 bis 3, Abs 2). Der Zeitablauf macht nach § 7 nur unverbindlich (`fristOk`), nicht
    unwirksam. -/
def Verfuegung.unwirksam (v : Verfuegung) : Bool :=
  v.nichtFreiOderErnstlich || v.inhaltStrafrechtlichUnzulaessig || v.wissenschaftWesentlichGeaendert
    || v.widerrufen

/-- § 4: Der Inhalt genügt (konkret oder eindeutig, Folgen zutreffend eingeschätzt). -/
def Verfuegung.inhaltOk (v : Verfuegung) : Bool :=
  v.konkretOderEindeutig && v.folgenZutreffendEingeschaetzt

/-- § 6 Abs 1 und 2: Die Form ist gewahrt (schriftlich mit Datum, vor einer der genannten Personen,
    belehrt, Belehrung dokumentiert). -/
def Verfuegung.formOk (v : Verfuegung) : Bool :=
  v.schriftlichMitDatum && v.vorBerufsperson && v.belehrt && v.belehrungDokumentiert

/-- § 7 Abs 1 und 5: Die Verbindlichkeit besteht noch. `monate` ist die Zeit seit der Errichtung oder
    der letzten Erneuerung. Sie besteht innerhalb der Frist, und danach nur, wenn der Patient die
    Entscheidungsfähigkeit innerhalb der Frist verloren hat (`verlustMonat < fristMonate`) und deshalb nicht
    erneuern kann (§ 7 Abs 5; ErläutRV 1299 BlgNR 22. GP, zu § 7: „zeitgerechte Erneuerung“). -/
def Verfuegung.fristOk (v : Verfuegung) (monate : Nat) : Bool :=
  decide (monate < v.fristMonate) ||
    (match v.verlustMonat with
     | some x => decide (x < v.fristMonate)
     | none => false)

/-- Status nach §§ 3 bis 10: zuerst § 3 (sonst keine Patientenverfügung), dann § 10 (unwirksam),
    dann verbindlich, wenn alle Voraussetzungen der §§ 4 bis 7 vorliegen, sonst beachtlich nach § 8. -/
def status (v : Verfuegung) (monate : Nat) : Status :=
  if !(v.entscheidungsfaehigBeiErrichtung && v.hoechstpersoenlich) then .keinePatientenverfuegung
  else if v.unwirksam then .unwirksam
  else if v.inhaltOk && v.aufklaerungDokumentiert && v.formOk && v.fristOk monate then .verbindlich
  else .beachtlich

/-- Befund (§ 5, § 8): Ohne dokumentierte ärztliche Aufklärung ist keine Patientenverfügung
    verbindlich. -/
theorem ohne_aufklaerung_nie_verbindlich (v : Verfuegung) (m : Nat)
    (h : v.aufklaerungDokumentiert = false) : status v m ≠ .verbindlich := by
  unfold status
  split
  · simp
  · split
    · simp
    · split
      · simp_all
      · simp

/-- Eine vollständige, frische Verfügung: alle Voraussetzungen der §§ 4 bis 6 erfüllt. -/
def vollstaendig : Verfuegung :=
  { konkretOderEindeutig := true, folgenZutreffendEingeschaetzt := true, aufklaerungDokumentiert := true,
    schriftlichMitDatum := true, vorBerufsperson := true, belehrt := true,
    belehrungDokumentiert := true }

/-- Befund (§ 7 Abs 1, § 8): Eine sonst vollständige Verfügung ist nach Ablauf der Frist nicht mehr
    verbindlich, aber noch beachtlich, wenn der Patient noch erneuern konnte, also die Entscheidungsfähigkeit
    gar nicht oder erst nach Ablauf der Frist verloren hat (`hn`). -/
theorem verfristet_nur_beachtlich (v : Verfuegung) (m : Nat)
    (hi : v.inhaltOk = true) (ha : v.aufklaerungDokumentiert = true) (hf : v.formOk = true)
    (he : v.entscheidungsfaehigBeiErrichtung = true) (hh : v.hoechstpersoenlich = true)
    (hu : v.unwirksam = false) (hn : ∀ x, v.verlustMonat = some x → v.fristMonate ≤ x)
    (hm : v.fristMonate ≤ m) :
    status v m = .beachtlich := by
  have : v.fristOk m = false := by
    unfold Verfuegung.fristOk
    cases h : v.verlustMonat with
    | none => simp; omega
    | some x => have := hn x h; simp; omega
  simp [status, he, hh, hu, hi, ha, hf, this]

/-- Befund (§ 7 Abs 5): Wer innerhalb der Frist (vor dem 96. Monat) die Entscheidungsfähigkeit verliert und
    deshalb nicht erneuern kann, behält die Verbindlichkeit, auch nach Ablauf der Frist. -/
theorem bleibt_ohne_erneuerungsmoeglichkeit_verbindlich (m x : Nat) (hx : x < 96) :
    status { vollstaendig with verlustMonat := some x } m = .verbindlich := by
  simp [status, vollstaendig, Verfuegung.unwirksam, Verfuegung.inhaltOk, Verfuegung.formOk,
    Verfuegung.fristOk, Verfuegung.fristMonate, hx]

/-- Befund (§ 7 Abs 5): Verliert der Patient die Entscheidungsfähigkeit erst nach Ablauf der Frist, lebt die
    Verbindlichkeit nicht wieder auf: Die sonst vollständige Verfügung ist nur noch beachtlich
    (Erläuterungen zur Regierungsvorlage 1299 der Beilagen XXII. GP, zu § 7: nur wenn die zeitgerechte
    Erneuerung nicht stattfinden kann). -/
theorem verlust_nach_fristablauf_nur_beachtlich (m x : Nat) (hx : 96 ≤ x) (hm : 96 ≤ m) :
    status { vollstaendig with verlustMonat := some x } m = .beachtlich := by
  exact verfristet_nur_beachtlich _ m rfl rfl rfl rfl rfl rfl
    (by intro y hy; cases hy; exact hx) hm

/-- Befund (§ 7 Abs 1): Ist die Verfügung nach `m` Monaten verbindlich, ist sie es auch nach weniger
    Monaten. -/
theorem verbindlich_frueher_auch (v : Verfuegung) (m m' : Nat) (h : m' ≤ m)
    (hv : status v m = .verbindlich) : status v m' = .verbindlich := by
  have key : v.fristOk m = true → v.fristOk m' = true := by
    simp only [Verfuegung.fristOk, Bool.or_eq_true, decide_eq_true_eq]
    intro hx
    rcases hx with hx | hx
    · exact Or.inl (by omega)
    · exact Or.inr hx
  unfold status at hv ⊢
  split at hv
  · simp at hv
  · split at hv
    · simp at hv
    · split at hv
      · rename_i h1 h2 h3
        simp only [h1, h2]
        simp only [Bool.and_eq_true] at h3
        simp [h3.1.1.1, h3.1.1.2, h3.1.2, key h3.2]
      · simp at hv

/-- Befund (§ 10): Eine widerrufene Verfügung ist unwirksam (sofern sie überhaupt eine
    Patientenverfügung ist), also weder verbindlich noch beachtlich. -/
theorem widerruf_geht_vor (v : Verfuegung) (m : Nat) (he : v.entscheidungsfaehigBeiErrichtung = true)
    (hh : v.hoechstpersoenlich = true) (hw : v.widerrufen = true) : status v m = .unwirksam := by
  simp [status, he, hh, Verfuegung.unwirksam, hw]

/-- § 9: Zählmaß für das Gewicht einer nicht verbindlichen Verfügung: wie viele der Voraussetzungen
    Z 1 (Folgen eingeschätzt), Z 2 (konkret), Z 3 (Aufklärung) und Z 4 (Form) erfüllt sind. Das
    Gesetz sagt nur „umso mehr, je mehr“; die Zählung ist eine Vereinfachung. -/
def gewichtZ (folgen konkret aufklaerung form : Bool) : Nat :=
  folgen.toNat + konkret.toNat + aufklaerung.toNat + form.toNat

/-- Das Gewicht einer Verfügung bei der Ermittlung des Patientenwillens. -/
def Verfuegung.gewicht (v : Verfuegung) : Nat :=
  gewichtZ v.folgenZutreffendEingeschaetzt v.konkretOderEindeutig v.aufklaerungDokumentiert v.formOk

set_option synthInstance.maxSize 1024 in
/-- Befund (§ 9): Je mehr Voraussetzungen erfüllt sind, desto höher das Gewicht (nie niedriger). -/
theorem gewicht_monoton : ∀ a b c d a' b' c' d' : Bool,
    (a = true → a' = true) → (b = true → b' = true) → (c = true → c' = true) →
    (d = true → d' = true) → gewichtZ a b c d ≤ gewichtZ a' b' c' d' := by
  decide

/-- Beispiele für alle Ausgänge: vollständig und frisch verbindlich; nach 8 Jahren beachtlich; ohne
    Aufklärung beachtlich; widerrufen unwirksam; nicht höchstpersönlich keine Patientenverfügung;
    kürzere Frist (36 Monate) greift früher; Gewicht steigt mit den Voraussetzungen. -/
example :
    status vollstaendig 0 = .verbindlich ∧
    status vollstaendig 95 = .verbindlich ∧
    status vollstaendig 96 = .beachtlich ∧
    status { vollstaendig with kuerzereFristMonate := some 36 } 36 = .beachtlich ∧
    status { vollstaendig with kuerzereFristMonate := some 120 } 95 = .verbindlich ∧
    status { vollstaendig with kuerzereFristMonate := some 120 } 96 = .beachtlich ∧
    status { vollstaendig with aufklaerungDokumentiert := false } 1 = .beachtlich ∧
    status { vollstaendig with widerrufen := true } 1 = .unwirksam ∧
    status { vollstaendig with nichtFreiOderErnstlich := true } 1 = .unwirksam ∧
    status { vollstaendig with hoechstpersoenlich := false } 1 = .keinePatientenverfuegung ∧
    status { vollstaendig with entscheidungsfaehigBeiErrichtung := false } 1
      = .keinePatientenverfuegung ∧
    status { vollstaendig with verlustMonat := some 50 } 200 = .verbindlich ∧
    status { vollstaendig with verlustMonat := some 100 } 200 = .beachtlich ∧
    ({} : Verfuegung).gewicht = 0 ∧ vollstaendig.gewicht = 4 := by
  decide

end AustrianLawLean.PatVG.Patientenverfuegung
