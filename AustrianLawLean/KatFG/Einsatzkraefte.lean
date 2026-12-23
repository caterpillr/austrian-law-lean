import AustrianLawLean.Grundlagen.Datum

/-!
# Katastrophenfonds: Entgeltfortzahlung für ehrenamtliche Einsatzkräfte (§ 3 Z 3 lit b KatFG 1996)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026. Katastrophenfondsgesetz 1996 (Gesetzesnummer 10005030): § 3 (`NOR40263050`), § 7 Abs 2i (`NOR40263052`).

Zitate:
* **§ 3 Z 3 lit b KatFG:** „für Zuschüsse an die Länder für Auszahlungen, die das Land für Abgeltungen an Dienstgeber mit Ausnahme von Gebietskörperschaften oder Unternehmen im überwiegenden Eigentum von
  Gebietskörperschaften für Entgeltfortzahlungen an Dienstnehmer vornimmt, die im Dienste einer anerkannten Einsatzorganisation bei einem Großschadensereignis oder bei einem Bergrettungseinsatz zumindest
  acht Stunden durchgehend eingesetzt waren. Ein Großschadensereignis ist eine Schadenslage, bei der während eines durchgehenden Zeitraumes von zumindest acht Stunden insgesamt mehr als 100 Personen notwendig
  im Einsatz sind. Die Fondsmittel betragen pauschal 200 Euro pro im Einsatz befindlichen Dienstnehmer und Tag.“
* **§ 7 Abs 2i KatFG (Inkrafttreten):** „§ 3 Z 3 lit. b, § 3a, § 5 Abs. 2 und § 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 74/2019 treten mit 1. September 2019 in Kraft und sind erstmals auf
  Schadensereignisse ab diesem Zeitpunkt anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen wie im Modul `KatFG.Verteilung` (`ris.py judikatur "KatFG 1996"` bei `Vwgh` 5 Treffer gesichtet, `Justiz` 0 Treffer): keine Entscheidung zu § 3 Z 3 lit b. Der Rechtssatz VwGH 2006/17/0381
(`ECLI:AT:VWGH:2007:2006170381.X01`), »Das KatFG 1996 regelt nur die Bereitstellung von Finanzmitteln durch den Bund, nicht aber die Art und Weise der Vergabe von Förderungen (Katastrophenhilfsmittel) durch die Länder«,
gilt für die Beihilfen; für lit b lässt sich ihm nichts über den Anspruch des Dienstgebers entnehmen (Anwendung, nicht Wortlaut). Das Modell rechnet deshalb nur den Zuschuss des Fonds an das Land, nicht die Abgeltung
des Landes an den Dienstgeber.

## Modellannahmen

* Beträge in Cent; die Pauschale von 200 Euro sind 20 000 Cent.
* Ein `Einsatztag` ist ein Dienstnehmer an einem Tag. Wer mehrere Tage im Einsatz war, erscheint mehrfach. Jeder Einsatztag nennt
  den Tag des Schadensereignisses (Pflichtfeld, § 7 Abs 2i).
* Die ‚anerkannte Einsatzorganisation‘ (§ 3 Z 3 lit b: „anerkannten Einsatzorganisation“) ist eine Tatsache, die sich aus anderen Vorschriften ergibt (Landesrecht, Verträge); sie ist ein Pflichtfeld, kein Standardwert. Ebenso ‚notwendig im Einsatz‘: die Zahl der notwendig im Einsatz befindlichen Personen kommt als Eingabe.

## Lesarten

* **Lesart 1 („insgesamt mehr als 100 Personen“):** Das Modell zählt die Personen über den ganzen durchgehenden Zeitraum zusammen, nicht gleichzeitig. Der Wortlaut sagt „insgesamt“; dass nicht gleichzeitig gemeint ist, ist eine Lesart (`lesart_insgesamt_unterscheidet`, `gleichzeitig_impliziert_insgesamt`).
* **Lesart 2 (Pauschale nur bei acht Stunden):** Der Wortlaut nennt die Pauschale „pro im Einsatz befindlichen Dienstnehmer und Tag“ im Anschluss an Dienstnehmer, die „zumindest acht Stunden durchgehend eingesetzt waren“. Das Modell zahlt
  die Pauschale nur für einen Einsatztag, an dem die acht Stunden erreicht sind (`zuschussfaehig`); dass dieselbe Voraussetzung auch für die Pauschale je Tag gilt, ist eine Lesart (`lesart_eigene_dauer_unterscheidet`).
* **Lesart 3 (Fonds als Grenze nicht Anspruch):** Dass die Fondsmittel „pauschal 200 Euro“ betragen, sagt nach dem Modell nur, was das Land vom Fonds erhält; ob der Dienstgeber 200 Euro oder mehr bekommt, regelt das Gesetz nicht.

## Befunde

* **Die Pauschale ist je Einsatztag fix und nie mehr als 200 Euro (`zuschuss_le`, `zuschuss_append`):** Der Zuschuss für eine Liste von Einsatztagen ist 20 000 Cent mal die Zahl der zuschussfähigen Tage; Tage verschiedener Einsätze addieren sich. Nennt ein Eintrag ein Schadensereignis vor dem 1. September 2019, gibt es keinen Betrag (`zuschuss_vor_2019_kein_betrag`).
* **Genau acht Stunden und mehr als 100 Personen (`grenze_acht_stunden`, `grenze_hundert_personen`):** 480 Minuten reichen, 479 nicht; 101 Personen reichen, 100 nicht.
* **Ein Dienstgeber, der selbst Gebietskörperschaft ist, löst keinen Zuschuss aus (`oeffentlicher_dienstgeber_kein_zuschuss`), ebenso kein Unternehmen im überwiegenden Eigentum einer Gebietskörperschaft.**
* **Bergrettung braucht kein Großschadensereignis (`bergrettung_ohne_schadenslage`):** Für den Bergrettungseinsatz verlangt der Wortlaut nur die acht Stunden.

## Nicht modelliert

* Die Abgeltung des Landes an den Dienstgeber (Höhe, Antrag, Frist), die Regeln der Länder über anerkannte Einsatzorganisationen, die Evaluierung nach § 7 Abs 2i und die Frage, was ein Bergrettungseinsatz ist.
* Die Fassung vor dem 1. September 2019 (§ 7 Abs 2i): `zuschussfaehigAm` und `zuschussCent` geben für frühere Schadensereignisse
  `none`; `zuschussfaehig` prüft nur die übrigen Voraussetzungen und setzt ein Ereignis ab diesem Tag voraus.
* Teilzeiten unter acht Stunden und Unterbrechungen: „durchgehend“ ist eine Eingabe, die der Aufrufer festlegt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Z 3 lit b KatFG 1996 | `zuschuss_append`, `grenze_acht_stunden`, `oeffentlicher_dienstgeber_kein_zuschuss`

namespace AustrianLawLean.KatFG.Einsatzkraefte

open AustrianLawLean.Grundlagen

/-- Die Art des Einsatzes nach § 3 Z 3 lit b: Großschadensereignis, Bergrettungseinsatz oder ein anderer Einsatz. -/
inductive Einsatzart where
  /-- Großschadensereignis. -/
  | grossschadensereignis
  /-- Bergrettungseinsatz. -/
  | bergrettung
  /-- Jeder andere Einsatz: nicht Gegenstand von lit b. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Der Dienstgeber: privat, Gebietskörperschaft oder Unternehmen im überwiegenden Eigentum von Gebietskörperschaften (diese beiden sind ausgenommen). -/
inductive Dienstgeber where
  /-- Weder Gebietskörperschaft noch überwiegend öffentliches Unternehmen. -/
  | privat
  /-- Gebietskörperschaft. -/
  | gebietskoerperschaft
  /-- Unternehmen im überwiegenden Eigentum von Gebietskörperschaften. -/
  | oeffentlichesUnternehmen
  deriving DecidableEq, Repr

/-- Die Schadenslage: durchgehende Dauer in Minuten und Zahl der insgesamt notwendig im Einsatz befindlichen Personen. -/
structure Schadenslage where
  /-- Länge des durchgehenden Zeitraums in Minuten. -/
  dauerMinuten : Nat
  /-- Zahl der in diesem Zeitraum insgesamt notwendig im Einsatz befindlichen Personen (Lesart 1). -/
  personenInsgesamt : Nat
  deriving DecidableEq, Repr

/-- **§ 3 Z 3 lit b, zweiter Satz KatFG:** „Ein Großschadensereignis ist eine Schadenslage, bei der während eines durchgehenden Zeitraumes von zumindest acht Stunden insgesamt mehr als 100 Personen notwendig im Einsatz sind.“
    Acht Stunden sind 480 Minuten. -/
def istGrossschadensereignis (l : Schadenslage) : Bool :=
  480 ≤ l.dauerMinuten && 100 < l.personenInsgesamt

/-- Ein Dienstnehmer an einem Einsatztag. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Einsatztag where
  /-- Art des Einsatzes. -/
  art : Einsatzart
  /-- Die Schadenslage (nur für ein Großschadensereignis von Belang). -/
  lage : Schadenslage
  /-- Wie lange der Dienstnehmer an diesem Tag durchgehend eingesetzt war, in Minuten. -/
  eigeneDauerMinuten : Nat
  /-- Der Dienstnehmer stand im Dienste einer anerkannten Einsatzorganisation. -/
  anerkannteOrganisation : Bool
  /-- Der Dienstgeber des Dienstnehmers. -/
  dienstgeber : Dienstgeber
  /-- Der Tag des Schadensereignisses (§ 7 Abs 2i). -/
  ereignis : Datum
  deriving DecidableEq, Repr

/-- Der Einsatztag löst die Pauschale aus dem Fonds aus (Lesart 2), **§ 3 Z 3 lit b, erster Satz KatFG**: Dienstgeber ohne Gebietskörperschaften und überwiegend öffentliche Unternehmen; Dienstnehmer „im Dienste einer
    anerkannten Einsatzorganisation“ bei einem Großschadensereignis oder Bergrettungseinsatz, „zumindest acht Stunden durchgehend eingesetzt“. `false` heißt: Das Modell sieht keinen Fondszuschuss vor; es heißt nicht,
    dass das Land nichts zahlen darf. -/
def zuschussfaehig (t : Einsatztag) : Bool :=
  t.anerkannteOrganisation && t.dienstgeber == .privat && 480 ≤ t.eigeneDauerMinuten &&
    (match t.art with
      | .grossschadensereignis => istGrossschadensereignis t.lage
      | .bergrettung => true
      | .sonstiger => false)

/-- Die Pauschale in Cent: „Die Fondsmittel betragen pauschal 200 Euro pro im Einsatz befindlichen Dienstnehmer und Tag“ (**§ 3 Z 3 lit b, dritter Satz KatFG**), also 20 000 Cent je zuschussfähigem Einsatztag.
    § 7 Abs 2i: „erstmals auf Schadensereignisse ab diesem Zeitpunkt anzuwenden“ (1. September 2019). Nennt ein Eintrag ein früheres
    Schadensereignis, gibt es keinen Betrag (`none`). -/
def zuschussCent (ts : List Einsatztag) : Option Nat :=
  if ts.any (fun t => Datum.lt t.ereignis ⟨2019, 9, 1⟩) then none
  else some (20000 * (ts.filter zuschussfaehig).length)

/-- **Satz (Zuschuss ist addierbar):** Der Zuschuss für zwei Listen von Einsatztagen ist die Summe der Zuschüsse. -/
theorem zuschuss_append (a b : List Einsatztag) :
    zuschussCent (a ++ b) = (zuschussCent a).bind (fun x => (zuschussCent b).map (fun y => x + y)) := by
  unfold zuschussCent
  rw [List.any_append]
  cases a.any (fun t => Datum.lt t.ereignis ⟨2019, 9, 1⟩) <;> cases b.any (fun t => Datum.lt t.ereignis ⟨2019, 9, 1⟩) <;>
    simp [List.filter_append, Nat.mul_add]

/-- **Satz (nie mehr als 200 Euro je Einsatztag):** Der Zuschuss ist höchstens 20 000 Cent mal die Zahl der Einsatztage. -/
theorem zuschuss_le (ts : List Einsatztag) (n : Nat) (h : zuschussCent ts = some n) : n ≤ 20000 * ts.length := by
  unfold zuschussCent at h
  split at h
  · cases h
  · cases h
    exact Nat.mul_le_mul_left _ (List.length_filter_le _ _)

/-- Ein Beispiel-Einsatztag: Großschadensereignis, privater Dienstgeber, anerkannte Organisation, genau 8 Stunden, Schadenslage mit genau 480 Minuten und 101 Personen. -/
def beispielTag : Einsatztag :=
  { art := .grossschadensereignis, lage := ⟨480, 101⟩, eigeneDauerMinuten := 480, anerkannteOrganisation := true, dienstgeber := .privat,
    ereignis := ⟨2026, 6, 1⟩ }

/-- **Satz (acht Stunden, Grenze beidseitig):** 480 Minuten eigener Einsatz genügen, 479 nicht; Schadenslage: 480 Minuten genügen, 479 nicht. -/
theorem grenze_acht_stunden :
    zuschussfaehig beispielTag = true ∧
    zuschussfaehig { beispielTag with eigeneDauerMinuten := 479 } = false ∧
    istGrossschadensereignis ⟨480, 101⟩ = true ∧ istGrossschadensereignis ⟨479, 101⟩ = false := by decide

/-- **Satz („mehr als 100“, Grenze beidseitig):** Bei 101 Personen ist es ein Großschadensereignis, bei genau 100 nicht. -/
theorem grenze_hundert_personen :
    istGrossschadensereignis ⟨480, 101⟩ = true ∧ istGrossschadensereignis ⟨480, 100⟩ = false ∧
    zuschussfaehig { beispielTag with lage := ⟨480, 100⟩ } = false := by decide

/-- **Satz (öffentlicher Dienstgeber):** Bei sonst gleichen Tatsachen löst ein Dienstgeber, der Gebietskörperschaft oder überwiegend öffentliches Unternehmen ist, keinen Zuschuss aus. -/
theorem oeffentlicher_dienstgeber_kein_zuschuss :
    zuschussfaehig { beispielTag with dienstgeber := .gebietskoerperschaft } = false ∧
    zuschussfaehig { beispielTag with dienstgeber := .oeffentlichesUnternehmen } = false ∧
    zuschussfaehig { beispielTag with dienstgeber := .privat } = true := by decide

/-- **Satz (Bergrettung):** Beim Bergrettungseinsatz kommt es auf die Schadenslage nicht an; die acht Stunden genügen. Ein sonstiger Einsatz löst nie einen Zuschuss aus. -/
theorem bergrettung_ohne_schadenslage (l : Schadenslage) (n : Nat) (h : 480 ≤ n) (d : Dienstgeber) (hd : d = .privat) (e : Datum) :
    zuschussfaehig { art := .bergrettung, lage := l, eigeneDauerMinuten := n, anerkannteOrganisation := true, dienstgeber := d, ereignis := e } = true ∧
    zuschussfaehig { art := .sonstiger, lage := l, eigeneDauerMinuten := n, anerkannteOrganisation := true, dienstgeber := d, ereignis := e } = false := by
  subst hd
  simp [zuschussfaehig, h]

/-- **Satz (ohne anerkannte Organisation kein Zuschuss):** Fehlt die Anerkennung der Organisation, ist der Tag nie zuschussfähig. -/
theorem ohne_anerkennung_kein_zuschuss (t : Einsatztag) (h : t.anerkannteOrganisation = false) : zuschussfaehig t = false := by
  simp [zuschussfaehig, h]

/-- **Beispiel (Rechnung):** Drei Einsatztage eines Hochwassereinsatzes (zwei zuschussfähige, einer mit sieben Stunden) und ein Bergrettungstag: 3 mal 200 Euro, also 60 000 Cent. -/
theorem beispiel_zuschuss :
    zuschussCent [beispielTag, beispielTag, { beispielTag with eigeneDauerMinuten := 420 },
      { art := .bergrettung, lage := ⟨0, 0⟩, eigeneDauerMinuten := 600, anerkannteOrganisation := true, dienstgeber := .privat,
        ereignis := ⟨2026, 6, 1⟩ }] = some 60000 := by decide

/-- **Grenze (§ 7 Abs 2i), beidseitig:** Ein Ereignis am 31. August 2019 gibt keinen Betrag, auch neben einem späteren; eines am
    1. September 2019 zählt. -/
theorem zuschuss_vor_2019_kein_betrag :
    zuschussCent [{ beispielTag with ereignis := ⟨2019, 8, 31⟩ }] = none ∧
    zuschussCent [beispielTag, { beispielTag with ereignis := ⟨2019, 8, 31⟩ }] = none ∧
    zuschussCent [{ beispielTag with ereignis := ⟨2019, 9, 1⟩ }] = some 20000 := by decide

/-! ## Die Lesarten an Beispielen und § 7 Abs 2i -/

/-- Gegenlesart zu Lesart 1: Es müssen mehr als 100 Personen **gleichzeitig** im Einsatz sein (`hoechstGleichzeitig`). -/
def istGrossschadensereignisGleichzeitig (dauerMinuten hoechstGleichzeitig : Nat) : Bool :=
  480 ≤ dauerMinuten && 100 < hoechstGleichzeitig

/-- **Satz (Lesart 1 ist die weitere):** Da gleichzeitig nie mehr Personen im Einsatz sind als insgesamt, ist jedes
    Großschadensereignis der Gegenlesart auch eines nach dem Modell. -/
theorem gleichzeitig_impliziert_insgesamt (l : Schadenslage) (g : Nat) (hg : g ≤ l.personenInsgesamt)
    (h : istGrossschadensereignisGleichzeitig l.dauerMinuten g = true) : istGrossschadensereignis l = true := by
  simp only [istGrossschadensereignisGleichzeitig, istGrossschadensereignis, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- **Lesart 1, Unterschied am Beispiel:** 101 Personen insgesamt, nie mehr als 60 gleichzeitig. -/
theorem lesart_insgesamt_unterscheidet :
    istGrossschadensereignis ⟨480, 101⟩ = true ∧ istGrossschadensereignisGleichzeitig 480 60 = false := by decide

/-- Gegenlesart zu Lesart 2: Die acht Stunden beschreiben nur den Anlass; die Pauschale gäbe es für jeden Einsatztag eines
    anerkannten Dienstnehmers beim Ereignis, gleich wie lange er selbst im Einsatz war. Vorausgesetzt ist dabei (Satz 1),
    dass er an einem Tag des Ereignisses acht Stunden erreicht hat; das prüft die Funktion nicht. -/
def zuschussfaehigOhneEigeneDauer (t : Einsatztag) : Bool :=
  zuschussfaehig { t with eigeneDauerMinuten := 480 }

/-- **Lesart 2, Unterschied am Beispiel:** Bei 420 Minuten eigenem Einsatz zahlt das Modell nicht, die Gegenlesart schon. -/
theorem lesart_eigene_dauer_unterscheidet :
    zuschussfaehig { beispielTag with eigeneDauerMinuten := 420 } = false ∧
    zuschussfaehigOhneEigeneDauer { beispielTag with eigeneDauerMinuten := 420 } = true := by decide

/-- § 7 Abs 2i: Die geltende lit b ist erstmals auf Schadensereignisse ab 1. September 2019 anzuwenden. `none` für frühere
    Ereignisse: die frühere Fassung ist nicht modelliert. -/
def zuschussfaehigAm (t : Einsatztag) : Option Bool :=
  if Datum.lt t.ereignis ⟨2019, 9, 1⟩ then none else some (zuschussfaehig t)

/-- Grenze (§ 7 Abs 2i): am 31. 8. 2019 keine Aussage, ab dem 1. 9. 2019 wie `zuschussfaehig`. -/
theorem abs2i_grenze :
    zuschussfaehigAm { beispielTag with ereignis := ⟨2019, 8, 31⟩ } = none ∧
    zuschussfaehigAm { beispielTag with ereignis := ⟨2019, 9, 1⟩ } = some true ∧
    zuschussfaehigAm { beispielTag with eigeneDauerMinuten := 420 } = some false := by decide

end AustrianLawLean.KatFG.Einsatzkraefte
