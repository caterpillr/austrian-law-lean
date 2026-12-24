import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Gläubigerschutzverbände, Schuldenberatung und Verwalterliste (§§ 266 bis 269 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 266 (`NOR40118058`), § 267 (`NOR40118059`), § 268 (`NOR40118060`), § 269 (`NOR40237000`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Vertretung und Akteneinsicht durch einen Gläubigerschutzverband (§ 253) in `IO.InsolvenzVerfahrensregeln`, Vertretung durch die Schuldenberatung (§ 192) in `IO.PrivatinsolvenzEigenverwaltung`, Auswahl des Verwalters (§ 80a) in `IO.Verwalterbestellung`.

* **§ 266:** Vereine, die Gläubiger schützen, bekommen eine Sonderstellung durch Verordnung. Sie müssen verlässlich sein, in ganz Österreich arbeiten und dürfen keinen Gewinn wollen.
* **§ 267:** Eine Schuldenberatungsstelle wird mit Bescheid anerkannt. Sie muss unter anderem gratis beraten, genug Arbeit für „mindestens drei Schuldenberater“ haben und das „seit mindestens zwei Jahren“ erfolgreich tun. Fällt etwas weg, wird die Anerkennung entzogen.
* **§ 267 Abs 6:** Anerkennung und Entzug wirken „mit dem Ablauf des Tages der Kundmachung“ in der Ediktsdatei.
* **§ 268:** Das Zeichen „Staatlich anerkannte Schuldenberatung“ mit dem Bundeswappen dürfen nur anerkannte Stellen und ihr Dachverband führen. Alle anderen riskieren eine Strafe bis 3000 Euro.
* **§ 269:** Wer Insolvenzen verwalten will, trägt sich selbst in eine öffentliche Liste ein. Wer die Gebühr trotz Hinweis nicht zahlt, fliegt heraus.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: §§ 266 bis 269 je 0/0 (früher §§ 11, 12, 12a, 15 IEG), Suche in den Entscheidungstexten ohne Aussage zu diesen Bestimmungen; VwGH und VfGH je 0.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: Die vier Bestimmungen übernehmen §§ 11, 12, 12a und 15 des Insolvenzrechtseinführungsgesetzes. Frühere Anerkennungen gelten weiter (§ 274, `NOR40118063`).

## Befunde

* **Wer Geld verlangt, ist keine staatlich anerkannte Schuldenberatung** (`io_schuldenberatung_anerkennung`).
* **Mit dem Bundeswappen werben kostet** (`io_schuldenberatung_zeichen`).

## Auslegung

* **Verlässlich, zahlreich, erfolgreich:** Das bewertet die Behörde; hier sind es Eingaben.
* **Zwei Jahre:** Sie müssen im Modell am Tag der Entscheidung voll sein.
* **Sechs Monate** (§ 266 Abs 3): Die Verordnung für einen neuen Verband gilt im Modell genau sechs Monate nach ihrer Kundmachung.
* **Dachverband ohne Zusatz** (§ 268 Abs 2 und 3): Er darf das Zeichen führen, aber nicht so. Bestraft wird, wer es führt, „ohne dazu berechtigt zu sein (Abs. 2)“. Ob das nur Fremde meint oder auch den Dachverband, der den Zusatz weglässt, ist nicht geklärt: `offen`.
* **Zahlung am letzten Tag:** Wer die Gebühr am letzten Tag der gesetzten Frist zahlt, bleibt in der Liste.

## Zeitlicher Bereich

* §§ 266 bis 268 gelten seit 1. Juli 2010, § 269 in dieser Fassung seit 17. Juli 2021 (§ 283 Abs 1, `NOR40237003`); neu sind dort Angaben zu Gesellschaften.

## Nicht modelliert

* Welche Verbände und Stellen anerkannt sind (sie stehen in Verordnungen und in der Ediktsdatei), Höhe der Gebühr, Statistik der Schuldenberatungsstellen, Datenschutz und Haftung (§ 89e GOG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 266, 267, 268, 269 IO (Gläubigerschutzverbände, anerkannte Schuldenberatung, Schuldenberatungszeichen, Liste der Insolvenzverwalter) | `io_glaeubigerschutzverband`, `io_schuldenberatung_anerkennung`, `io_schuldenberatung_wirksam`, `io_schuldenberatung_zeichen`, `io_verwalterliste`

namespace AustrianLawLean.IO.InsolvenzVerbaende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Gläubigerschutzverbände (§ 266) -/

/-- Ein Verein, der Gläubiger schützen will. -/
structure Verein where
  /-- Es gibt Bedarf für einen weiteren Verband. -/
  bedarf : Wertung
  /-- Er ist verlässlich und kann die Aufgaben erfüllen. -/
  verlaesslich : Wertung
  /-- Er arbeitet in ganz Österreich. -/
  oesterreichweit : Bool
  /-- Er will Gewinn machen. -/
  gewinn : Bool
  /-- Er hat zahlreiche Mitglieder. -/
  vieleMitglieder : Wertung
  /-- Seine Mitglieder vertreten selbst viele Gläubiger und wollen keinen Gewinn. -/
  mitgliederVertretenViele : Wertung
  deriving DecidableEq, Repr

/-- § 266 Abs 2: Erfüllt er selbst die Voraussetzungen? Fallen sie weg, ist ihm das Vorrecht zu entziehen (Abs 5).
    * @key p266/abs2 -/
def Verein.geeignet (v : Verein) : Wertung :=
  v.verlaesslich.und ((Wertung.ofBool (v.oesterreichweit && !v.gewinn)).und (v.vieleMitglieder.oder v.mitgliederVertretenViele))

/-- § 266 Abs 1: Ist ihm die Sonderstellung mit Verordnung zuzuerkennen? `antrag`: Er hat sie beantragt. Fehlt nur der Bedarf, hat er keinen Anspruch darauf (`nichtGeregelt`).
    * @key p266/abs1
    * @nicht-modelliert p266/abs4: Erlöschen durch Auflösung.
    * @nicht-modelliert p266/abs5: Entziehung mit Verordnung. -/
def Verein.bevorrechten (v : Verein) (antrag : Bool) : Ausgang :=
  if !antrag || v.geeignet = .nein then .ausgeschlossen else folgeWenn (v.bedarf.und v.geeignet)

/-- § 266 Abs 3: Ab wann hat ein neuer Verband die Sonderstellung? `kundmachung`: Tag, an dem die Verordnung kundgemacht wird.
    * @key p266/abs3 -/
def bevorrechtetAb (kundmachung : Datum) : Datum := kundmachung.plusMonate 6

/-- Ein neuer Verband muss nach der Verordnung noch sechs Monate warten. Ein Inkassobüro, das Gewinn machen will, bekommt sie nie. -/
theorem io_glaeubigerschutzverband :
    let v : Verein := ⟨.ja, .ja, true, false, .ja, .nein⟩
    bevorrechtetAb ⟨2027, 1, 15⟩ = ⟨2027, 7, 15⟩ ∧ v.bevorrechten true = .besteht ∧ v.bevorrechten false = .ausgeschlossen ∧ ({ v with bedarf := .nein }).bevorrechten true = .nichtGeregelt ∧ ({ v with bedarf := .offen }).bevorrechten true = .offen ∧ ({ v with verlaesslich := .offen }).bevorrechten true = .offen ∧ ({ v with gewinn := true }).bevorrechten true = .ausgeschlossen ∧ ({ v with gewinn := true }).geeignet = .nein ∧ ({ v with oesterreichweit := false }).geeignet = .nein ∧ ({ v with verlaesslich := .nein }).geeignet = .nein ∧
    ({ v with vieleMitglieder := .nein }).geeignet = .nein ∧ ({ v with vieleMitglieder := .nein, mitgliederVertretenViele := .ja }).geeignet = .ja ∧ ({ v with vieleMitglieder := .offen }).geeignet = .offen := by
  decide

/-! ## Anerkannte Schuldenberatung (§ 267) -/

/-- Eine Schuldenberatungsstelle. -/
structure Beratungsstelle where
  /-- Sie will Gewinn machen. -/
  gewinn : Bool
  /-- Sie berät kostenlos. -/
  gratis : Bool
  /-- Sie ist verlässlich, finanziell abgesichert und auf Dauer angelegt. -/
  verlaesslich : Wertung
  /-- So viele Berater hat sie im Schnitt des Geschäftsjahres ganztägig zu tun. -/
  berater : Nat
  /-- Sie ist zeitgemäß organisiert (Qualitätsmanagement). -/
  organisiert : Wertung
  /-- Seit diesem Tag berät sie Schuldner kostenlos. -/
  taetigSeit : Datum
  /-- Sie tut das mit Erfolg. -/
  erfolgreich : Wertung
  deriving DecidableEq, Repr

/-- § 267 Abs 1: Ist sie auf ihren Antrag anzuerkennen? `tag`: Tag der Entscheidung.
    * @key p267/abs1
    * @nicht-modelliert p267/abs2: Pflichten der anerkannten Stelle (Einsicht für den Dachverband, Daten, Zeichen). -/
def Beratungsstelle.anerkennen (b : Beratungsstelle) (tag : Datum) : Ausgang :=
  let w := (Wertung.ofBool (!b.gewinn && b.gratis && decide (3 ≤ b.berater) && Datum.le (b.taetigSeit.plusJahre 2) tag)).und (b.verlaesslich.und (b.organisiert.und b.erfolgreich))
  if w = .nein then .ausgeschlossen else folgeWenn w

/-- § 267 Abs 3: Ist ihr die Anerkennung zu entziehen? `pflichtVerletzt`: Sie verletzt eine Pflicht des Abs 2, führt etwa das Zeichen nicht.
    * @key p267/abs3/satz1
    * @nicht-modelliert p267/abs3/satz2: Bericht des Dachverbands.
    * @nicht-modelliert p267/abs4: Erlöschen durch Auflösung.
    * @nicht-modelliert p267/abs5: Mitteilung an das Ministerium. -/
def Beratungsstelle.entziehen (b : Beratungsstelle) (tag : Datum) (pflichtVerletzt : Wertung) : Ausgang :=
  folgeWenn (pflichtVerletzt.oder (match b.anerkennen tag with | .besteht => .nein | .offen => .offen | _ => .ja))

/-- Die Stelle berät seit 1. März 2025 gratis, mit drei Vollzeitkräften. Vor dem 1. März 2027 ist es zu früh. Wer Geld verlangt, wird nicht anerkannt und verliert eine Anerkennung wieder. -/
theorem io_schuldenberatung_anerkennung :
    let b : Beratungsstelle := ⟨false, true, .ja, 3, .ja, ⟨2025, 3, 1⟩, .ja⟩
    let t : Datum := ⟨2027, 3, 1⟩
    b.anerkennen t = .besteht ∧ b.anerkennen ⟨2027, 2, 28⟩ = .ausgeschlossen ∧ ({ b with gratis := false }).anerkennen t = .ausgeschlossen ∧ ({ b with gewinn := true }).anerkennen t = .ausgeschlossen ∧ ({ b with berater := 2 }).anerkennen t = .ausgeschlossen ∧ ({ b with verlaesslich := .nein }).anerkennen t = .ausgeschlossen ∧ ({ b with organisiert := .nein }).anerkennen t = .ausgeschlossen ∧ ({ b with erfolgreich := .offen }).anerkennen t = .offen ∧
    b.entziehen t .nein = .nichtGeregelt ∧ b.entziehen t .ja = .besteht ∧ ({ b with gratis := false }).entziehen t .nein = .besteht ∧ ({ b with verlaesslich := .offen }).entziehen t .nein = .offen := by
  decide

/-- § 267 Abs 6: Ist die Stelle an diesem Tag anerkannt? `erteilt`, `entzogen`: Tage, an denen das in der Ediktsdatei kundgemacht wurde.
    * @key p267/abs6 -/
def anerkanntAm (erteilt : Datum) (entzogen : Option Datum) (tag : Datum) : Bool := Datum.lt erteilt tag && entzogen.all fun e => Datum.le tag e

/-- Am Tag der Kundmachung selbst ändert sich noch nichts. -/
theorem io_schuldenberatung_wirksam :
    let e : Datum := ⟨2027, 4, 5⟩
    let z := some (⟨2029, 9, 3⟩ : Datum)
    anerkanntAm e z ⟨2027, 4, 5⟩ = false ∧ anerkanntAm e z ⟨2027, 4, 6⟩ = true ∧ anerkanntAm e z ⟨2029, 9, 3⟩ = true ∧ anerkanntAm e z ⟨2029, 9, 4⟩ = false ∧ anerkanntAm e none ⟨2035, 1, 1⟩ = true := by
  decide

/-! ## Das Zeichen (§ 268) -/

/-- Wer das Schuldenberatungszeichen führt. -/
inductive Fuehrender where
  /-- Eine Schuldenberatungsstelle. `anerkannt`: Sie ist an dem Tag anerkannt. -/
  | stelle (anerkannt : Bool)
  /-- Der Dachverband der Schuldenberatungsstellen. `zusatz`: Er fügt an, dass er der Dachverband ist. -/
  | dachverband (zusatz : Bool)
  /-- Jemand anderer, etwa ein gewerblicher Schuldenregulierer. -/
  | andere
  deriving DecidableEq, Repr

/-- § 268 Abs 2: Darf er das Zeichen so führen?
    * @nicht-modelliert p268/abs1: Aussehen des Zeichens (Anlage A).
    * @key p268/abs2 -/
def Fuehrender.darfFuehren : Fuehrender → Ausgang
  | .stelle true | .dachverband true => .besteht
  | .stelle false | .dachverband false | .andere => .ausgeschlossen

/-- Welche Strafe nach § 268 droht. -/
inductive Strafe where
  /-- Keine. -/
  | keine
  /-- Eine Geldstrafe bis zu so vielen Euro. -/
  | bis (euro : Nat)
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 268 Abs 3: Welche Strafe droht ihm höchstens? `strengerStrafbar`: Die Tat ist gerichtlich strafbar, etwa als Betrug, oder nach einer anderen Verwaltungsvorschrift strenger bedroht; dann keine nach § 268. Beim Dachverband ohne Zusatz ist es offen (siehe Kopf).
    * @key p268/abs3 -/
def Fuehrender.hoechststrafe (f : Fuehrender) (strengerStrafbar : Bool) : Strafe := match f with
  | .stelle false | .andere => if strengerStrafbar then .keine else .bis 3000
  | .dachverband false => if strengerStrafbar then .keine else .offen
  | .stelle true | .dachverband true => .keine

/-- Eine Firma, die gegen Geld berät und mit dem Zeichen wirbt, riskiert bis zu 3000 Euro. Betrügt sie dabei, gilt nur das Strafgesetzbuch. -/
theorem io_schuldenberatung_zeichen :
    let alle : List Fuehrender := [.stelle true, .stelle false, .dachverband true, .dachverband false, .andere]
    alle.map (·.darfFuehren) = [.besteht, .ausgeschlossen, .besteht, .ausgeschlossen, .ausgeschlossen] ∧ alle.map (·.hoechststrafe false) = [.keine, .bis 3000, .keine, .offen, .bis 3000] ∧ alle.map (·.hoechststrafe true) = [.keine, .keine, .keine, .keine, .keine] := by
  decide

/-! ## Liste der Insolvenzverwalter (§ 269) -/

/-- Der Zahlungsauftrag für die Gebühr. -/
structure Zahlungsauftrag where
  /-- Letzter Tag zum Zahlen. -/
  bis : Datum
  /-- Darin steht, dass man sonst aus der Liste gelöscht wird. -/
  hinweis : Bool
  /-- Tag der Zahlung. -/
  bezahlt : Option Datum
  deriving DecidableEq, Repr

/-- § 269 Abs 2: Ist der Eintrag am Tag `tag` von Amts wegen zu löschen? `gegenstandslos`: Er ist überholt, etwa weil der Verwalter gestorben ist.
    * @nicht-modelliert p269/abs1: Angaben in der Liste.
    * @key p269/abs2
    * @nicht-modelliert p269/abs3: Eintragung und Änderung durch den Verwalter selbst.
    * @nicht-modelliert p269/abs4: Verweis auf § 89e GOG. -/
def eintragLoeschen (gegenstandslos : Wertung) (z : Option Zahlungsauftrag) (tag : Datum) : Ausgang :=
  folgeWenn (gegenstandslos.oder (.ofBool (z.any fun a => a.hinweis && Datum.lt a.bis tag && !(a.bezahlt.any fun b => Datum.le b a.bis))))

/-- Zahlbar bis 30. April 2027: Wer am 30. zahlt, bleibt. Wer am 1. Mai zahlt, ist zu löschen, wenn der Hinweis dabei war. -/
theorem io_verwalterliste :
    let z := fun h b => some (⟨⟨2027, 4, 30⟩, h, b⟩ : Zahlungsauftrag)
    let t : Datum := ⟨2027, 5, 1⟩
    eintragLoeschen .nein (z true none) t = .besteht ∧ eintragLoeschen .nein (z true none) ⟨2027, 4, 30⟩ = .nichtGeregelt ∧ eintragLoeschen .nein (z true (some ⟨2027, 4, 30⟩)) t = .nichtGeregelt ∧ eintragLoeschen .nein (z true (some t)) t = .besteht ∧ eintragLoeschen .nein (z false none) t = .nichtGeregelt ∧ eintragLoeschen .nein none t = .nichtGeregelt ∧ eintragLoeschen .ja none t = .besteht ∧ eintragLoeschen .offen none t = .offen := by
  decide

end AustrianLawLean.IO.InsolvenzVerbaende
