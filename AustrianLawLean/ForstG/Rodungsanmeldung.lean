import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Forstgesetz 1975: Anmeldepflichtige Rodung bis 1 000 m² (§ 17a)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975, Gesetzesnummer `10010371`:
§ 17a (`NOR40152118`), seit 21. Juni 2013. Frühere Fassungen: `NOR40044343` (27. August 2003 bis 20. Juni 2013, Abs 1 bis 3 gleich
lautend, ohne Abs 4) und `NOR40029314` (bis 26. August 2003, Abs 1 Z 3 nennt „§ 17 Abs. 3“), beide gelesen. § 91 Abs 2
(`NOR12132222`).

## Geltungsbeginn

`anmeldung` gibt für ein Einlangen vor dem 27. August 2003 `none`, `wiederbewaldungRechtzeitig` für Anmeldungen vor dem 21. Juni
2013 `none` (Abs 4 gab es nicht).

Zitate:
* **§ 17a Abs 1 ForstG:** „Einer Rodungsbewilligung bedarf es nicht, wenn 1. die Rodungsfläche ein Ausmaß von 1 000 m² nicht
  übersteigt und 2. der Antragsberechtigte das Rodungsvorhaben unter Anschluss der in § 19 Abs. 2 genannten Unterlagen bei der
  Behörde anmeldet und 3. die Behörde dem Anmelder nicht innerhalb von sechs Wochen ab Einlangen der Anmeldung mitteilt, dass die
  Rodung aus Rücksicht auf das öffentliche Interesse an der Walderhaltung ohne Erteilung einer Rodungsbewilligung nach § 17 nicht
  durchgeführt werden darf. § 91 Abs. 2 gilt sinngemäß.“
* **§ 17a Abs 2 ForstG:** „In das Flächenausmaß einer angemeldeten Rodung einzurechnen sind alle an die zur Rodung angemeldete
  Fläche unmittelbar angrenzenden und für den selben Zweck nach Abs. 1 durchgeführten Rodungen, sofern diese nicht länger als zehn
  Jahre zurückliegen.“
* **§ 17a Abs 3 ForstG:** „Die Gültigkeit der Anmeldung erlischt, wenn die angemeldete Rodung nicht innerhalb eines Jahres ab
  Einlangen der Anmeldung bei der Behörde durchgeführt wird.“
* **§ 17a Abs 4 ForstG:** „Im Falle der Anmeldung einer befristeten Rodung im Sinne des § 18 Abs. 4, die nach Abs. 1 Z 3
  durchgeführt werden darf, ist die Waldfläche vom Rodungsberechtigten bis spätestens fünf Jahre nach Ablauf der in der Anmeldung
  angeführten Frist im Sinne des § 13 wiederzubewalden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 30. Dezember 2026 auf der RIS-Webseite (Norm „ForstG 1975 §17a“): VwGH 13 Treffer, OGH keiner. Inhalt in eigenen
Worten:

* VwGH 2003/10/0226 (`ECLI:AT:VWGH:2006:2003100226.X02`): Die Mitteilung, dass ohne Bewilligung nicht gerodet werden darf, ist
  kein Bescheid. Nach demselben Erkenntnis (`ECLI:AT:VWGH:2006:2003100226.X04`) ist die Ausnahme vom Bewilligungserfordernis
  bei Vorliegen aller Voraussetzungen unmittelbar gesetzlich.
* VwGH 2016/10/0040 (`ECLI:AT:VWGH:2016:RA2016100040.L01`): Ob ein Behördenschreiben eine solche Mitteilung ist, hängt vom
  Einzelfall ab. Die Mitteilung ist deshalb eine Eingabe.
* VwGH 2006/10/0259 (`ECLI:AT:VWGH:2007:2006100259.X04`): Der Nachbar kann über eine angemeldete Rodung kein Rodungsverfahren
  verlangen.

Zu den Lesarten 1 bis 4 wurde in den gelesenen Texten nichts gefunden.

## Lesarten

1. **Zehn Jahre** (Abs 2) werden zum Tag des Einlangens gemessen: Eine frühere Rodung zählt, wenn das Einlangen nicht nach dem
   zehnten Jahrestag liegt.
2. **Sechs Wochen** sind eine Frist der Behörde (`GrundverkehrFrist.behoerdenfrist`, Verschiebung an freien Tagen offen, Frühjahr
   2020 mit den Verlängerungen). Verlängert die Behörde sie nach § 91 Abs 2, gilt der verlängerte Tag.
3. **Ein Jahr** (Abs 3) ist eine Frist für eine Handlung des Anmelders: fällt ihr Ende auf einen freien Tag, ist der Zeitraum bis
   zum nächsten Werktag offen (`GrundverkehrFrist.endeAvgOderArt5`).
4. Teilt die Behörde nach Ablauf der sechs Wochen mit, dass nicht gerodet werden darf, sagt § 17a nichts mehr dazu; die
   Anmeldung bleibt nach Abs 1 wirksam.

## Nicht modelliert

Die Unterlagen nach § 19 Abs 2 im Einzelnen und die Antragsberechtigten nach § 19 Abs 1 (Eingaben), die Wiederbewaldung nach § 13
selbst, die Ersatzleistung, Strafen (§ 174 Abs 1 lit a Z 6a), andere Bewilligungen (Raumordnung, Naturschutz), in der Kampfzone des Waldes die
Bewilligung nach § 25 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17a ForstG (Rodung bis 1 000 m² ohne Bewilligung: Anmeldung, sechs Wochen, Zusammenrechnung, ein Jahr) | `flaeche_tausend`, `forstg_schweigen_erlaubt`, `mitteilung_sperrt`

namespace AustrianLawLean.ForstG.Rodungsanmeldung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist endeAvgOderArt5)

/-- Eine frühere, unmittelbar angrenzende, für denselben Zweck nach Abs 1 durchgeführte Rodung. -/
structure FruehereRodung where
  flaecheM2 : Nat
  datum : Datum
  deriving DecidableEq, Repr

/-- § 17a Abs 2 ForstG: Das Flächenausmaß mit den angrenzenden Rodungen, die nicht länger als zehn Jahre zurückliegen.
    @key 10010371/p17a/abs2 -/
def flaecheMitFrueheren (einlangen : Datum) (flaecheM2 : Nat) (fruehere : List FruehereRodung) : Nat :=
  flaecheM2 + ((fruehere.filter (fun f => Datum.le einlangen (Datum.plusJahre f.datum 10))).map (·.flaecheM2)).sum

/-- Die Lage nach § 17a. -/
inductive Status where
  /-- Mehr als 1 000 m², keine taugliche Anmeldung oder eine rechtzeitige Mitteilung: Ohne Bewilligung nach § 17 darf nicht
      gerodet werden. -/
  | bewilligungNoetig
  /-- Die sechs Wochen laufen noch. -/
  | abwarten
  /-- Keine Rodungsbewilligung nötig (andere Verbote bleiben; in der Kampfzone die Bewilligung nach § 25 Abs 2). -/
  | ohneBewilligung
  /-- Das Jahr ist vorbei, ohne dass gerodet wurde (nach der Frist zur Entscheidung). -/
  | erloschen
  | offen
  deriving DecidableEq, Repr

/-- Die Anmeldung. -/
structure Anmeldung where
  flaecheM2 : Nat
  fruehere : List FruehereRodung
  einlangen : Datum
  /-- § 17a Abs 1 Z 2: antragsberechtigt und mit den Unterlagen nach § 19 Abs 2 angemeldet. -/
  ordnungsgemaess : Wertung
  /-- § 91 Abs 2 sinngemäß: durch Bescheid verlängerte Frist der Behörde. -/
  verlaengertBis : Option Datum
  /-- Tag, an dem die Behörde mitteilt, dass ohne Bewilligung nicht gerodet werden darf; `none`: keine Mitteilung. -/
  mitteilung : Option Datum
  deriving DecidableEq, Repr

/-- § 17a Abs 1 und 3 ForstG: Die Lage am Tag `tag`, wenn bis dahin nicht gerodet wurde. `none`: Einlangen vor dem 27. August
    2003.
    @key 10010371/p17a/abs1/z1
    @key 10010371/p17a/abs1/z2
    @key 10010371/p17a/abs1/z3
    @key 10010371/p17a/abs1/satz1
    @key 10010371/p17a/abs1/z3/satz2
    @key 10010371/p17a/abs3 -/
def anmeldung (a : Anmeldung) (tag : Datum) : Option Status :=
  if Datum.lt a.einlangen ⟨2003, 8, 27⟩ then none
  else if 1000 < flaecheMitFrueheren a.einlangen a.flaecheM2 a.fruehere then some .bewilligungNoetig
  else
    match a.ordnungsgemaess with
    | .nein => some .bewilligungNoetig
    | o =>
      let basis := Datum.plusTage a.einlangen 42
      let ende := match a.verlaengertBis with
        | some v => if Datum.lt v basis then basis else v
        | none => basis
      let nach : Status :=
        match behoerdenfrist a.einlangen ende tag with
        | .ja => .abwarten
        | .offen => .offen
        | .nein =>
          match (endeAvgOderArt5 (Datum.plusJahre a.einlangen 1)).rechtzeitig tag.toTag with
          | .ja => .ohneBewilligung
          | .nein => .erloschen
          | .offen => .offen
      let s : Status :=
        match a.mitteilung with
        | none => nach
        | some m =>
          match behoerdenfrist a.einlangen ende m with
          | .ja => .bewilligungNoetig
          | .nein => nach
          | .offen => .offen
      some (if o = .offen && s != .bewilligungNoetig && s != .abwarten then .offen else s)

/-- § 17a Abs 4 ForstG: Ist die Wiederbewaldung der befristeten Rodung am Tag `wiederbewaldet` rechtzeitig, wenn die in der
    Anmeldung angeführte Frist am `ablauf` abgelaufen ist? `none`: Anmeldung vor dem 21. Juni 2013 (Abs 4 gab es nicht).
    @key 10010371/p17a/abs4 -/
def wiederbewaldungRechtzeitig (einlangen ablauf wiederbewaldet : Datum) : Option Wertung :=
  if Datum.lt einlangen ⟨2013, 6, 21⟩ then none
  else some ((endeAvgOderArt5 (Datum.plusJahre ablauf 5)).rechtzeitig wiederbewaldet.toTag)

/-- Eine ordnungsgemäße Anmeldung über 800 m² am 2. März 2026. -/
def beispiel : Anmeldung := ⟨800, [], ⟨2026, 3, 2⟩, .ja, none, none⟩

/-! ## Sätze -/

/-- Schweigt die Behörde, so darf nach sechs Wochen (ab dem 14. April 2026) ohne Bewilligung gerodet werden, vorher nicht. -/
theorem forstg_schweigen_erlaubt :
    anmeldung beispiel ⟨2026, 4, 13⟩ = some .abwarten ∧ anmeldung beispiel ⟨2026, 4, 14⟩ = some .ohneBewilligung := by
  decide +kernel

/-- Eine Mitteilung innerhalb der sechs Wochen sperrt, eine spätere nicht. -/
theorem mitteilung_sperrt :
    anmeldung { beispiel with mitteilung := some ⟨2026, 4, 13⟩ } ⟨2026, 6, 1⟩ = some .bewilligungNoetig ∧
    anmeldung { beispiel with mitteilung := some ⟨2026, 4, 14⟩ } ⟨2026, 6, 1⟩ = some .ohneBewilligung := by decide +kernel

/-- Verlängert die Behörde die Frist bis zum 29. Mai 2026, muss bis dahin gewartet werden. -/
theorem verlaengerung_wartet :
    anmeldung { beispiel with verlaengertBis := some ⟨2026, 5, 29⟩ } ⟨2026, 5, 29⟩ = some .abwarten ∧
    anmeldung { beispiel with verlaengertBis := some ⟨2026, 5, 29⟩ } ⟨2026, 5, 30⟩ = some .ohneBewilligung ∧
    anmeldung { beispiel with verlaengertBis := some ⟨2026, 3, 9⟩ } ⟨2026, 3, 10⟩ = some .abwarten := by decide +kernel

/-- Die Anmeldung gilt ein Jahr: am 2. März 2027 (Dienstag) noch, am 3. März nicht mehr. -/
theorem ein_jahr :
    anmeldung beispiel ⟨2027, 3, 2⟩ = some .ohneBewilligung ∧ anmeldung beispiel ⟨2027, 3, 3⟩ = some .erloschen := by
  decide +kernel

/-- 1 000 m² sind noch anmeldbar, 1 001 m² nicht; eine angrenzende Rodung für denselben Zweck zählt bis zum zehnten Jahrestag
    mit. -/
theorem flaeche_tausend :
    anmeldung { beispiel with flaecheM2 := 1000 } ⟨2026, 5, 4⟩ = some .ohneBewilligung ∧
    anmeldung { beispiel with flaecheM2 := 1001 } ⟨2026, 5, 4⟩ = some .bewilligungNoetig ∧
    anmeldung { beispiel with fruehere := [⟨201, ⟨2016, 3, 2⟩⟩] } ⟨2026, 5, 4⟩ = some .bewilligungNoetig ∧
    anmeldung { beispiel with fruehere := [⟨201, ⟨2016, 3, 1⟩⟩] } ⟨2026, 5, 4⟩ = some .ohneBewilligung := by decide +kernel

/-- Ist offen, ob ordnungsgemäß angemeldet wurde, ergibt das Modell nie „ohne Bewilligung“; ohne ordnungsgemäße Anmeldung
    braucht es die Bewilligung. -/
theorem ohne_unterlagen :
    anmeldung { beispiel with ordnungsgemaess := .offen } ⟨2026, 5, 4⟩ = some .offen ∧
    anmeldung { beispiel with ordnungsgemaess := .nein } ⟨2026, 5, 4⟩ = some .bewilligungNoetig ∧
    anmeldung { beispiel with einlangen := ⟨2003, 8, 26⟩ } ⟨2003, 12, 1⟩ = none := by decide +kernel

/-- Mehr als 1 000 m² brauchen immer die Bewilligung (seit dem 27. August 2003). -/
theorem ueber_tausend (a : Anmeldung) (tag : Datum) (h : Datum.lt a.einlangen ⟨2003, 8, 27⟩ = false)
    (hf : 1000 < flaecheMitFrueheren a.einlangen a.flaecheM2 a.fruehere) : anmeldung a tag = some .bewilligungNoetig := by
  simp [anmeldung, h, hf]

/-- Wiederbewaldung der befristeten Rodung: bis zum fünften Jahrestag des Fristablaufs. -/
theorem wiederbewaldung_fuenf_jahre :
    wiederbewaldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2032, 3, 2⟩ = some .ja ∧
    wiederbewaldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2032, 3, 3⟩ = some .nein ∧
    wiederbewaldungRechtzeitig ⟨2013, 6, 20⟩ ⟨2014, 3, 2⟩ ⟨2015, 3, 2⟩ = none := by decide +kernel

end AustrianLawLean.ForstG.Rodungsanmeldung
