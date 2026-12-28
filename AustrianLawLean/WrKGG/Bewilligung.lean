import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Kindergartengesetz: Bewilligung, Auflagen und Meldepflichten (§§ 5, 7, 8, 10, 16 WKGG)

Fassung: RIS, Fassung vom 14. Dezember 2026, CC BY 4.0. Wiener Kindergartengesetz – WKGG, LGBl. für Wien Nr. 17/2003, zuletzt
geändert durch LGBl. für Wien Nr. 26/2025 (Gesetzesnummer `20000263`).
Fassung: § 5 (`LWI40015678`, ab 10. Dezember 2022), § 7 (`LWI40004970`, ab 1. Jänner
2014), § 8 (`LWI40012532`, ab 3. März 2018), § 10 (`LWI40015680`, ab 10. Dezember 2022), § 16 (`LWI40015684`, ab 10. Dezember
2022) WKGG, Gesetzesnummer `20000263`.

Zitate:
* **§ 5 Abs 1 Satz 1 WKGG:** „Kindergärten dürfen nur mit Bewilligung der Behörde betrieben werden.“
* **§ 5 Abs 4 WKGG:** „Wird ein Kindergarten ohne Bewilligung betrieben, so hat die Behörde mit Bescheid die Schließung
  des Kindergartens zu verfügen.“
* **§ 16 Abs 2 WKGG (Anfang und Ende):** „Bewilligungen für Kindergärten, die auf Grund des § 5 des Gesetzes betreffend
  die Regelung des Kindertagesheimwesens“
* **§ 7 Satz 2 WKGG:** „Die Behörde hat solche Auflagen nicht vorzuschreiben, wenn sie unverhältnismäßig sind, vor allem
  wenn der mit der Erfüllung der Auflagen verbundene Aufwand außer Verhältnis zu dem mit den Auflagen angestrebten
  Erfolg steht.“
* **§ 8 Abs 1 WKGG:** „Jede die Dauer von zwei Monaten überschreitende oder dauernde Schließung des Kindergartens, jede
  Änderung der Bezeichnung des Kindergartens, jedes die Trägerin oder den Träger des Kindergartens betreffende
  Insolvenzeröffnungsverfahren und jede Änderung der Trägerin oder des Trägers des Kindergartens oder der Leiterin oder
  des Leiters des Kindergartens sind der Behörde von der Trägerin oder vom Träger des Kindergartens unverzüglich
  anzuzeigen. Die Anzeige der Änderung der Trägerin oder des Trägers des Kindergartens hat Unterlagen gemäß § 10 Z 2, 6,
  7 und 9 zu enthalten.“
* **§ 8 Abs 2 WKGG:** „Wird eine Änderung der Trägerin oder des Trägers angezeigt, obwohl die Voraussetzungen nicht
  gegeben sind, so hat die Behörde dies mit Bescheid festzustellen und die Änderung der Trägerin oder des Trägers zu
  untersagen.“
* **§ 8 Abs 3 WKGG:** „Die Trägerin oder der Träger des Kindergartens, deren Organe, die Leiterin oder der Leiter sowie
  die Betreuungspersonen haben der Behörde den Verdacht, dass betreute Kinder misshandelt, gequält oder vernachlässigt
  worden sind, sexuelle Übergriffe stattgefunden haben oder ihr Wohl in anderer Weise gefährdet ist, unverzüglich zu
  melden.“
* **§ 10 Z 2 WKGG:** „Unterlagen über die Eigentums- oder sonstigen Rechtsverhältnisse an den in Betracht kommenden
  Liegenschaften; bei Bestandverträgen ist dem Antrag eine Abschrift des Bestandvertrages anzuschließen, aus dem ein
  längerfristiges Nutzungsrecht hervorgeht,“
* **§ 10 Z 9 WKGG (Anfang):** „Einen Businessplan über mindestens die ersten 3 Betriebsjahre, der folgende Abschnitte
  enthält:“
* **§ 16 Abs 7 WKGG:** „Die Trägerin oder der Träger des Kindergartens hat das Kinderschutzkonzept gemäß § 1a Abs. 2 für
  jene Standorte, die bereits über eine Bewilligung gemäß § 5 verfügen, bis spätestens 31. Dezember 2023 zu erstellen
  und umzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz trat am 1. März 2003 in Kraft (§ 17 Abs 1). § 10 nimmt einen `stichtag` (`fehlendAm`): Die Ziffer 10
(Kinderschutzkonzept) gilt seit 10. Dezember 2022 (`LWI40015680`); in der Fassung vom 30. April 2019 bis 9. Dezember 2022
(`LWI40013487`) fehlt sie, die Ziffern 1 bis 9 sind gleich; frühere Fassungen wurden nicht gelesen (`none`). Die übrigen Funktionen
beschreiben die oben genannten Fassungen; frühere Fassungen der §§ 5 bis 8 wurden nicht gelesen, für Sachverhalte vor deren
Inkrafttreten sagt die Datei nichts.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 im RIS (Suchwort „Kindergartenverordnung“; Norm „Wiener Kindergartengesetz“ und
‚KindergartenG Wien 2019 §11‘ beim VwGH ohne Treffer). Zur Bewilligung, zu den Auflagen, Meldungen und zum Antrag (§§ 5 bis 8, 10)
ist eine Entscheidung zum Trägerwechsel gelesen: **LVwG Wien 27. 4. 2018, VGW-101/073/13330/2017**
(ECLI:AT:LVWGWI:2018:VGW.101.073.13330.2017) lässt die Untersagung nach § 8 Abs 2 bestehen, weil dem Obmann des neuen Trägers die
Eignung nach § 3 Abs 4 WKGVO fehlte. Das wendet den Wortlaut an (`traegerwechsel`, `WrKGG.Verordnung.geeignet`).

## Befunde

* **Ohne Bewilligung wird geschlossen (`schliessung_ohne_bewilligung`):** Die Behörde hat die Schließung zu verfügen, ohne
  Ermessen und ohne Frist zur Nachholung.
* **Drei Jahre Businessplan (`businessplan_drei_jahre`):** Zwei Jahre genügen nicht, drei genügen.
* **Schließung: erst über zwei Monate (`schliessung_zwei_monate_grenze`):** Genau zwei Monate (ab 1. März geschlossen, am 1. Mai wieder offen) sind nicht
  anzuzeigen, ein Tag mehr schon.

## Nicht modelliert

Die Bewilligung auf Antrag (§ 5 Abs 1 Satz 2 und Abs 2), die Meldung der Förderstelle an die Behörde (§ 8 Abs 4), die
Managementausbildung der schon beschäftigten Leitungen (§ 16 Abs 5), die Augenscheinsverhandlung (§ 5 Abs 3) als Verfahrensschritt, die Bewilligungspflicht von Änderungen und ihr Umfang (§ 6, reine Tatfrage der Abweichung), die
Inhalte der Unterlagen nach § 10 im Einzelnen, die Sonderauskünfte (§ 10a), die Verordnung nach § 9 (`WrKGG.Verordnung`), die
Verfolgung der Übertretungen (VStG) und das Verbesserungsverfahren bei fehlenden Angaben (§ 13 Abs 3 AVG).

Projekte mit Abweichungen von der Verordnung (§ 3 Abs 1b WKGG) sind nicht berücksichtigt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7, 8, 10, 16 Abs 2 und 7 WKGG | `schliessung_ohne_bewilligung`, `kindergarten_antrag_vollstaendig_gdw`, `schliessung_zwei_monate_grenze`, `traegerwechsel_unterlagen`

namespace AustrianLawLean.WrKGG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Bewilligung (§ 5) -/

/-- Folge des Betriebs eines Kindergartens nach § 5 Abs 1 Satz 1 und Abs 4. -/
inductive Betriebslage where
  /-- Eine Bewilligung ist aufrecht: Abs 4 verlangt keine Schließung. Ob der Betrieb sonst zulässig ist, sagt das nicht. -/
  | keineSchliessungNachAbs4
  /-- § 5 Abs 4: Die Behörde hat mit Bescheid die Schließung zu verfügen. -/
  | schliessung
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Satz 1 und Abs 4: „Kindergärten dürfen nur mit Bewilligung der Behörde betrieben werden.“ Bewilligungen nach dem
    früheren Kindertagesheimrecht gelten als Bewilligungen nach § 5 (§ 16 Abs 2). Die Eingaben meinen eine aufrechte (nicht
    widerrufene oder erloschene) Bewilligung. -/
def betriebslage (bewilligt altbewilligung : Bool) : Betriebslage :=
  if bewilligt || altbewilligung then .keineSchliessungNachAbs4 else .schliessung

/-- **Satz:** Betrieb ohne eine der beiden Bewilligungen führt zur Schließung, mit einer von ihnen nicht. -/
theorem schliessung_ohne_bewilligung (b a : Bool) : betriebslage b a = .schliessung ↔ b = false ∧ a = false := by
  cases b <;> cases a <;> decide

/-! ## Zusätzliche Auflagen (§ 7) -/

/-- Folge nach § 7. -/
inductive Auflagenfolge where
  | vorschreiben
  | nichtVorschreiben
  | offen
  deriving DecidableEq, Repr

/-- § 7: Sind die Kinder trotz Einhaltung der Auflagen nicht hinreichend geschützt (`ungeschuetzt`), hat die Behörde die
    erforderlichen Auflagen vorzuschreiben, nicht aber unverhältnismäßige (`unverhaeltnismaessig`). Beides sind Wertungen; steht
    eine Voraussetzung fest, dass sie fehlt, ist die andere gleichgültig. -/
def zusatzauflagen (ungeschuetzt unverhaeltnismaessig : Wertung) : Auflagenfolge :=
  match ungeschuetzt, unverhaeltnismaessig with
  | .nein, _ => .nichtVorschreiben
  | _, .ja => .nichtVorschreiben
  | .ja, .nein => .vorschreiben
  | _, _ => .offen

/-- **Satz:** Vorzuschreiben ist genau dann, wenn feststeht, dass die Kinder nicht hinreichend geschützt sind, und feststeht,
    dass die Auflage nicht unverhältnismäßig ist. -/
theorem zusatzauflagen_vorschreiben_gdw (u v : Wertung) :
    zusatzauflagen u v = .vorschreiben ↔ u = .ja ∧ v = .nein := by
  cases u <;> cases v <;> decide

example : zusatzauflagen .ja .nein = .vorschreiben ∧ zusatzauflagen .ja .ja = .nichtVorschreiben ∧
    zusatzauflagen .nein .offen = .nichtVorschreiben ∧ zusatzauflagen .offen .nein = .offen := by decide

/-! ## Antrag (§ 10) -/

/-- § 10 Z 1 bis 10: die Bestandteile des Antrags. -/
inductive Antragsteil where
  | lageUndAusmass
  | rechtsverhaeltnisse
  | bezeichnungUndGruppen
  | raeume
  | freiflaechen
  | eignungPersonal
  | konzept
  | befunde
  | businessplan
  | kinderschutzkonzept
  deriving DecidableEq, Repr

/-- § 10 Z 1 bis 10 als Liste in der Reihenfolge des Gesetzes. -/
def alleAntragsteile : List Antragsteil :=
  [.lageUndAusmass, .rechtsverhaeltnisse, .bezeichnungUndGruppen, .raeume, .freiflaechen, .eignungPersonal, .konzept,
   .befunde, .businessplan, .kinderschutzkonzept]

/-- § 10 Z 9: „Einen Businessplan über mindestens die ersten 3 Betriebsjahre“. -/
def businessplanJahreReichen (betriebsjahre : Nat) : Bool := decide (3 ≤ betriebsjahre)

/-- **Satz:** Zwei Jahre genügen nicht, drei genügen. -/
theorem businessplan_drei_jahre : businessplanJahreReichen 2 = false ∧ businessplanJahreReichen 3 = true := by decide

/-- § 10: Angaben eines Antrags. `beigelegt` sagt je Ziffer, ob sie vorliegt; `bestandvertrag` und `abschriftMitLangemRecht`
    betreffen Z 2 Halbsatz 2. -/
structure Antrag where
  beigelegt : Antragsteil → Bool
  businessplanJahre : Nat
  bestandvertrag : Bool
  /-- Abschrift des Bestandvertrages liegt bei und zeigt ein längerfristiges Nutzungsrecht. -/
  abschriftMitLangemRecht : Bool

/-- § 10 Z 2 und Z 9: Ein Teil ist erfüllt, wenn er beiliegt; bei Z 2 braucht ein Bestandvertrag die Abschrift, bei Z 9 muss
    der Plan drei Jahre umfassen. -/
def teilErfuellt (a : Antrag) (t : Antragsteil) : Bool :=
  a.beigelegt t &&
    match t with
    | .rechtsverhaeltnisse => !a.bestandvertrag || a.abschriftMitLangemRecht
    | .businessplan => businessplanJahreReichen a.businessplanJahre
    | _ => true

/-- § 10: Die Ziffern, die fehlen oder nicht genügen. -/
def fehlend (a : Antrag) : List Antragsteil := alleAntragsteile.filter (fun t => !teilErfuellt a t)

/-- § 10 Einleitungssatz: Der Antrag enthält alle Bestandteile. -/
def antragVollstaendig (a : Antrag) : Bool := (fehlend a).isEmpty

/-- **Satz:** Der Antrag ist genau dann vollständig, wenn jede der zehn Ziffern erfüllt ist. -/
theorem kindergarten_antrag_vollstaendig_gdw (a : Antrag) : antragVollstaendig a = true ↔ ∀ t, teilErfuellt a t = true := by
  unfold antragVollstaendig fehlend
  rw [List.isEmpty_iff, List.filter_eq_nil_iff]
  constructor
  · intro h t
    have := h t (by cases t <;> simp [alleAntragsteile])
    simpa using this
  · intro h t _
    simp [h t]

/-- § 10 an einem `stichtag`: ab 10. Dezember 2022 alle zehn Ziffern, ab 30. April 2019 ohne das Kinderschutzkonzept (Z 10),
    davor `none` (nicht gelesen). -/
def fehlendAm (stichtag : Datum) (a : Antrag) : Option (List Antragsteil) :=
  if Datum.le ⟨2022, 12, 10⟩ stichtag then some (fehlend a)
  else if Datum.le ⟨2019, 4, 30⟩ stichtag then some ((fehlend a).filter (fun t => t != .kinderschutzkonzept))
  else none

/-- Beispiel: ein vollständiger Antrag mit Mietvertrag. -/
def musterAntrag : Antrag :=
  { beigelegt := fun _ => true, businessplanJahre := 3, bestandvertrag := true, abschriftMitLangemRecht := true }

example : antragVollstaendig musterAntrag = true := by decide

/-- Ohne Abschrift des Bestandvertrages fehlt Z 2, mit einem Businessplan über zwei Jahre Z 9. -/
example : fehlend { musterAntrag with abschriftMitLangemRecht := false, businessplanJahre := 2 } =
    [.rechtsverhaeltnisse, .businessplan] := by decide

/-- **Satz (Kinderschutzkonzept):** Ein Antrag ohne Z 10 war am 9. Dezember 2022 vollständig, am 10. nicht mehr. -/
theorem kinderschutzkonzept_stichtag :
    let a : Antrag := { musterAntrag with beigelegt := fun t => t != .kinderschutzkonzept }
    fehlendAm ⟨2022, 12, 9⟩ a = some [] ∧ fehlendAm ⟨2022, 12, 10⟩ a = some [.kinderschutzkonzept] ∧
    fehlendAm ⟨2019, 4, 29⟩ a = none := by decide

/-! ## Anzeige- und Meldepflichten (§ 8) -/

/-- § 8 Abs 1 und 3: Ereignisse, an die eine Anzeige oder Meldung anknüpft. -/
inductive Ereignis where
  /-- Schließung ab dem Tag `beginn`; `ende` ist der erste Tag, an dem wieder offen ist; `none` heißt dauernd. -/
  | schliessung (beginn : Datum) (ende : Option Datum)
  | bezeichnungGeaendert
  | insolvenzEroeffnungsverfahren
  | traegerGeaendert
  | leitungGeaendert
  /-- § 8 Abs 3: Verdacht, dass betreute Kinder misshandelt, gequält oder vernachlässigt wurden, sexuelle Übergriffe
      stattgefunden haben oder ihr Wohl in anderer Weise gefährdet ist. -/
  | verdachtKindeswohl
  deriving DecidableEq, Repr

/-- § 8 Abs 1: „Jede die Dauer von zwei Monaten überschreitende oder dauernde Schließung“. Eine befristete Schließung
    überschreitet zwei Monate, wenn der erste Tag des Wiederbetriebs nach dem Tag liegt, der zwei Monate nach dem ersten
    geschlossenen Tag kommt (**Lesart** der Monatszählung, `Datum.plusMonate`). -/
def anzeigepflichtig : Ereignis → Bool
  | .schliessung _ none => true
  | .schliessung b (some e) => Datum.lt (Datum.plusMonate b 2) e
  | _ => true

/-- **Satz (Grenze der zwei Monate):** Geschlossen ab 1. März und am 1. Mai wieder offen sind es zwei Monate (keine Anzeige), erst am 2. Mai wieder offen mehr. -/
theorem schliessung_zwei_monate_grenze :
    anzeigepflichtig (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 1⟩)) = false ∧
    anzeigepflichtig (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 5, 2⟩)) = true ∧
    anzeigepflichtig (.schliessung ⟨2027, 3, 1⟩ none) = true := by decide

/-- § 8 Abs 1 und 3: wer anzeigen oder melden muss. -/
inductive Person where
  | traeger
  | organ
  | leitung
  | betreuungsperson
  deriving DecidableEq, Repr

/-- § 8 Abs 1 („von der Trägerin oder vom Träger“) und Abs 3 (Träger, Organe, Leitung und Betreuungspersonen). Ein Ereignis, das
    nicht anzeigepflichtig ist (kurze Schließung), verpflichtet niemanden. -/
def meldepflichtig (p : Person) (e : Ereignis) : Bool :=
  anzeigepflichtig e && (e == .verdachtKindeswohl || p == .traeger)

/-- **Satz:** Gemeldet werden muss nur ein anzeigepflichtiges Ereignis: der Verdacht von jeder der vier Personen, alles andere
    nur vom Träger. -/
theorem meldepflichtig_gdw (p : Person) (e : Ereignis) :
    meldepflichtig p e = true ↔ anzeigepflichtig e = true ∧ (e = .verdachtKindeswohl ∨ p = .traeger) := by
  simp [meldepflichtig]

/-- Eine Schließung von einem Tag meldet auch der Träger nicht; den Verdacht meldet auch die Betreuungsperson. -/
example : meldepflichtig .traeger (.schliessung ⟨2027, 3, 1⟩ (some ⟨2027, 3, 2⟩)) = false ∧
    meldepflichtig .betreuungsperson .verdachtKindeswohl = true := by decide

/-- § 8 Abs 1 Satz 2: „Die Anzeige der Änderung der Trägerin oder des Trägers des Kindergartens hat Unterlagen gemäß § 10 Z 2,
    6, 7 und 9 zu enthalten.“ -/
def traegerwechselUnterlagen : List Antragsteil := [.rechtsverhaeltnisse, .eignungPersonal, .konzept, .businessplan]

/-- **Satz:** Die vier Unterlagen sind die Ziffern 2, 6, 7 und 9 der Liste des § 10. -/
theorem traegerwechsel_unterlagen :
    traegerwechselUnterlagen = [1, 5, 6, 8].filterMap (fun i => alleAntragsteile[i]?) := by decide

/-- Folge nach § 8 Abs 2. -/
inductive Wechselfolge where
  | keineUntersagung
  | untersagen
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Wird der Trägerwechsel angezeigt, obwohl die Voraussetzungen nicht gegeben sind, hat die Behörde dies
    festzustellen und den Wechsel zu untersagen. -/
def traegerwechsel : Wertung → Wechselfolge
  | .ja => .keineUntersagung
  | .nein => .untersagen
  | .offen => .offen

example : traegerwechsel .nein = .untersagen ∧ traegerwechsel .ja = .keineUntersagung := by decide

/-! ## Übergang: Kinderschutzkonzept (§ 16 Abs 7) -/

/-- § 16 Abs 7: Für bereits bewilligte Standorte war das Kinderschutzkonzept „bis spätestens 31. Dezember 2023“ zu erstellen und
    umzusetzen. `none`: Der Standort war nicht schon bewilligt, Abs 7 gilt für ihn nicht. Der 31. Dezember 2023 war ein Sonntag;
    ob die Frist sich verschiebt, sagt der Text nicht (**Lesart**): 1. und 2. Jänner 2024 sind `offen`. -/
def kinderschutzkonzeptFristgerecht (bereitsBewilligt : Bool) (umgesetzt : Datum) : Option Wertung :=
  if !bereitsBewilligt then none
  else some (if Datum.le umgesetzt ⟨2023, 12, 31⟩ then .ja else if Datum.le umgesetzt ⟨2024, 1, 2⟩ then .offen else .nein)

/-- **Satz:** Der 31. Dezember 2023 ist fristgerecht, der 2. Jänner 2024 offen, der 3. nicht mehr. -/
theorem kinderschutz_grenze :
    kinderschutzkonzeptFristgerecht true ⟨2023, 12, 31⟩ = some .ja ∧ kinderschutzkonzeptFristgerecht true ⟨2024, 1, 2⟩ = some .offen ∧
    kinderschutzkonzeptFristgerecht true ⟨2024, 1, 3⟩ = some .nein ∧ kinderschutzkonzeptFristgerecht false ⟨2023, 1, 1⟩ = none := by
  decide

end AustrianLawLean.WrKGG.Bewilligung
