import AustrianLawLean.Grundlagen.Fristende

/-!
# Fernabsatz und Auswärtsgeschäfte: bis wann ist der Rücktritt möglich (§§ 11 bis 13 FAGG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. FAGG (Gesetzesnummer `20008847`): § 11 (`NOR40162337`),
§ 12 (`NOR40162338`), § 13 (`NOR40162339`), § 20 (`NOR40279262`).

Zitate:
* **§ 11 Abs 1 FAGG:** „Der Verbraucher kann von einem Fernabsatzvertrag oder einem außerhalb von Geschäftsräumen geschlossenen Vertrag
  binnen 14 Tagen ohne Angabe von Gründen zurücktreten.“
* **§ 11 Abs 2 FAGG:** „Die Frist zum Rücktritt beginnt 1. bei Dienstleistungsverträgen mit dem Tag des Vertragsabschlusses, 2. bei
  Kaufverträgen und sonstigen auf den entgeltlichen Erwerb einer Ware gerichteten Verträgen a) mit dem Tag, an dem der Verbraucher oder ein
  vom Verbraucher benannter, nicht als Beförderer tätiger Dritter den Besitz an der Ware erlangt“.
  Regelmäßige Lieferungen: ab der zuerst gelieferten Ware (Z 2 lit d).
* **§ 11 Abs 2 Z 3 FAGG:** „bei einem Vertrag, der die nicht in einem begrenzten Volumen oder in einer bestimmten Menge angebotene
  Lieferung von Wasser, Gas oder Strom, die Lieferung von Fernwärme oder die Lieferung von nicht auf einem körperlichen Datenträger
  gespeicherten digitalen Inhalten zum Gegenstand hat, mit dem Tag des Vertragsabschlusses.“
* **§ 12 Abs 1 FAGG:** „Ist der Unternehmer seiner Informationspflicht nach § 4 Abs. 1 Z 8 nicht nachgekommen, so verlängert sich die in
  § 11 vorgesehene Rücktrittsfrist um zwölf Monate.“
* **§ 12 Abs 2 FAGG:** „Holt der Unternehmer die Informationserteilung innerhalb von zwölf Monaten ab dem gemäß § 11 Abs. 2 für den
  Fristbeginn maßgeblichen Tag nach, so endet die Rücktrittsfrist 14 Tage nach dem Zeitpunkt, zu dem der Verbraucher diese Information
  erhält.“
* **§ 13 Abs 1 FAGG:** „Die Rücktrittsfrist ist gewahrt, wenn die Rücktrittserklärung innerhalb der Frist abgesendet wird.“

* **§ 20 Abs 2 FAGG:** „Im Übrigen tritt dieses Bundesgesetz mit 13. Juni 2014 in Kraft und ist auf Fern- und Auswärtsgeschäfte
  anzuwenden, die ab diesem Zeitpunkt geschlossen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen am 25. Dezember 2026 (RIS Justiz; CELLAR).

* **OGH RS0133171** (`ECLI:AT:OGH0002:2020:RS0133171`): »§ 11 Abs 1 FAGG, der auf Art 9 Abs 1 der Verbraucherrechte-RL basiert, und § 12
  Abs 1 FAGG sind als unionsrechtskonform anzusehen.«
* **OGH RS0134625** (`ECLI:AT:OGH0002:2023:RS0134625`): »Das Rücktrittsrecht nach § 11 Abs 1 FAGG steht dem Verbraucher nur beim erstmaligem
  Abschluss des Vertrages im Fernabsatz zu.« Zur automatischen Verlängerung nach Information; das Modul fragt nicht, ob ein Recht besteht.
* **OGH RS0135514** (`ECLI:AT:OGH0002:2025:RS0135514`): »Ausreichende vorvertragliche Kaufinformationen beseitigen das Rücktrittsrecht nach
  § 11 FAGG daher nicht.«
* **EuGH C-565/22** (CELEX `62022CJ0565`, Richtlinie 2011/83): Der Verbraucher hat das Widerrufsrecht bei einem Dienstleistungsvertrag mit
  anfänglich kostenlosem Zeitraum und automatischer Verlängerung »nur ein einziges Mal«, sofern er beim Abschluss klar, verständlich und
  ausdrücklich über die spätere Kostenpflicht informiert wird.

## Befunde

* **Befund:** Fehlt die Belehrung, haben Sie zwölf Monate länger Zeit (`ohne_belehrung_zwoelf_monate`).
* **Befund:** Fällt das Ende auf einen freien Tag, rückt es auf den nächsten Werktag; der 24. Dezember ist kein freier Tag
  (`heiligabend_bleibt`).

**Annahmen:** Zeiten sind ganze Tage; der Tag des Beginns zählt nicht mit (§ 902 Abs 1 ABGB). Die Verlängerung um zwölf Monate (§ 12 Abs 1)
wird in zwei Lesarten gerechnet (zuerst die 14 Tage, dann die Monate, und umgekehrt); weichen sie ab, ist das Ende offen. Holt der Unternehmer
die Information innerhalb von zwölf Monaten nach, endet die Frist 14 Tage nach ihrem Erhalt (auch wenn das vor den 14 Tagen ab Beginn läge,
was nur bei Erhalt vor dem Beginn möglich ist: dann gilt das spätere Ende). Ob ein Rücktrittsrecht besteht (§ 18 und die Ausnahmen), ist nicht
Teil dieses Moduls. Endet der Zeitraum von zwölf Monaten an einem freien Tag und wird die Information erst am nächsten Werktag erteilt, ist
offen, ob sie noch innerhalb der zwölf Monate liegt: Das Ende liegt zwischen beiden Rechnungen (wie `KSchG.RuecktrittFristende`). Für
Verträge vor dem 13. Juni 2014 rechnet das Modul nicht (`none`).

## Nicht modelliert

* Die Rücktrittsfunktion (§ 13a, `FAGG.OnlineRuecktritt`), die Folgen (§§ 14 bis 16).

Form der Erklärung, Muster-Widerrufsformular und Rücktritt über die Website (§ 13 Abs 1 Satz 1 und 2, Abs 2) stehen in `FAGG.Formgebote`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11 bis 13 FAGG: Ende der Rücktrittsfrist beim Online- und Haustürkauf | `heiligabend_bleibt`, `ohne_belehrung_zwoelf_monate`, `grenztage_belehrung`, `nachholung_am_freien_tag`, `vor_inkrafttreten_nicht_gerechnet`

namespace AustrianLawLean.FAGG.Ruecktrittsfrist

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (tagNr)

/-- § 11 Abs 2: Dienstleistung oder Versorgung (Beginn am Tag des Vertrags) oder Ware (Beginn mit dem Besitz; `none`: noch nicht erhalten). -/
inductive Gegenstand where
  /-- Dienstleistungsvertrag. -/
  | dienstleistung
  /-- Z 3: Wasser, Gas oder Strom ohne begrenzte Menge, Fernwärme oder digitale Inhalte ohne körperlichen Datenträger. -/
  | versorgungOderDigital
  /-- Warenkauf mit dem Tag der Besitzerlangung. -/
  | ware (besitz : Option Datum)
  deriving DecidableEq, Repr

/-- § 11 Abs 2: der Tag, mit dem die Frist beginnt. `none`: Die Ware ist noch nicht da, es läuft keine Frist.
    @key p11/abs2/satz1
    @key p11/abs2/z1
    @key p11/abs2/z3
    @key p11/abs2/z2/satz1
    @key p11/abs2/z2/lita -/
def beginn (vertrag : Datum) : Gegenstand → Option Datum
  | .dienstleistung | .versorgungOderDigital => some vertrag
  | .ware b => b

/-- § 11 Abs 2 Z 2: Wie die Ware geliefert wird. Die Tage sind die des Besitzerwerbs durch den Verbraucher oder einen benannten Dritten, der nicht Beförderer ist (`none`: noch nicht erhalten). -/
inductive Lieferung where
  /-- lit a: eine Ware. -/
  | einzeln (besitz : Option Datum)
  /-- lit b: mehrere Waren einer einheitlichen Bestellung, getrennt geliefert. -/
  | getrennteWaren (besitz : List (Option Datum))
  /-- lit c: eine Ware in mehreren Teilsendungen. -/
  | teilsendungen (besitz : List (Option Datum))
  /-- lit d: regelmäßige Lieferung über einen Zeitraum; es zählt die zuerst gelieferte. -/
  | regelmaessig (ersteWare : Option Datum)
  deriving DecidableEq, Repr

/-- Der letzte der Besitztage; `none`, wenn die Liste leer ist oder eine Lieferung noch fehlt. -/
def letzter : List (Option Datum) → Option Datum
  | [] => none
  | [d] => d
  | d :: rest =>
    match d, letzter rest with
    | some a, some b => some (if a.toTag ≤ b.toTag then b else a)
    | _, _ => none

/-- § 11 Abs 2 Z 2 lit a bis d: Der Besitztag, mit dem die Frist beginnt.
    * @key 20008847/p11/abs2/z2/litb
    * @key 20008847/p11/abs2/z2/litc
    * @key 20008847/p11/abs2/z2/litd -/
def besitzTag : Lieferung → Option Datum
  | .einzeln d => d
  | .getrennteWaren l | .teilsendungen l => letzter l
  | .regelmaessig d => d

/-- § 11 Abs 2 Z 2: Bei getrennten Waren und Teilsendungen zählt die letzte, beim Liefer-Abo die erste; fehlt eine Lieferung, läuft noch keine Frist. -/
theorem fagg_besitz_je_lieferart :
    besitzTag (.einzeln (some ⟨2027, 3, 1⟩)) = some ⟨2027, 3, 1⟩ ∧
    besitzTag (.getrennteWaren [some ⟨2027, 3, 1⟩, some ⟨2027, 3, 9⟩, some ⟨2027, 3, 4⟩]) = some ⟨2027, 3, 9⟩ ∧
    besitzTag (.teilsendungen [some ⟨2027, 3, 9⟩, some ⟨2027, 3, 1⟩]) = some ⟨2027, 3, 9⟩ ∧
    besitzTag (.teilsendungen [some ⟨2027, 3, 9⟩, none]) = none ∧ besitzTag (.getrennteWaren [none, some ⟨2027, 3, 1⟩]) = none ∧
    besitzTag (.getrennteWaren []) = none ∧ besitzTag (.regelmaessig (some ⟨2027, 3, 1⟩)) = some ⟨2027, 3, 1⟩ ∧ besitzTag (.regelmaessig none) = none := by
  decide

/-- § 12: Wann hat der Verbraucher die Belehrung über das Rücktrittsrecht erhalten? -/
inductive Information where
  /-- Rechtzeitig (§ 4 Abs 1 Z 8 erfüllt). -/
  | rechtzeitig
  /-- Nachgeholt am Tag `tag`. -/
  | nachgeholt (tag : Datum)
  /-- Nie. -/
  | nie
  deriving DecidableEq, Repr

/-- § 12 Abs 1: das rechnerische Ende ohne Belehrung, in den beiden Lesarten (14 Tage, dann zwölf Monate; zwölf Monate, dann 14 Tage). -/
def langesEnde (b : Datum) : Nat × Nat :=
  ((Datum.plusMonate (Datum.ofTag (b.toTag + 14)) 12).toTag, (Datum.plusMonate b 12).toTag + 14)

/-- § 11 Abs 1, § 12: die rechnerischen letzten Tage der Frist (frühester und spätester).
    @key p11/abs1
    @key p12/abs1
    @key p12/abs2 -/
def rechnerisch (b : Datum) : Information → Nat × Nat
  | .rechtzeitig => (b.toTag + 14, b.toTag + 14)
  | .nachgeholt u =>
    if u.toTag ≤ (Datum.plusMonate b 12).toTag then (max (u.toTag + 14) (b.toTag + 14), max (u.toTag + 14) (b.toTag + 14))
    else (min (langesEnde b).1 (langesEnde b).2, max (langesEnde b).1 (langesEnde b).2)
  | .nie => (min (langesEnde b).1 (langesEnde b).2, max (langesEnde b).1 (langesEnde b).2)

/-- § 20 Abs 2: Gilt das Gesetz für den am `vertrag` geschlossenen Vertrag? -/
def anwendbar (vertrag : Datum) : Bool := Datum.le ⟨2014, 6, 13⟩ vertrag

/-- Das Ende ab dem Fristbeginn `b`, freie Tage nach der Regel `r`. Kommt die Information nach dem rechnerischen Ende der zwölf Monate, aber
    noch bis zu dem nach `r` verschobenen Tag, so reicht das Ende auch bis 14 Tage nach ihrem Erhalt (offen). -/
def endeAb (k : Fristkalender) (b : Datum) (i : Information) (r : Regel := Regel.zivilrecht) : Ende :=
  let e := Ende.aus (r.ende k (rechnerisch b i).1).frueh (r.ende k (rechnerisch b i).2).spaet
  match i with
  | .nachgeholt u =>
    if (Datum.plusMonate b 12).toTag < u.toTag ∧ u.toTag ≤ (r.ende k (Datum.plusMonate b 12).toTag).spaet then
      Ende.aus e.frueh (max e.spaet (r.ende k (u.toTag + 14)).spaet)
    else e
  | _ => e

/-- Das Ende der Rücktrittsfrist: freie Tage rücken nach der Regel `r` (Voreinstellung Art 5 EuFrÜb). `none`: Es läuft noch keine Frist, oder
    der Vertrag ist älter als das Gesetz (`anwendbar`). -/
def fristende (k : Fristkalender) (vertrag : Datum) (g : Gegenstand) (i : Information) (r : Regel := Regel.zivilrecht) : Option Ende :=
  if anwendbar vertrag then (beginn vertrag g).map fun b => endeAb k b i r else none

/-- § 13 Abs 1: Ist eine am Tag `absendung` abgesendete Erklärung rechtzeitig? `ja`, solange die Frist nicht läuft; `none` für Verträge vor
    dem 13. Juni 2014.
    @key p13/abs1/satz3 -/
def rechtzeitig (k : Fristkalender) (vertrag : Datum) (g : Gegenstand) (i : Information) (absendung : Datum) :
    Option Grundlagen.Wertung.Wertung :=
  if anwendbar vertrag then
    some (match fristende k vertrag g i with
      | none => .ja
      | some e => e.rechtzeitig absendung.toTag)
  else none

/-- Befund: Ohne Belehrung läuft die Frist zwölf Monate länger; Bestellung und Erhalt 2027: Ende am 1. Februar 2028 statt am 1. Februar 2027. -/
theorem ohne_belehrung_zwoelf_monate :
    fristende argKalender ⟨2027, 1, 18⟩ .dienstleistung .rechtzeitig = some (.am (tagNr 2027 2 1)) ∧
    fristende argKalender ⟨2027, 1, 18⟩ .dienstleistung .nie = some (.am (tagNr 2028 2 1)) := by decide +kernel

/-- Befund: Ein Ende am 24. Dezember 2026 (Donnerstag) bleibt, eines am 25. Dezember rückt auf den 28.; nachgeholte Information: 14 Tage ab
    Erhalt; ohne Ware keine Frist. -/
theorem heiligabend_bleibt :
    fristende argKalender ⟨2026, 12, 10⟩ .dienstleistung .rechtzeitig = some (.am (tagNr 2026 12 24)) ∧
    fristende argKalender ⟨2026, 12, 11⟩ .dienstleistung .rechtzeitig = some (.am (tagNr 2026 12 28)) ∧
    fristende argKalender ⟨2027, 3, 1⟩ (.ware (some ⟨2027, 3, 8⟩)) (.nachgeholt ⟨2027, 6, 1⟩) = some (.am (tagNr 2027 6 15)) ∧
    fristende argKalender ⟨2027, 3, 1⟩ (.ware none) .rechtzeitig = none ∧
    rechtzeitig argKalender ⟨2026, 12, 10⟩ .dienstleistung .rechtzeitig ⟨2026, 12, 25⟩ = some .nein := by decide +kernel

/-- § 12: Grenztage. Beginn 15. Februar 2027: Ohne Belehrung endet die Frist am 29. Februar oder am 1. März 2028, je nachdem, ob zuerst die 14
    Tage oder zuerst die zwölf Monate gezählt werden. Eine Nachholung am letzten Tag der zwölf Monate zählt noch, einen Tag später nicht mehr. Eine
    Belehrung vor dem Erhalt der Ware verkürzt nichts; ohne Ware ist jede Erklärung rechtzeitig. -/
theorem grenztage_belehrung :
    rechnerisch ⟨2027, 2, 15⟩ .nie = (tagNr 2028 2 29, tagNr 2028 3 1) ∧
    rechnerisch ⟨2027, 2, 15⟩ (.nachgeholt ⟨2028, 2, 15⟩) = (tagNr 2028 2 29, tagNr 2028 2 29) ∧
    rechnerisch ⟨2027, 2, 15⟩ (.nachgeholt ⟨2028, 2, 16⟩) = (tagNr 2028 2 29, tagNr 2028 3 1) ∧
    rechnerisch ⟨2027, 3, 8⟩ (.nachgeholt ⟨2027, 3, 1⟩) = (tagNr 2027 3 22, tagNr 2027 3 22) ∧
    rechtzeitig argKalender ⟨2027, 3, 1⟩ (.ware none) .rechtzeitig ⟨2027, 6, 1⟩ = some .ja := by decide +kernel

/-- § 12 Abs 2 am freien Tag: Die zwölf Monate ab dem 6. Jänner 2027 enden am Feiertag 6. Jänner 2028. Kommt die Information am
    Freitag, 7. Jänner, ist offen, ob die Frist am 20. oder am 21. Jänner endet; am Montag, 10. Jänner, endet sie am 20. Jänner. -/
theorem nachholung_am_freien_tag :
    fristende argKalender ⟨2027, 1, 6⟩ .dienstleistung (.nachgeholt ⟨2028, 1, 7⟩) = some (.offen (tagNr 2028 1 20) (tagNr 2028 1 21)) ∧
    fristende argKalender ⟨2027, 1, 6⟩ .dienstleistung (.nachgeholt ⟨2028, 1, 10⟩) = some (.am (tagNr 2028 1 20)) ∧
    fristende argKalender ⟨2027, 1, 6⟩ .dienstleistung (.nachgeholt ⟨2028, 1, 6⟩) = some (.am (tagNr 2028 1 20)) := by
  decide +kernel

/-- § 20 Abs 2: Ein Vertrag am 12. Juni 2014 wird nicht gerechnet, einer am 13. Juni 2014 schon. -/
theorem vor_inkrafttreten_nicht_gerechnet :
    fristende argKalender ⟨2014, 6, 12⟩ .dienstleistung .rechtzeitig = none ∧
    rechtzeitig argKalender ⟨2014, 6, 12⟩ .dienstleistung .rechtzeitig ⟨2014, 6, 13⟩ = none ∧
    (fristende argKalender ⟨2014, 6, 13⟩ .versorgungOderDigital .rechtzeitig).isSome = true := by decide +kernel

/-! Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): neu geprüft wurden `letzter` und `besitzTag`. Der Überlebende in `letzter` (`≤` zu `<`) ist gleichwertig: Bei gleichem Tag sind gültige Daten gleich. Die Überlebenden in `endeAb` betreffen Bestand und sind hier nicht bearbeitet. -/

end AustrianLawLean.FAGG.Ruecktrittsfrist
