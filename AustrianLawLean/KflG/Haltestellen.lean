import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kraftfahrlinien: Haltestellen (§§ 33 bis 35, § 38 Abs 2 KflG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Kraftfahrliniengesetz (KflG), Gesetzesnummer 20000098: § 33 (`NOR40259186`, ab 1. Jänner 2024),
§ 34 (`NOR40259187`, ab 1. Jänner 2024), § 35 (`NOR40259188`, ab 1. Jänner 2024), § 38 (`NOR40259190`, ab 1. Jänner 2024).

Zitate:
* **§ 33 Abs 1 KflG:** „Die Festsetzung sowie die Verlegung von Haltestellen wird über Antrag des Berechtigungsinhabers vom Landeshauptmann bzw. von der Landeshauptfrau auf Grund einer mit einem Lokalaugenschein verbundenen
  mündlichen Verhandlung insbesondere hinsichtlich der Sicherheit der Fahrgäste und der Verkehrssicherheit überprüft und bescheidmäßig genehmigt.“ „Die Durchführung einer mündlichen mit einem Lokalaugenschein verbundenen
  Verhandlung ist diesfalls nicht erforderlich.“
* **§ 33 Abs 1a KflG:** „Der Landeshauptmann bzw. die Landeshauptfrau kann bei Festsetzung einer Haltestelle auf ein Ermittlungsverfahren samt Durchführung einer mündlichen mit einem Lokalaugenschein verbundenen Verhandlung
  verzichten, wenn die Haltestelle schon vorher für den Kraftfahrlinienbetrieb eines Personenkraftverkehrsunternehmers genehmigt war.“
* **§ 33 Abs 1b Satz 1 KflG:** „Bei Erteilung einer neuen Kraftfahrlinienkonzession gemäß § 23 Abs. 3 müssen Haltestellen, welche bereits genehmigt waren und weiterhin bedient werden sollen, nicht neu vom Landeshauptmann bzw.
  von der Landeshauptfrau festgesetzt werden.“
* **§ 33 Abs 2 und 2a KflG:** „Über Antrag kann die Mitbenützung einer für eine bestehende Kraftfahrlinie bereits genehmigte Haltestelle durch weitere Kraftfahrlinien desselben oder eines anderen Berechtigungsinhabers genehmigt
  werden. Es darf diesfalls nur ein Haltestellenzeichen angebracht werden, dessen Erhaltungskosten zu gleichen Teilen zu tragen sind.“ „Soll eine Haltestelle von einer weiteren Kraftfahrlinie gemäß § 23 Abs. 3 mit demselben
  Besteller bedient werden, so bedarf es dazu keiner Genehmigung zur Mitbenützung der Haltestelle im Sinne des § 33 Abs. 2.“
* **§ 33 Abs 3 KflG:** „Befinden sich die Haltestellen mehrerer Linien oder Unternehmer in unmittelbarer Nähe voneinander, so sind sie, sofern nicht aus betrieblichen Gründen mehrere Haltestellenbereiche erforderlich sind, zu
  einer Haltestelle zusammenzufassen und mit nur einem Haltestellenzeichen kenntlich zu machen und jedenfalls einheitlich zu bezeichnen.“
* **§ 34 Abs 1 bis 4 KflG:** „Die Haltestellen sind durch ein von beiden Seiten les- und erkennbares Haltestellenzeichen sowie eine Haltestellenbezeichnung kenntlich zu machen.“ „Die zusätzlichen Hinweise dürfen nicht
  größer sein als die Haltestellenbezeichnung.“ „Die Haltestellenzeichen sind gut sichtbar quer zur Fahrtrichtung anzubringen. Die Entfernung des Haltestellenzeichens vom Rande der Fahrbahn hat mindestens 0,30 m, die
  Höhe des unteren Randes der Zeichen über dem Erdboden 2,40 m zu betragen.“ „Die Unternehmerin bzw. der Unternehmer hat nach Erlöschen der Berechtigung sowie an aufgelassenen Haltestellen die Haltestellenzeichen zu
  entfernen, oder sie bei vorübergehender Betriebseinstellung als ungültig zu kennzeichnen. Dies gilt nicht, wenn es zu einem Übergang der Haltestellengenehmigung im Sinne des § 33 Abs. 1b gekommen ist.“
* **§ 35 Abs 4 Satz 1 KflG:** „Spätestens ein Jahr nach Wiedererteilung der Konzession, Verlängerung der Konzessionsdauer oder Erneuerung einer Genehmigung sind alle Haltestellen der Kraftfahrlinie in einer diesem
  Bundesgesetz entsprechenden Weise zu erneuern und anzubringen.“
* **§ 38 Abs 2 KflG:** „Dem Taxigewerbe ist das Anwerben von Fahrgästen bei Haltestellen des Kraftfahrlinienverkehrs nicht gestattet, doch dürfen Anrufsammeltaxis diese Haltestellen außerhalb der täglichen Betriebszeiten der
  Kraftfahrlinien oder mit Billigung des Berechtigungsinhabers auch während der Betriebszeiten als Abfahrtsstellen benützen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die §§ 33 bis 35 gelten in dieser Fassung seit 1. Jänner 2024 (BGBl. I Nr. 203/2023). Die Funktionen nehmen den `stichtag` und geben für frühere Tage `none`: Die früheren Fassungen sind nicht modelliert.

## Rechtsprechung

* VwGH 18. 11. 2003, 2002/03/0157 (ECLI:AT:VWGH:2003:2002030157.X01), zur früheren Fassung des § 33 Abs 1: Weder die Vorläuferbestimmung noch eine andere Regelung eröffnet den Gemeinden ein rechtliches Interesse an der Festsetzung von Haltestellen; ihre Mitwirkung beschränkt sich auf die Teilnahme an der
  Verhandlung, auch bei einer Verkehrsfläche der Gemeinde (`gemeinde_ohne_rechtliches_interesse`). Die geltende Fassung lädt die Gemeinde weiterhin nur zur Verhandlung.
* VwGH 18. 11. 2003, 2002/03/0157 (ECLI:AT:VWGH:2003:2002030157.X02): Auflagen zur baulichen Ausgestaltung einer neu festgesetzten Haltestelle belasten nur den Berechtigungsinhaber.
* VwGH 20. 12. 2017, Ra 2016/03/0116 (ECLI:AT:VWGH:2017:RA2016030116.L02): Rufbusverkehr nach § 38 Abs 1a braucht eine Änderung der Konzession und ist nicht auf den öffentlichen Nahverkehr beschränkt (Abs 1a ist nicht modelliert).
* Für §§ 34 und 35 fand die Normsuche (`KflG 1999 §34`, `§35`; VwGH, 28. 12. 2026) keinen Rechtssatz. Die Normsuche erfasst nicht jede Entscheidung; Treffer der Wortsuche zu § 34 in Entscheidungstexten sind nicht gelesen.

## Annahmen (Lesart)

* **Höhe des Zeichens (§ 34 Abs 3):** „mindestens 0,30 m, die Höhe des unteren Randes … 2,40 m zu betragen“: Ob „mindestens“ auch für die Höhe gilt, sagt der Satzbau nicht sicher. Unter 2,40 m ist die Vorgabe verfehlt, genau 2,40 m
  erfüllt sie, darüber ist das Ergebnis offen (`Masspruefung.offen`).
* **Ein Jahr (§ 35 Abs 4):** Gerechnet ab dem Tag der Wiedererteilung wie ein Jahr nach § 902 Abs 2 ABGB; ob Art 5 EuFrÜb oder § 903 ABGB ein Ende am Wochenende oder Feiertag
  verschiebt, sagt der Text nicht: Zwischen rechnerischem und verschobenem Tag ist das Ergebnis `offen`.
* **„Nicht erforderlich“ (§ 33 Abs 1 letzter Satz):** Der Satz bezieht sich auf Überprüfung und Auflassung. Dass dort eine Verhandlung trotzdem stattfinden darf, ist damit nicht ausgeschlossen.

## Befunde

* **Verzicht auf die Verhandlung ist Ermessen (`verzicht_nur_bei_festsetzung`):** Der Landeshauptmann „kann“ verzichten, und nur bei der Festsetzung einer schon früher genehmigten Haltestelle; bei der Verlegung nicht.
* **Kein Abbau bei Übergang der Genehmigung (`uebergang_schuetzt_zeichen`):** Geht die Haltestellengenehmigung nach § 33 Abs 1b über, muss der bisherige Unternehmer die Zeichen weder entfernen noch kennzeichnen.
* **Anrufsammeltaxi nur außerhalb der Betriebszeiten oder mit Billigung (`ast_waehrend_betriebszeit_nur_mit_billigung`).**

## Nicht modelliert

* Die Ladung zur Verhandlung (§ 33 Abs 1 Satz 2), die Genehmigung der Mitbenützung selbst (Ermessen), die Verhandlung dazu („sachlich gerechtfertigt und erforderlich“).
* § 35 Abs 1 bis 3 (Übergangsfristen von zwei und zehn Jahren ab 1. Jänner 2000, abgelaufen) und die Meldungen nach § 35 Abs 1, 4 und 5.
* Die einheitliche Bezeichnung zusammengefasster Haltestellen (§ 33 Abs 3).
* Der Hinweis auf die Rufbusbedienung auf dem Zeichen (§ 38 Abs 1 Satz 3).
* § 34 Abs 2 Satz 1 (zulässige Zusatzangaben als Aufzählung); ob ein Zeichen „gut sichtbar“ ist, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33 bis 35 und 38 Abs 2 KflG (Genehmigung, Mitbenützung und Zusammenfassung von Haltestellen, Haltestellenzeichen, Abbau, Erneuerung, Taxi an Haltestellen) | `verzicht_nur_bei_festsetzung`, `uebergang_schuetzt_zeichen`, `ast_waehrend_betriebszeit_nur_mit_billigung`

namespace AustrianLawLean.KflG.Haltestellen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- §§ 33 bis 35 in der Fassung BGBl. I Nr. 203/2023 gelten ab dem 1. Jänner 2024. -/
def fassungAb : Datum := ⟨2024, 1, 1⟩

/-- Gilt die modellierte Fassung am Stichtag? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungAb stichtag

/-! ## Genehmigung (§ 33 Abs 1 und 1a) -/

/-- Was mit einer Haltestelle geschieht (§ 33 Abs 1). -/
inductive Vorgang where
  | festsetzung
  | verlegung
  | ueberpruefung
  | auflassung
  deriving DecidableEq, Repr

/-- Braucht der Vorgang eine mündliche Verhandlung mit Lokalaugenschein? -/
inductive Verhandlung where
  /-- Die Verhandlung ist Grundlage der Genehmigung. -/
  | erforderlich
  /-- Die Behörde kann darauf verzichten (§ 33 Abs 1a). -/
  | verzichtbar
  /-- § 33 Abs 1 letzter Satz: nicht erforderlich. -/
  | nichtErforderlich
  deriving DecidableEq, Repr

/-- § 33 Abs 1 und 1a KflG. `schonGenehmigt`: die Haltestelle war schon vorher für den Kraftfahrlinienbetrieb eines Unternehmers genehmigt. `none` vor der Fassung. -/
def verhandlung (stichtag : Datum) (v : Vorgang) (schonGenehmigt : Bool) : Option Verhandlung :=
  if !inFassung stichtag then none
  else match v with
    | .festsetzung => some (if schonGenehmigt then .verzichtbar else .erforderlich)
    | .verlegung => some .erforderlich
    | .ueberpruefung => some .nichtErforderlich
    | .auflassung => some .nichtErforderlich

/-- Verzichten kann die Behörde nur bei der Festsetzung einer schon früher genehmigten Haltestelle. -/
theorem verzicht_nur_bei_festsetzung (t : Datum) (v : Vorgang) (g : Bool) :
    verhandlung t v g = some .verzichtbar ↔ inFassung t = true ∧ v = .festsetzung ∧ g = true := by
  unfold verhandlung
  cases inFassung t <;> cases v <;> cases g <;> simp

/-- § 33 Abs 1b Satz 1 KflG: Muss eine Haltestelle bei einer neuen Konzession nach § 23 Abs 3 neu festgesetzt werden? Nur für die genannte Lage sagt der Satz „nicht“; sonst `none`. -/
def neuFestsetzungNoetig (stichtag : Datum) (konzessionNach23Abs3 schonGenehmigt weiterBedient : Bool) : Option Bool :=
  if !inFassung stichtag then none
  else if konzessionNach23Abs3 && schonGenehmigt && weiterBedient then some false else none

/-! ## Stellung der Gemeinde -/

/-- Ausgewiesen (gibt den Rechtssatz wieder). § 33 Abs 1 Satz 2 KflG, VwGH 2002/03/0157: Hat die Gemeinde ein rechtliches Interesse am Vorgang? Entschieden ist nur die Festsetzung; sonst `none`. -/
def rechtlichesInteresseDerGemeinde (v : Vorgang) : Option Bool :=
  match v with
  | .festsetzung => some false
  | _ => none

/-- **Rechtsprechungssatz, ausgewiesen** (entfaltet nur die Definition; VwGH 2002/03/0157, ECLI:AT:VWGH:2003:2002030157.X01, zur früheren Fassung): Die Ladung gibt der Gemeinde kein rechtliches Interesse an der Festsetzung; für die Auflassung ist damit nichts gesagt. -/
theorem gemeinde_ohne_rechtliches_interesse :
    rechtlichesInteresseDerGemeinde .festsetzung = some false ∧ rechtlichesInteresseDerGemeinde .auflassung = none := by decide

/-! ## Mitbenützung und Zusammenfassung (§ 33 Abs 2 bis 4) -/

/-- Braucht eine weitere Linie zur Mitbenützung eine Genehmigung? -/
inductive Mitbenuetzung where
  /-- § 33 Abs 2: nur mit Genehmigung auf Antrag. -/
  | genehmigungNoetig
  /-- § 33 Abs 2a: keine Genehmigung nötig. -/
  | genehmigungsfrei
  deriving DecidableEq, Repr

/-- § 33 Abs 2 und 2a KflG: Genehmigungsfrei ist nur eine weitere Linie nach § 23 Abs 3 mit demselben Besteller. -/
def mitbenuetzung (stichtag : Datum) (linieNach23Abs3 selberBesteller : Bool) : Option Mitbenuetzung :=
  if !inFassung stichtag then none
  else some (if linieNach23Abs3 && selberBesteller then .genehmigungsfrei else .genehmigungNoetig)

/-- § 33 Abs 2 Satz 2 KflG: Die Erhaltungskosten des einen Zeichens werden zu gleichen Teilen getragen; der Anteil je Träger in Cent als Bruch (eine Rundung nennt das Gesetz nicht). -/
def kostenanteil (erhaltungCent traeger : Nat) : Option Rat :=
  if traeger = 0 then none else some ((erhaltungCent : Rat) / (traeger : Rat))

/-- Die Anteile ergeben zusammen die ganzen Kosten. -/
theorem kostenanteile_summieren (c n : Nat) (a : Rat) (h : kostenanteil c n = some a) : (n : Rat) * a = (c : Rat) := by
  unfold kostenanteil at h
  split at h
  · contradiction
  · rename_i hn
    have hn' : (n : Rat) ≠ 0 := fun hc => hn (by exact_mod_cast hc)
    injection h with h
    subst h
    rw [Rat.div_def, Rat.mul_comm (c : Rat), ← Rat.mul_assoc, Rat.mul_inv_cancel _ hn', Rat.one_mul]

/-- § 33 Abs 3 KflG: Haltestellen in unmittelbarer Nähe sind zusammenzufassen, außer betriebliche Gründe verlangen mehrere Bereiche. -/
def zusammenzufassen (stichtag : Datum) (mehrereLinienOderUnternehmer : Bool) (unmittelbareNaehe betrieblichNoetig : Wertung) : Option Wertung :=
  if !inFassung stichtag then none
  else some (Wertung.und (Wertung.ofBool mehrereLinienOderUnternehmer) (Wertung.und unmittelbareNaehe betrieblichNoetig.nicht))

/-- § 33 Abs 4 KflG: Darf der Landeshauptmann eine Ausgestaltung vorschreiben? „Kann“, also eine Befugnis. Ausgenommen sind straßenbauliche Maßnahmen, Schneeräumung und Reinigung. -/
def ausgestaltungVorschreibbar (stichtag : Datum) (besondersWichtigeGruende wirtschaftlichZumutbar : Wertung) (bauSchneeOderReinigung : Bool) : Option Wertung :=
  if !inFassung stichtag then none
  else some (Wertung.und (Wertung.ofBool (!bauSchneeOderReinigung)) (Wertung.und besondersWichtigeGruende wirtschaftlichZumutbar))

/-! ## Das Haltestellenzeichen (§ 34 Abs 1 bis 3) -/

/-- Die Angaben zum Zeichen. Größen in Millimetern, Abstände und Höhe in Zentimetern. -/
structure Zeichen where
  vonBeidenSeitenErkennbar : Bool
  mitBezeichnung : Bool
  bezeichnungMm : Nat
  hinweisMm : Nat
  gutSichtbarQuer : Bool
  abstandFahrbahnCm : Nat
  unterkanteCm : Nat

/-- Ergebnis der Prüfung: ein Mangel, mangelfrei oder offen (Höhe über 2,40 m). -/
inductive Masspruefung where
  | mangelhaft
  | entspricht
  | offen
  deriving DecidableEq, Repr

/-- § 34 Abs 1 bis 3 KflG. Der Rufbushinweis (§ 38 Abs 1 KflG) ist nicht geprüft. -/
def zeichenPruefung (stichtag : Datum) (z : Zeichen) : Option Masspruefung :=
  if !inFassung stichtag then none
  else if !z.vonBeidenSeitenErkennbar || !z.mitBezeichnung || decide (z.bezeichnungMm < z.hinweisMm) || !z.gutSichtbarQuer
      || decide (z.abstandFahrbahnCm < 30) || decide (z.unterkanteCm < 240) then some .mangelhaft
  else if z.unterkanteCm = 240 then some .entspricht
  else some .offen

/-- Ein Zeichen, das alle Vorgaben erfüllt (Muster). -/
def musterZeichen : Zeichen :=
  { vonBeidenSeitenErkennbar := true, mitBezeichnung := true, bezeichnungMm := 80, hinweisMm := 80, gutSichtbarQuer := true, abstandFahrbahnCm := 30, unterkanteCm := 240 }

/-- Beide Seiten jeder Grenze: 30 cm Abstand genügen, 29 nicht; 240 cm Höhe genügen, 239 nicht, 250 ist offen; ein Hinweis, so groß wie die Bezeichnung, ist erlaubt, größer nicht. -/
theorem zeichen_grenzen :
    zeichenPruefung ⟨2026, 3, 1⟩ musterZeichen = some .entspricht ∧
    zeichenPruefung ⟨2026, 3, 1⟩ { musterZeichen with abstandFahrbahnCm := 29 } = some .mangelhaft ∧
    zeichenPruefung ⟨2026, 3, 1⟩ { musterZeichen with unterkanteCm := 239 } = some .mangelhaft ∧
    zeichenPruefung ⟨2026, 3, 1⟩ { musterZeichen with unterkanteCm := 250 } = some .offen ∧
    zeichenPruefung ⟨2026, 3, 1⟩ { musterZeichen with hinweisMm := 81 } = some .mangelhaft ∧
    zeichenPruefung ⟨2023, 12, 31⟩ musterZeichen = none ∧ zeichenPruefung ⟨2024, 1, 1⟩ musterZeichen = some .entspricht := by
  decide

/-! ## Abbau und Erneuerung (§ 34 Abs 4, § 35 Abs 4) -/

/-- Was mit den Zeichen zu geschehen hat. -/
inductive Zeichenpflicht where
  /-- Zeichen entfernen. -/
  | entfernen
  /-- Als ungültig kennzeichnen (vorübergehende Betriebseinstellung). Lesart nach dem Satzbau; ob statt dessen auch das Entfernen genügt, sagt der
      Text nicht. -/
  | kennzeichnen
  /-- Übergang der Genehmigung nach § 33 Abs 1b: keine dieser Pflichten. -/
  | keineWegenUebergang
  /-- Keiner der genannten Anlässe. -/
  | keinAnlass
  deriving DecidableEq, Repr

/-- § 34 Abs 4 KflG für den Unternehmer, dessen Berechtigung oder Haltestelle endet. `uebergangNach33Abs1b`: Die Genehmigung ist von ihm auf einen Nachfolger übergegangen; lässt der Nachfolger die Haltestelle später auf, ist die Eingabe
für ihn `false`. -/
def zeichenpflicht (stichtag : Datum) (berechtigungErloschen aufgelassen voruebergehendEingestellt uebergangNach33Abs1b : Bool) : Option Zeichenpflicht :=
  if !inFassung stichtag then none
  else if uebergangNach33Abs1b then some .keineWegenUebergang
  else if berechtigungErloschen || aufgelassen then some .entfernen
  else if voruebergehendEingestellt then some .kennzeichnen
  else some .keinAnlass

/-- Der Übergang der Genehmigung schließt die Abbaupflicht des bisherigen Unternehmers aus, auch wenn seine Berechtigung erloschen ist. -/
theorem uebergang_schuetzt_zeichen (t : Datum) (h : inFassung t = true) (e a v : Bool) :
    zeichenpflicht t e a v true = some .keineWegenUebergang := by
  simp [zeichenpflicht, h]

/-- § 35 Abs 4 Satz 1 KflG: Sind die Haltestellen am Tag `erneuert` rechtzeitig erneuert? `anlass`: Wiedererteilung, Verlängerung oder Erneuerung der Genehmigung. `none` vor der Fassung. -/
def erneuerungRechtzeitig (anlass erneuert : Datum) : Option Wertung :=
  if !inFassung anlass || Datum.lt erneuert ⟨2000, 1, 1⟩ then none
  else
    let t := Datum.toTag (anlass.plusJahre 1)
    some ((Ende.aus t (Regel.zivilrecht.ende argKalender t).spaet).rechtzeitig (Datum.toTag erneuert))

/-- Anlass 4. März 2026: Am 4. März 2027 (Donnerstag) ist noch rechtzeitig, am 5. März nicht mehr. Anlass 14. März 2025: Der 14. März 2026 ist ein Samstag: bis dahin rechtzeitig, am Montag, 16. März, offen, am 17. März verspätet. -/
theorem zeichen_erneuerung_grenzen :
    erneuerungRechtzeitig ⟨2026, 3, 4⟩ ⟨2027, 3, 4⟩ = some .ja ∧ erneuerungRechtzeitig ⟨2026, 3, 4⟩ ⟨2027, 3, 5⟩ = some .nein ∧
    erneuerungRechtzeitig ⟨2025, 3, 14⟩ ⟨2026, 3, 14⟩ = some .ja ∧ erneuerungRechtzeitig ⟨2025, 3, 14⟩ ⟨2026, 3, 16⟩ = some .offen ∧ erneuerungRechtzeitig ⟨2025, 3, 14⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    erneuerungRechtzeitig ⟨2023, 6, 1⟩ ⟨2024, 6, 1⟩ = none := by
  decide +kernel

/-! ## Taxi und Anrufsammeltaxi (§ 38 Abs 2) -/

/-- Wer an der Haltestelle steht. -/
inductive Fahrzeugart where
  | taxi
  | anrufsammeltaxi
  deriving DecidableEq, Repr

/-- Was § 38 Abs 2 erlaubt. -/
inductive Haltestellennutzung where
  /-- Anwerben von Fahrgästen nicht gestattet. -/
  | anwerbenVerboten
  /-- Das Anrufsammeltaxi darf die Haltestelle als Abfahrtsstelle benützen. -/
  | abfahrtsstelleErlaubt
  /-- Das Anrufsammeltaxi darf sie nicht benützen. -/
  | abfahrtsstelleVerboten
  deriving DecidableEq, Repr

/-- § 38 Abs 2 KflG. -/
def haltestellennutzung (a : Fahrzeugart) (waehrendBetriebszeit billigung : Bool) : Haltestellennutzung :=
  match a with
  | .taxi => .anwerbenVerboten
  | .anrufsammeltaxi => if !waehrendBetriebszeit || billigung then .abfahrtsstelleErlaubt else .abfahrtsstelleVerboten

/-- Während der Betriebszeiten braucht das Anrufsammeltaxi die Billigung. -/
theorem ast_waehrend_betriebszeit_nur_mit_billigung (b : Bool) :
    haltestellennutzung .anrufsammeltaxi true b = .abfahrtsstelleErlaubt ↔ b = true := by
  cases b <;> decide

example : haltestellennutzung .anrufsammeltaxi false false = .abfahrtsstelleErlaubt ∧ haltestellennutzung .taxi false true = .anwerbenVerboten := by decide
example : verhandlung ⟨2026, 3, 1⟩ .festsetzung true = some .verzichtbar ∧ verhandlung ⟨2026, 3, 1⟩ .verlegung true = some .erforderlich := by decide
example : neuFestsetzungNoetig ⟨2026, 3, 1⟩ true true true = some false ∧ neuFestsetzungNoetig ⟨2026, 3, 1⟩ false true true = none := by decide
example : mitbenuetzung ⟨2026, 3, 1⟩ true true = some .genehmigungsfrei ∧ mitbenuetzung ⟨2026, 3, 1⟩ true false = some .genehmigungNoetig := by decide
example : kostenanteil 10000 4 = some 2500 := by decide +kernel
example : zusammenzufassen ⟨2026, 3, 1⟩ true .ja .nein = some .ja ∧ zusammenzufassen ⟨2026, 3, 1⟩ true .ja .ja = some .nein ∧
    zusammenzufassen ⟨2026, 3, 1⟩ true .offen .nein = some .offen ∧ zusammenzufassen ⟨2026, 3, 1⟩ false .ja .nein = some .nein := by decide
example : ausgestaltungVorschreibbar ⟨2026, 3, 1⟩ .ja .ja true = some .nein ∧ ausgestaltungVorschreibbar ⟨2026, 3, 1⟩ .ja .ja false = some .ja := by decide
example : zeichenpflicht ⟨2026, 3, 1⟩ true false false false = some .entfernen ∧ zeichenpflicht ⟨2026, 3, 1⟩ false false true false = some .kennzeichnen ∧
    zeichenpflicht ⟨2026, 3, 1⟩ false false false false = some .keinAnlass := by decide

/-- § 38 Abs 2 KflG am Stichtag; die Fassung gilt seit 1. Jänner 2024. -/
def haltestellennutzungAm (stichtag : Datum) (a : Fahrzeugart) (waehrendBetriebszeit billigung : Bool) : Option Haltestellennutzung :=
  if inFassung stichtag then some (haltestellennutzung a waehrendBetriebszeit billigung) else none

example : haltestellennutzungAm ⟨2023, 12, 31⟩ .taxi true false = none ∧ haltestellennutzungAm ⟨2024, 1, 1⟩ .taxi true false = some .anwerbenVerboten := by decide

/- Anwendungen der allgemeinen Sätze. -/
example : verhandlung ⟨2026, 3, 1⟩ .festsetzung true = some .verzichtbar := (verzicht_nur_bei_festsetzung _ _ _).2 ⟨by decide, rfl, rfl⟩
example : (4 : Rat) * 2500 = 10000 := kostenanteile_summieren 10000 4 2500 (by decide +kernel)
example : zeichenpflicht ⟨2026, 3, 1⟩ true true true true = some .keineWegenUebergang := uebergang_schuetzt_zeichen _ (by decide) _ _ _
example : haltestellennutzung .anrufsammeltaxi true true = .abfahrtsstelleErlaubt := (ast_waehrend_betriebszeit_nur_mit_billigung true).2 rfl

end AustrianLawLean.KflG.Haltestellen
