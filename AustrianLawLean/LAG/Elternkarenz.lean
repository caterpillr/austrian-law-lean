import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.MSchG.AdoptionKarenzRechte15c
import AustrianLawLean.MSchG.KarenzSchutz
import AustrianLawLean.MSchG.Meldungen
import AustrianLawLean.VKG.Karenz

/-!
# Landarbeitsgesetz 2021: Freistellung zur Geburt und Elternkarenz (§§ 34 bis 43 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 34 (`NOR40232653`), § 35 (`NOR40255855`), § 36 (`NOR40255856`), § 37 (`NOR40255857`), § 38 (`NOR40232657`), § 39 (`NOR40232658`), § 40 (`NOR40232659`), § 41 (`NOR40232660`), § 42 (`NOR40232661`), § 43 (`NOR40268868`).

Zitate:
* **§ 34 Abs 1 LAG:** „ist dem Arbeitnehmer auf sein Verlangen für den Zeitraum von der Geburt seines Kindes bis zum Ablauf des Beschäftigungsverbotes der Mutter nach der Geburt des Kindes […] Freistellung in der Dauer von einem Monat zu gewähren, wenn er mit dem Kind im gemeinsamen Haushalt lebt.“
* **§ 35 Abs 1a Satz 1 LAG:** „Abweichend von Abs. 1 hat die Arbeitnehmerin bzw. der Arbeitnehmer Anspruch auf Karenz bis zur Vollendung des 24. Lebensmonats des Kindes, wenn sie bzw. er im Zeitpunkt der Meldung alleinerziehend ist.“
* **§ 40 Abs 1 LAG:** „Arbeitnehmerinnen und Arbeitnehmer, die Karenz nach den §§ 35, 36, 38 oder 39 im ersten Lebensjahr des Kindes in Anspruch nehmen, können nicht gekündigt und nur aus den in § 109 Abs. 2 ausdrücklich angeführten Gründen nach Zustimmung des Gerichtes entlassen werden.“
* **§ 430 Abs 8 Satz 2 LAG** (sinngemäß): Die neuen Fassungen der §§ 35 Abs 1, 1a und 8, 36 Abs 1 und 2, 37 Abs 1, 3, 4 und 7, 43 Abs 1 und 1a, 49 Abs 1 und 2 und 53 Abs 1 gelten für Eltern, deren Kinder ab dem 1. November 2023 geboren, adoptiert oder in unentgeltliche Pflege genommen werden.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurde „LAG §34“ bis „LAG §43“ (Justiz, erste 10 Treffer). Treffer gab es zu § 34 (2) und § 37 (1); sie stammen aus den Jahren 1963 bis 2017 und meinen die Zählung eines Vorgängergesetzes. Keiner ist eingeflossen.

## Vergleich mit VKG und MSchG

§§ 35 und 36 stimmen mit §§ 2 und 3 VKG in Dauer, Mindestdauer, Teilung, gleichzeitigem Monat und Meldefristen überein; die Planprüfung ist `VKG.Karenz.pruefung`, die Meldefristen sind `MSchG.Meldungen`. § 40 Abs 2 LAG (Kündigung bei Karenz nach dem ersten Lebensjahr mit vorheriger Zustimmung des Gerichts) hat ein Gegenstück in § 10 Abs 4 MSchG (`MSchG.BefristungEntgelt10.zustimmungNachAbs4`). Abweichend: Bei Karenz im ersten Lebensjahr schließt § 40 Abs 1 LAG die Kündigung ohne Ausnahme aus (`lag_kuendigung_karenz`); § 10 Abs 3 MSchG lässt sie mit Zustimmung des Gerichts zu, etwa bei einer Stilllegung des Betriebs (`MSchG.Mutterschutz.gerichtlicheZustimmungErteilbar`).

## Annahmen und Lesarten

1. **Alte Fälle:** Für Kinder, die vor dem 1. 11. 2023 geboren (adoptiert, in Pflege genommen) wurden, gibt das Modell zu § 35 Abs 1, 1a und 8, § 36 Abs 1 und 2, § 37 Abs 1 und § 43 Abs 1 und 1a keine Antwort; die ältere Fassung ist nicht modelliert. Die Fristen des § 37 Abs 3, 4 und 7 (`lag_zustimmungFingiert`, `lag_aufschubAntritt`, `lag_begruendungFristgerecht`) fragen nicht nach dem Kind; sie gelten nur für Kinder ab diesem Tag.
2. **Fristen zwischen Privaten:** Die Fristen von Tagen und Wochen nach § 37 und § 34 werden mit der Verschiebung eines freien letzten Tages als offen gerechnet (`Grundlagen/Fristende`).
3. **„errechneter Geburtstermin“, ‚Ende der Schutzfrist nach § 172‘, Haushalt, Alleinerziehen, Gründe** sind Eingaben.

## Nicht modelliert

* `@nicht-modelliert 20011524/p34/abs3/satz4: eine Freistellung kann nach Fristablauf vereinbart werden, Vertragsfreiheit`
* `@nicht-modelliert 20011524/p34/abs7/satz2: Verweis auf das Recht auf Information (§ 41) und die Dienstwohnung (§ 55, `LAG.Dienstwohnung`)`
* `@nicht-modelliert 20011524/p35/abs1a/satz2: Einleitung zu Z 1 und 2, mit ihnen gerechnet`
* `@nicht-modelliert 20011524/p35/abs1a/s1: schriftliche Bestätigung der Voraussetzung, Nachweispflicht ohne Rechtsfolge hier`
* `@nicht-modelliert 20011524/p35/abs7/satz3: Vereinbarung nach Fristablauf möglich, Vertragsfreiheit`
* `@nicht-modelliert 20011524/p36/abs3/satz3: Vereinbarung nach Fristablauf möglich, Vertragsfreiheit`
* `@nicht-modelliert p37/abs1/satz2: betriebliche Erfordernisse sind bei der Vereinbarung zu berücksichtigen, Abwägung ohne Rechtsfolge`
* `@nicht-modelliert p37/abs3/satz3: Wahlrecht, statt der aufgeschobenen eine Karenz bis zu den Höchstgrenzen zu nehmen; Höchstgrenzen in `lag_karenzHoechstMonat``
* `@nicht-modelliert p37/abs3/satz4: dasselbe bei stattgegebener Klage`
* `@nicht-modelliert p37/abs4/satz2: Pflicht zur schriftlichen Begründung der Ablehnung; die Folge der versäumten Klage ist gerechnet`
* `@nicht-modelliert p37/abs5: Prozessrecht (Kostenersatz, Rechtsmittel)`
* `@nicht-modelliert p37/abs6: bei einem neuen Arbeitgeber braucht es eine neue Vereinbarung, Vertragserfordernis ohne Rechengröße`
* `@nicht-modelliert p37/abs7/satz1: Anfechtbarkeit wegen aufgeschobener Karenz, Verfahren wie § 354 Abs 8 (Paket 6)`
* `@nicht-modelliert p37/abs7/satz2: sinngemäße Anwendung des § 354 Abs 8 (Paket 6)`
* `@nicht-modelliert p37/abs7/satz6: fehlende Begründung berührt die Beendigung nicht`
* `@nicht-modelliert p38/abs3/satz2: Vereinbarung nach Fristablauf möglich, Vertragsfreiheit`
* `@nicht-modelliert p38/abs6: Verweis auf §§ 35 bis 37 und 39 bis 43, in den jeweiligen Funktionen`
* `@nicht-modelliert p39/abs3: Bekanntgabe unverzüglich mit Nachweis; welche Folge eine verspätete Meldung hat, sagt das Gesetz nicht`
* `@nicht-modelliert p39/abs4/satz1: Anspruch auch nach verbrauchter Karenz, Teilzeit oder späterer Anmeldung; `lag_verhinderungskarenz` nimmt diese Umstände deshalb nicht als Eingabe`
* `@nicht-modelliert p39/abs4/satz2: Verweis auf §§ 40 bis 43`
* `@nicht-modelliert p40/abs4: Ablaufhemmung der Beschäftigungsbewilligung nach dem AuslBG, Ausländerbeschäftigungsrecht`
* `@nicht-modelliert p41/t1: Informationspflicht während der Karenz ohne eigene Rechtsfolge`
* `@nicht-modelliert p42/abs1/satz2: eine Pflichtverletzung in der geringfügigen Nebenbeschäftigung wirkt nicht auf das karenzierte Arbeitsverhältnis`
* `@nicht-modelliert p42/abs1/satz3: jeder Arbeitseinsatz ist vorher zu vereinbaren, Vertragserfordernis`
* `@nicht-modelliert p43/abs3: Bestätigung über Beginn und Dauer auf Verlangen, Ausstellungspflicht ohne Rechengröße`
* `@nicht-modelliert p43/abs4a/satz2: schriftliche Bestätigung in der Vereinbarung, mit dem Verbot in Satz 1 geprüft`
* `@nicht-modelliert p43/abs5: Meldung des Wegfalls des Haushalts und Dienstantritt über Verlangen, Handlungspflicht`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34 bis 43 LAG (Freistellung zur Geburt, Elternkarenz, Teilung, Aufschub, Adoption, Kündigungsschutz, Bezüge und Urlaub) | `lag_karenzHoechstMonat_grenzen`, `lag_kuendigung_karenz`, `lag_urlaub_karenz`

namespace AustrianLawLean.LAG.Elternkarenz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.MSchG.KarenzSchutz (innerhalbNachfrist abBeginn)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- § 430 Abs 8 LAG: Neue Karenzregeln für Kinder, die ab dem 1. 11. 2023 geboren (adoptiert, in Pflege genommen) werden. -/
def neuesKarenzrecht (kindTag : Datum) : Bool := Datum.le ⟨2023, 11, 1⟩ kindTag

/-- Ist `am` bis zum `letzter`en Tag (einschließlich)? An einem freien letzten Tag ist die Verschiebung offen. -/
def bisZum (letzter am : Datum) : Wertung :=
  (Regel.zivilrecht.ende (argKalender .offen) letzter.toTag).rechtzeitig am.toTag

/-! ### § 34: Freistellung zur Geburt -/

/-- § 34 Abs 1 LAG: Anspruch auf einen Monat Freistellung auf Verlangen bei gemeinsamem Haushalt.
    @key 20011524/p34/abs1 -/
def lag_freistellung (verlangt gemeinsamerHaushalt : Bool) : Bool := verlangt && gemeinsamerHaushalt

/-- § 34 Abs 2 LAG: Wochen nach der Geburt, bis zu denen die Freistellung ohne Karenzanspruch der Mutter reicht (8, bei Früh-, Mehrlings- oder Kaiserschnittgeburt 12). Bezieht die Mutter Betriebshilfe nach GSVG oder BSVG mit verkürzter Frist vor der Entbindung, gilt ein anderer Zeitpunkt: `none`.
    @key 20011524/p34/abs2 -/
def lag_freistellungFristWochen (besondereGeburt betriebshilfeVerkuerzt : Bool) : Option Nat :=
  if betriebshilfeVerkuerzt then none else some (if besondereGeburt then 12 else 8)

/-- § 34 Abs 3 Satz 1: Vorankündigung spätestens drei Monate vor dem errechneten Geburtstermin.
    @key 20011524/p34/abs3/satz1 -/
def lag_vorankuendigungRechtzeitig (errechnet am : Datum) : Bool := Datum.le am (monateZurueck errechnet 3)

/-- § 34 Abs 3 Satz 2 und 3: Antrittszeitpunkt spätestens eine Woche nach der Geburt bekannt geben; bei einer Frühgeburt ohne mögliche Vorankündigung genauso.
    @key 20011524/p34/abs3/satz2
    @key 20011524/p34/abs3/satz3 -/
def lag_antrittMeldungRechtzeitig (geburt am : Datum) : Wertung :=
  if Datum.lt am geburt then .ja else bisZum (geburt.plusTage 7) am

/-- § 34 Abs 4 Satz 1: Beginn frühestens am Tag nach der Geburt. Satz 2: andere Dienstfreistellungen anlässlich der Geburt werden nicht angerechnet (Rest in Tagen unverändert).
    @key 20011524/p34/abs4/satz1
    @key 20011524/p34/abs4/satz2 -/
def lag_freistellungBeginn (geburt beginn : Datum) (andereFreistellungTage monatTage : Nat) : Option Nat :=
  if Datum.lt geburt beginn then some (monatTage + andereFreistellungTage) else none

/-- § 34 Abs 5: Karenz nach § 39 im unmittelbaren Anschluss, wenn die Verhinderung der Mutter während der Freistellung eintritt und über ihr Ende andauert. Fehlen Bekanntgabe oder Nachweis (Satz 2), ist die Antwort `offen`: Das Gesetz nennt keine Folge.
    @key 20011524/p34/abs5/satz1
    @key 20011524/p34/abs5/satz2 -/
def lag_karenzNachFreistellung (verhinderungWaehrend dauertUeberEnde bekanntUndNachgewiesen : Bool) : Wertung :=
  if verhinderungWaehrend && dauertUeberEnde then (if bekanntUndNachgewiesen then .ja else .offen) else .nein

/-- § 34 Abs 6: Besteht am `tag` Kündigungs- und Entlassungsschutz? Er beginnt mit der Vorankündigung, einer späteren Vereinbarung oder (Frühgeburt) der Meldung des Antritts, frühestens vier Monate vor dem errechneten Geburtstermin, und endet vier Wochen nach dem Ende der Freistellung.
    @key 20011524/p34/abs6/satz1
    @key 20011524/p34/abs6/satz2
    @key 20011524/p34/abs6/satz3
    @key 20011524/p34/abs6/satz4 -/
def lag_freistellungSchutz (meldung errechnet ende tag : Datum) : Wertung :=
  if Datum.lt tag meldung || Datum.lt tag (monateZurueck errechnet 4) then .nein
  else if Datum.le tag ende then .ja else innerhalbNachfrist ende tag

/-- § 34 Abs 6 Satz 5 und 6: Kündigung ausgeschlossen, Entlassung nur mit Zustimmung des Gerichts (und, § 40 Abs 1, nur aus den in § 109 Abs 2 angeführten Gründen).
    @key 20011524/p34/abs6/satz5
    @key 20011524/p34/abs6/satz6 -/
def lag_freistellungBeendigung (entlassung zustimmungGericht grund109 : Bool) : Bool :=
  entlassung && zustimmungGericht && grund109

/-- § 34 Abs 7 Satz 1 und 3: Fällt der gemeinsame Haushalt weg, endet die Freistellung vorzeitig, wenn der Arbeitgeber den Dienstantritt verlangt (§ 43 Abs 4).
    @key 20011524/p34/abs7/satz1
    @key 20011524/p34/abs7/satz3 -/
def lag_vorzeitigesEnde (haushaltWeg antrittVerlangt : Bool) : Bool := haushaltWeg && antrittVerlangt

/-! ### §§ 35, 36: Anspruch, Dauer, Teilung -/

/-- § 35 Abs 1a: alleinerziehend, wenn es keinen anderen Elternteil gibt oder er nicht im gemeinsamen Haushalt lebt.
    @key 20011524/p35/abs1a/z1
    @key 20011524/p35/abs1a/z2 -/
def lag_alleinerziehend (keinAndererElternteil andererNichtImHaushalt : Bool) : Bool := keinAndererElternteil || andererNichtImHaushalt

/-- Die Fälle, in denen der Höchstbezug über den 22. Lebensmonat hinausgeht (§ 35 Abs 1a, Abs 8, § 36 Abs 1). -/
structure Verlaengerung where
  alleinerziehend : Bool
  geteilt : Bool
  /-- § 35 Abs 8: Der andere Elternteil hat keinen Anspruch, und der Antritt wird frühestens zwei Monate nach Ende der Schutzfrist (oder nach dem frühestmöglichen Zeitpunkt nach Abs 4) gemeldet. -/
  spaetGemeldet : Bool
  deriving DecidableEq, Repr

/-- § 35 Abs 1, 1a und 8, § 36 Abs 1 Satz 2: Letzter Lebensmonat, bis zu dem Karenz zusteht. `none`: Kind vor dem 1. 11. 2023.
    @key 20011524/p35/abs1a/satz1
    @key 20011524/p35/abs8
    @key 20011524/p36/abs1/satz2 -/
def lag_karenzHoechstMonat (kindTag : Datum) (v : Verlaengerung) : Option Nat :=
  if neuesKarenzrecht kindTag then some (if v.alleinerziehend || v.geteilt || v.spaetGemeldet then 24 else 22) else none

/-- Befund (§ 35 Abs 1, 1a, § 36 Abs 1, § 430 Abs 8): 22, mit Alleinerziehen, Teilung oder später Meldung 24; Geburt am 31. 10. 2023 ohne Antwort, am 1. 11. 2023 die neue Regel. -/
theorem lag_karenzHoechstMonat_grenzen :
    lag_karenzHoechstMonat ⟨2023, 11, 1⟩ ⟨false, false, false⟩ = some 22 ∧ lag_karenzHoechstMonat ⟨2023, 11, 1⟩ ⟨true, false, false⟩ = some 24 ∧
    lag_karenzHoechstMonat ⟨2023, 11, 1⟩ ⟨false, true, false⟩ = some 24 ∧ lag_karenzHoechstMonat ⟨2023, 11, 1⟩ ⟨false, false, true⟩ = some 24 ∧
    lag_karenzHoechstMonat ⟨2023, 10, 31⟩ ⟨false, true, false⟩ = none ∧ lag_alleinerziehend false false = false ∧
    lag_alleinerziehend true false = true ∧ lag_alleinerziehend false true = true := by decide

/-- § 35 Abs 1: Anspruch bei gemeinsamem Haushalt; gleichzeitige Karenz beider Eltern nur im Monat des ersten Wechsels (§ 36 Abs 2).
    @key 20011524/p35/abs1/satz1
    @key 20011524/p35/abs1/satz2 -/
def lag_karenzAnspruch (verlangt gemeinsamerHaushalt andererGleichzeitig wechselMonat : Bool) : Bool :=
  verlangt && gemeinsamerHaushalt && (!andererGleichzeitig || wechselMonat)

/-- § 35 Abs 2 Z 1 bis 3: Die Karenz der Mutter beginnt im Anschluss an die Schutzfrist, an einen Urlaub unmittelbar danach oder an eine Krankheit bei Ablauf der Frist.
    @key 20011524/p35/abs2/satz1
    @key 20011524/p35/abs2/z1
    @key 20011524/p35/abs2/z2
    @key 20011524/p35/abs2/z3 -/
inductive BeginnMutter where
  | nachSchutzfrist
  | nachUrlaub
  | nachKrankheit
  | spaeter
  deriving DecidableEq, Repr

/-- `ja` für die drei Fälle des § 35 Abs 2; ein späterer Beginn ist dort nicht genannt (`offen`, er kann nach § 35 Abs 7 oder durch Vereinbarung möglich sein). -/
def lag_beginnMutter : BeginnMutter → Wertung
  | .spaeter => .offen
  | _ => .ja

/-- § 35 Abs 3 und 4: Erster möglicher Tag der Karenz des Vaters. Hat die Mutter Anspruch auf Karenz, beginnt sie frühestens „mit dem Ablauf“ ihres Beschäftigungsverbots, also am Tag nach dessen letztem Tag `endeVerbot`; sonst am Tag nach dem Ablauf von 8 oder 12 Wochen ab der Geburt. Mit der GSVG/BSVG-Verkürzung `none`.
    @key 20011524/p35/abs3
    @key 20011524/p35/abs4/satz1
    @key 20011524/p35/abs4/satz2 -/
def lag_vaterFruehestensTag (mutterHatAnspruch besondereGeburt betriebshilfeVerkuerzt : Bool) (geburt endeVerbot : Datum) : Option Datum :=
  if mutterHatAnspruch then some (endeVerbot.plusTage 1)
  else (lag_freistellungFristWochen besondereGeburt betriebshilfeVerkuerzt).map fun w => geburt.plusTage (7 * w + 1)

/-- § 35 Abs 5, § 36 Abs 1 Satz 1 und 3: Prüfung eines Karenzplans in Lebensmonaten (zweimal teilbar, jeder Teil mindestens zwei Monate, gleichzeitiger Wechselmonat), wie § 3 VKG. `none`: Kind vor dem 1. 11. 2023.
    @key 20011524/p35/abs5
    @key 20011524/p36/abs1/satz1
    @key 20011524/p36/abs1/satz3
    @key 20011524/p36/abs2 -/
def lag_karenzPlan (kindTag : Datum) (fruehesterBeginn : Nat) (p : AustrianLawLean.VKG.Karenz.Plan) : Option AustrianLawLean.VKG.Karenz.Pruefung :=
  if neuesKarenzrecht kindTag then some (AustrianLawLean.VKG.Karenz.pruefung fruehesterBeginn p) else none

/-- Befund (§ 36): Drei Teile zu je acht Monaten bis zum 24. Lebensmonat sind zulässig, ein Teil von einem Monat nicht; für ein älteres Kind keine Antwort. -/
theorem lag_karenzPlan_beispiele :
    lag_karenzPlan ⟨2025, 1, 1⟩ 2 ⟨.mutter, 2, [8, 8, 6], false, false⟩ = some .zulaessig ∧
    lag_karenzPlan ⟨2025, 1, 1⟩ 2 ⟨.mutter, 2, [1], false, false⟩ ≠ some .zulaessig ∧
    lag_karenzPlan ⟨2023, 10, 31⟩ 2 ⟨.mutter, 2, [8], false, false⟩ = none := by decide

/-- § 35 Abs 6 Satz 1: Beginn und Dauer: Mutter bis zum Ablauf der Schutzfrist, Vater spätestens acht Wochen nach der Geburt.
    @key 20011524/p35/abs6/satz1 -/
def lag_karenzMeldung (mutter : Bool) (geburt endeSchutzfrist am : Datum) : Wertung :=
  if mutter then bisZum endeSchutzfrist am else bisZum (geburt.plusTage 56) am

/-- § 35 Abs 6 Satz 2: Verlängerung spätestens drei, bei einer Karenz unter drei Monaten zwei Monate vor Ende (wie § 15 Abs 3 MSchG).
    @key 20011524/p35/abs6/satz2 -/
def lag_verlaengerungVorlauf (karenzMonate : Nat) : Nat := AustrianLawLean.MSchG.Meldungen.verlaengerungVorlaufMonate karenzMonate

/-- § 35 Abs 7 Satz 1 und 2: Hat ein Elternteil keinen Anspruch, kann der andere später antreten, mit drei Monaten Vorlauf.
    @key 20011524/p35/abs7/satz1
    @key 20011524/p35/abs7/satz2 -/
def lag_spaeterAntrittVorlauf (andererHatAnspruch : Bool) : Option Nat := if andererHatAnspruch then none else some 3

/-- § 36 Abs 3 Satz 1 und 2: Wechsel: drei Monate vor Ende der Karenz des anderen; ist diese im Anschluss an das Verbot kürzer als drei Monate, bis zum Ende der Schutzfrist (wie § 15a Abs 3 MSchG).
    @key 20011524/p36/abs3/satz1
    @key 20011524/p36/abs3/satz2 -/
def lag_wechselFrist (nachSchutzfrist : Bool) (monateDesAnderen : Nat) : AustrianLawLean.MSchG.Meldungen.Anschlussfrist :=
  AustrianLawLean.MSchG.Meldungen.teilungsFrist nachSchutzfrist monateDesAnderen

/-! ### § 37: Aufgeschobene Karenz -/

/-- § 37 Abs 1: Dürfen drei Monate aufgeschoben werden? Die Karenz muss bis zum 19., bei Verlängerung (Abs 1a, 8, Teilung) bis zum 21., bei Aufschub beider bis zum 18. Lebensmonat geendet haben. `none`: Kind vor dem 1. 11. 2023.
    @key p37/abs1/satz1, p37/abs1/satz3, p37/abs1/z1, p37/abs1/z2, p37/abs1/z3, p37/abs1/s1 -/
def lag_aufschub (kindTag : Datum) (karenzEndeMonat : Nat) (verlaengert beideSchiebenAuf : Bool) : Option Bool :=
  if neuesKarenzrecht kindTag then some (AustrianLawLean.VKG.Karenz.aufschiebenMoeglich karenzEndeMonat verlaengert beideSchiebenAuf) else none

/-- § 37 Abs 1 Satz 1 und Abs 2 Satz 1: Bis wann darf der aufgeschobene Teil verbraucht werden? Bis zum Ablauf des siebenten Lebensjahres; danach kann der Verbrauch aus Anlass des Schuleintritts nur vereinbart werden (`offen`), wenn der Rest länger ist als die Zeit vom Schuleintritt bis zum siebenten Geburtstag oder der Schuleintritt später liegt. Ist der Rest genau so lang, reicht das nicht („länger als“).
    @key p37/abs2/satz1, p37/abs2/satz2 -/
def lag_aufschubVerbrauch (geburt tag schuleintritt : Datum) (restMonate : Nat) : Wertung :=
  if Datum.lt tag (geburt.plusJahre 7) then .ja
  else if Datum.le (schuleintritt.plusMonate restMonate) (geburt.plusJahre 7) && Datum.lt schuleintritt (geburt.plusJahre 7) then .nein else .offen

/-- § 37 Abs 3 Satz 2: Die Zustimmung gilt als erteilt, wenn binnen zwei Wochen keine Einigung und binnen weiterer zwei Wochen keine Klage der Arbeitgeberseite kommt. `klage`: Tag der Klage.
    @key p37/abs3/satz1, p37/abs3/satz2 -/
def lag_zustimmungFingiert (bekanntgabe am : Datum) (einig : Bool) (klage : Option Datum) : Wertung :=
  if einig then .nein
  else match klage with
    | some k => Wertung.nicht (bisZum (bekanntgabe.plusTage 28) k)
    | none => Wertung.nicht (bisZum (bekanntgabe.plusTage 28) am)

/-- § 37 Abs 4 Satz 1 und 3: Beginn des aufgeschobenen Teils drei Monate vorher; Antritt zum Wunschtermin, außer es wird binnen weiterer zwei Wochen (also binnen vier Wochen ab Bekanntgabe) geklagt.
    @key p37/abs4/satz1, p37/abs4/satz3 -/
def lag_aufschubAntritt (bekanntgabe wunschBeginn : Datum) (einig : Bool) (klage : Option Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.le bekanntgabe (monateZurueck wunschBeginn 3)))
    (if einig then .ja else match klage with
      | none => .ja
      | some k => Wertung.nicht (bisZum (bekanntgabe.plusTage 28) k))

/-- § 37 Abs 7 Satz 3 bis 5: Schriftliche Begründung der Kündigung: binnen fünf Kalendertagen ab Zugang verlangen, binnen fünf Tagen ab dem Verlangen ausstellen. Auch § 50 Abs 2 und § 64 Abs 1 verwenden diese Fristen.
    @key p37/abs7/satz3, p37/abs7/satz4, p37/abs7/satz5 -/
def lag_begruendungFristgerecht (ereignis handlung : Datum) : Wertung :=
  if Datum.lt handlung ereignis then .offen else bisZum (ereignis.plusTage 5) handlung

/-! ### §§ 38, 39: Adoption, Pflege, Verhinderung -/

/-- Alter bei der Aufnahme für § 38. -/
inductive AdoptionStufe where
  /-- Bis zum Ablauf des 18. Lebensmonats: Karenz nach §§ 35, 36. -/
  | bis18Monate
  /-- Bis zum zweiten Geburtstag: bis zu sechs Monate auch über das zweite Lebensjahr. -/
  | bis2Jahre
  /-- Zwischen zweitem und siebtem Geburtstag: sechs Monate. -/
  | bis7Jahre
  /-- Ab dem siebten Geburtstag. -/
  | keine
  deriving DecidableEq, Repr

/-- § 38 Abs 1 Z 1 und 2, Abs 2, Abs 4, Abs 5: Stufe nach dem Tag der Annahme oder Übernahme.
    @key p38/abs1/satz1, p38/abs1/z1, p38/abs1/z2, p38/abs4, p38/abs5 -/
def lag_adoptionStufe (geburt aufnahme : Datum) : AdoptionStufe :=
  if Datum.lt aufnahme (geburt.plusMonate 18) then .bis18Monate
  else if Datum.lt aufnahme (Datum.geburtstag geburt 2) then .bis2Jahre
  else if Datum.lt aufnahme (Datum.geburtstag geburt 7) then .bis7Jahre
  else .keine

/-- § 38 Abs 2: Die Karenz beginnt mit dem Tag der Annahme oder Übernahme oder im Anschluss an die Karenz des anderen; hat der andere keinen Anspruch (§ 35 Abs 7), auch später.
    @key p38/abs2 -/
def lag_adoptionBeginn (aufnahme beginn : Datum) (endeAnderer : Option Datum) (andererOhneAnspruch : Bool) : Bool :=
  decide (beginn = aufnahme) || (andererOhneAnspruch && Datum.lt aufnahme beginn) || endeAnderer.any (fun e => decide (beginn = e.plusTage 1))

/-- § 38 Abs 3 Satz 1: Bei Antritt zum frühestmöglichen Zeitpunkt sind Beginn und Dauer unverzüglich bekannt zu geben.
    @key p38/abs3/satz1 -/
def lag_adoptionMeldung (fruehestmoeglich : Bool) (unverzueglich : Wertung) : Wertung :=
  if fruehestmoeglich then unverzueglich else .offen

theorem lag_adoption_grenzen :
    lag_adoptionStufe ⟨2024, 1, 10⟩ ⟨2025, 7, 9⟩ = .bis18Monate ∧ lag_adoptionStufe ⟨2024, 1, 10⟩ ⟨2025, 7, 10⟩ = .bis2Jahre ∧
    lag_adoptionStufe ⟨2024, 1, 10⟩ ⟨2026, 1, 9⟩ = .bis2Jahre ∧ lag_adoptionStufe ⟨2024, 1, 10⟩ ⟨2026, 1, 10⟩ = .bis7Jahre ∧
    lag_adoptionStufe ⟨2024, 1, 10⟩ ⟨2031, 1, 9⟩ = .bis7Jahre ∧ lag_adoptionStufe ⟨2024, 1, 10⟩ ⟨2031, 1, 10⟩ = .keine ∧
    lag_adoptionBeginn ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none false = true ∧ lag_adoptionBeginn ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 5, 31⟩) false = true ∧
    lag_adoptionBeginn ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ (some ⟨2026, 5, 31⟩) false = false ∧
    lag_adoptionBeginn ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ none true = true ∧ lag_adoptionBeginn ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ none false = false ∧
    lag_adoptionBeginn ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ none true = false ∧ lag_adoptionBeginn ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none true = true := by decide +kernel

/-- Die Ereignisse des § 39 Abs 2; nur diese („liegt nur vor bei“). -/
inductive Ereignis where
  | tod | anstalt | haft | schwereErkrankung | haushaltWeg | anderes
  deriving DecidableEq, Repr

/-- § 39 Abs 1 und 2: Anspruch des anderen Elternteils auf Karenz bei Verhinderung. `nurKurz`: die Verhinderung ist verhältnismäßig kurz. Reicht die Karenz des verhinderten zulässig über das zweite Lebensjahr, gilt dasselbe (Satz 2).
    @key p39/abs1/satz1, p39/abs1/satz2, p39/abs2/satz1, p39/abs2/z1, p39/abs2/z2, p39/abs2/z3, p39/abs2/z4, p39/abs2/z5 -/
def lag_verhinderungskarenz (e : Ereignis) (nurKurz : Wertung) (haushalt : Bool) (geburt tag : Datum) (andererUeber2Jahre : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (e != .anderes && haushalt && (Datum.lt tag (Datum.geburtstag geburt 2) || andererUeber2Jahre)))
    (Wertung.nicht nurKurz)

theorem lag_verhinderung_beispiele :
    lag_verhinderungskarenz .tod .nein true ⟨2025, 1, 1⟩ ⟨2026, 12, 31⟩ false = .ja ∧
    lag_verhinderungskarenz .tod .nein true ⟨2025, 1, 1⟩ ⟨2027, 1, 1⟩ false = .nein ∧
    lag_verhinderungskarenz .anstalt .nein true ⟨2025, 1, 1⟩ ⟨2027, 1, 1⟩ true = .ja ∧
    lag_verhinderungskarenz .haft .offen true ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ false = .offen ∧
    lag_verhinderungskarenz .anderes .nein true ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ false = .nein ∧
    lag_verhinderungskarenz .schwereErkrankung .nein false ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ false = .nein := by decide +kernel

/-! ### § 40: Kündigungs- und Entlassungsschutz -/

/-- § 40 Abs 1 und 2: Ist die Kündigung durch den Betrieb möglich? Bei Karenz im ersten Lebensjahr nie; bei Karenz nach dem ersten Lebensjahr mit vorheriger Zustimmung des Gerichts, wenn die Klage nach dem ersten Lebensjahr eingebracht ist (Personen- oder Betriebsgründe und Unzumutbarkeit prüft das Gericht).
    @key p40/abs1, p40/abs2 -/
def lag_kuendigungKarenz (imErstenJahr zustimmungGericht klageNachErstemJahr : Bool) : Wertung :=
  if imErstenJahr then .nein
  else if !zustimmungGericht then .nein
  else if klageNachErstemJahr then .ja else .offen

/-- § 40 Abs 1: Entlassung nur aus den Gründen des § 109 Abs 2 und nach Zustimmung des Gerichts. -/
def lag_entlassungKarenz (grund109 zustimmungGericht : Bool) : Bool := grund109 && zustimmungGericht

/-- Befund (§ 40 Abs 1, 2): Im ersten Jahr hilft auch eine Zustimmung nichts; danach braucht die Kündigung die vorherige Zustimmung. -/
theorem lag_kuendigung_karenz :
    lag_kuendigungKarenz true true true = .nein ∧ lag_kuendigungKarenz false false true = .nein ∧
    lag_kuendigungKarenz false true true = .ja ∧ lag_kuendigungKarenz false true false = .offen ∧
    lag_entlassungKarenz true true = true ∧ lag_entlassungKarenz false true = false ∧ lag_entlassungKarenz true false = false := by decide

/-- § 40 Abs 3: Schutz ab Bekanntgabe, frühestens vier Monate vor Antritt und nicht vor der Geburt, bis vier Wochen nach Ende der Karenz oder der Teilzeit wegen Verhinderung (`ende`: ihr letzter Tag). `vorSchutz`: noch Schutz nach §§ 177 und 179 (dann gilt dieser).
    @key p40/abs3/satz1, p40/abs3/satz2, p40/abs3/z1, p40/abs3/z2 -/
def lag_karenzSchutz (geburt bekanntgabe antritt ende tag : Datum) (vorSchutz : Bool) : Wertung :=
  if vorSchutz then .ja
  else if Datum.lt tag geburt then .nein
  else if Datum.le antritt tag then
    (if Datum.le tag ende then .ja else innerhalbNachfrist ende tag)
  else abBeginn bekanntgabe antritt tag

theorem lag_karenzSchutz_grenzen :
    lag_karenzSchutz ⟨2026, 1, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 28⟩ false = .ja ∧
    lag_karenzSchutz ⟨2026, 1, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 29⟩ false = .nein ∧
    lag_karenzSchutz ⟨2026, 1, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 31⟩ ⟨2025, 12, 31⟩ false = .nein ∧
    lag_karenzSchutz ⟨2026, 1, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 31⟩ ⟨2025, 12, 31⟩ true = .ja := by decide +kernel

/-! ### §§ 42, 43: Nebenbeschäftigung, Bezüge, Verfall, Urlaub -/

/-- § 42: Neben der Karenz ist eine geringfügige Beschäftigung erlaubt; beim selben Betrieb darüber für höchstens 13 Wochen im Kalenderjahr (anteilig bei nicht ganzjähriger Karenz), bei anderen Arbeitgebern mit Zustimmung (wie § 15e MSchG).
    @key p42/abs1/satz1, p42/abs2/satz1, p42/abs2/satz2, p42/abs3 -/
def lag_nebenbeiErlaubt (entgelt grenze : Nat) (andererArbeitgeber zustimmung : Bool) (karenzTage jahresTage tage : Nat) : Option Wertung :=
  AustrianLawLean.MSchG.AdoptionKarenzRechte15c.nebenbeiErlaubt entgelt grenze andererArbeitgeber zustimmung karenzTage jahresTage tage

/-- § 43 Abs 1 Satz 1 und 2: Anspruch auf sonstige Bezüge als Bruch (Zähler, Nenner): der Teil des Jahres ohne Karenz, höher, wenn eine günstigere Regelung mehr gibt. `none`: Kind vor dem 1. 11. 2023 oder unmögliche Angaben.
    @key p43/abs1/satz1, p43/abs1/satz2 -/
def lag_sonstigeBezuege (kindTag : Datum) (voll karenzTage jahresTage guenstiger : Nat) : Option (Nat × Nat) :=
  if neuesKarenzrecht kindTag then
    AustrianLawLean.MSchG.AdoptionKarenzRechte15c.sonstigeBezuege voll karenzTage jahresTage guenstiger
  else none

/-- § 43 Abs 1 Satz 3 und 4: Für Ansprüche nach der Dienstzeit zählt die ganze Karenz bis zur Höchstdauer (`hoechstMonate`: nach § 35 Abs 1, 1a, 8, § 36 Abs 1, § 38 Abs 4 und 5); auf die Lehrzeit nicht.
    @key p43/abs1/satz3, p43/abs1/satz4 -/
def lag_angerechneteMonate (kindTag : Datum) (lehrzeit : Bool) (monate hoechstMonate : Nat) : Option Nat :=
  if neuesKarenzrecht kindTag then some (if lehrzeit then 0 else min monate hoechstMonate) else none

/-- § 43 Abs 1a: Frühestes Ende einer laufenden Verjährungs- oder Verfallsfrist für schon erworbene Ansprüche: zwei Wochen nach Ende von Freistellung oder Karenz. `none`: Kind vor dem 1. 11. 2023.
    @key p43/abs1a -/
def lag_verfallEnde (kindTag ablauf beginn ende : Datum) (erworben : Bool) : Option AustrianLawLean.Grundlagen.Fristende.Ende :=
  if neuesKarenzrecht kindTag then some (AustrianLawLean.Grundlagen.Ablaufhemmung.ende ablauf erworben beginn ende) else none

/-- § 43 Abs 2: Urlaub im Dienstjahr mit Karenz: das um die Karenz verkürzte Jahr, Bruchteile aufgerundet, abzüglich verbrauchten Urlaubs.
    @key p43/abs2/satz1, p43/abs2/satz2 -/
def lag_urlaubWerktage (ausmass karenzTage jahresTage verbraucht : Nat) : Option Nat :=
  AustrianLawLean.MSchG.AdoptionKarenzRechte15c.urlaubWerktage ausmass karenzTage jahresTage verbraucht

theorem lag_urlaub_karenz :
    lag_urlaubWerktage 30 182 365 0 = some 16 ∧ lag_urlaubWerktage 30 0 365 10 = some 20 ∧
    lag_angerechneteMonate ⟨2023, 11, 1⟩ false 30 24 = some 24 ∧ lag_angerechneteMonate ⟨2023, 11, 1⟩ true 12 24 = some 0 ∧
    lag_angerechneteMonate ⟨2023, 10, 31⟩ false 12 24 = none ∧ lag_sonstigeBezuege ⟨2023, 10, 31⟩ 365000 182 365 0 = none ∧
    lag_sonstigeBezuege ⟨2025, 1, 1⟩ 365000 182 365 0 = some (365000 * 183, 365) ∧
    lag_verfallEnde ⟨2023, 10, 31⟩ ⟨2026, 6, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ true = none ∧
    lag_verfallEnde ⟨2025, 12, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ true = some (.am (Datum.toTag ⟨2026, 9, 14⟩)) := by
  decide +kernel

/-- § 43 Abs 4: Die Karenz endet vorzeitig bei aufgehobenem Haushalt und Verlangen des Dienstantritts. Abs 4a Satz 1: Mit Freistellungszeugnis (§ 170 Abs 2) und Beschäftigungsverbot nach der Karenz kann kein vorzeitiges Ende vereinbart werden; Vereinbarungen vor dem 5. 7. 2024 `offen` (§ 430 Abs 12).
    @key p43/abs4, p43/abs4a/satz1 -/
def lag_vorzeitigesEndeVereinbarung (vereinbartAm : Datum) (zeugnis nichtBeschaeftigbar : Bool) : Wertung :=
  if Datum.lt vereinbartAm ⟨2024, 7, 5⟩ then .offen
  else Wertung.nicht (Wertung.ofBool (zeugnis && nichtBeschaeftigbar))

/-- Befund (§§ 34, 35, 37, 39): Randfälle der Fristen und Eingaben. -/
theorem lag_elternkarenz_raender :
    lag_freistellung true true = true ∧ lag_freistellung true false = false ∧
    lag_freistellungFristWochen false false = some 8 ∧ lag_freistellungFristWochen true false = some 12 ∧
    lag_freistellungFristWochen true true = none ∧
    lag_vorankuendigungRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = true ∧ lag_vorankuendigungRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 3, 16⟩ = false ∧
    lag_antrittMeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ lag_antrittMeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧
    lag_freistellungBeginn ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ 5 30 = some 35 ∧ lag_freistellungBeginn ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 5 30 = none ∧
    lag_karenzNachFreistellung true true true = .ja ∧ lag_karenzNachFreistellung true false true = .nein ∧
    lag_karenzNachFreistellung true true false = .offen ∧ lag_karenzNachFreistellung false true true = .nein ∧
    lag_freistellungSchutz ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ ⟨2026, 10, 31⟩ = .nein ∧
    lag_freistellungSchutz ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ ⟨2026, 11, 1⟩ = .ja ∧
    lag_freistellungSchutz ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ ⟨2027, 4, 30⟩ = .ja ∧
    lag_freistellungSchutz ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ ⟨2027, 5, 1⟩ = .nein ∧
    lag_freistellungBeendigung true true true = true ∧ lag_freistellungBeendigung false true true = false := by decide +kernel

theorem lag_fristen_karenz_raender :
    lag_karenzAnspruch true true false false = true ∧ lag_karenzAnspruch true true true false = false ∧
    lag_karenzAnspruch true true true true = true ∧ lag_karenzAnspruch true false false false = false ∧
    lag_beginnMutter .nachUrlaub = .ja ∧ lag_beginnMutter .spaeter = .offen ∧
    lag_vaterFruehestensTag true false false ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = some ⟨2027, 5, 4⟩ ∧
    lag_vaterFruehestensTag false false false ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = some ⟨2027, 4, 27⟩ ∧
    lag_vaterFruehestensTag false true false ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = some ⟨2027, 5, 25⟩ ∧
    lag_karenzMeldung false ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 4, 26⟩ = .ja ∧
    lag_karenzMeldung false ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 4, 27⟩ = .nein ∧
    lag_karenzMeldung true ⟨2027, 3, 1⟩ ⟨2027, 5, 7⟩ ⟨2027, 5, 7⟩ = .ja ∧
    lag_verlaengerungVorlauf 2 = 2 ∧ lag_verlaengerungVorlauf 3 = 3 ∧ lag_spaeterAntrittVorlauf false = some 3 ∧
    lag_spaeterAntrittVorlauf true = none ∧ lag_aufschub ⟨2025, 1, 1⟩ 19 false false = some true ∧
    lag_aufschub ⟨2025, 1, 1⟩ 20 false false = some false ∧ lag_aufschub ⟨2023, 10, 31⟩ 19 false false = none := by decide +kernel

theorem lag_aufschub_verfahren :
    lag_zustimmungFingiert ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ false none = .ja ∧ lag_zustimmungFingiert ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ false none = .nein ∧
    lag_zustimmungFingiert ⟨2027, 6, 1⟩ ⟨2027, 8, 1⟩ false (some ⟨2027, 6, 29⟩) = .nein ∧
    lag_zustimmungFingiert ⟨2027, 6, 1⟩ ⟨2027, 8, 1⟩ false (some ⟨2027, 6, 30⟩) = .ja ∧
    lag_zustimmungFingiert ⟨2027, 6, 1⟩ ⟨2027, 8, 1⟩ true none = .nein ∧
    lag_aufschubAntritt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ false none = .ja ∧ lag_aufschubAntritt ⟨2027, 3, 2⟩ ⟨2027, 6, 1⟩ false none = .nein ∧
    lag_aufschubAntritt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ false (some ⟨2027, 3, 29⟩) = .nein ∧
    lag_aufschubVerbrauch ⟨2025, 1, 1⟩ ⟨2031, 12, 31⟩ ⟨2031, 9, 1⟩ 3 = .ja ∧
    lag_aufschubVerbrauch ⟨2025, 1, 1⟩ ⟨2032, 1, 1⟩ ⟨2031, 9, 1⟩ 3 = .nein ∧
    lag_aufschubVerbrauch ⟨2025, 1, 1⟩ ⟨2032, 1, 1⟩ ⟨2031, 9, 1⟩ 5 = .offen ∧
    lag_begruendungFristgerecht ⟨2027, 6, 2⟩ ⟨2027, 6, 7⟩ = .ja ∧ lag_begruendungFristgerecht ⟨2027, 6, 2⟩ ⟨2027, 6, 8⟩ = .nein ∧
    lag_begruendungFristgerecht ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    lag_vorzeitigesEndeVereinbarung ⟨2024, 7, 5⟩ true true = .nein ∧ lag_vorzeitigesEndeVereinbarung ⟨2024, 7, 5⟩ true false = .ja ∧
    lag_vorzeitigesEndeVereinbarung ⟨2024, 7, 4⟩ false false = .offen ∧ lag_vorzeitigesEnde true true = true ∧ lag_vorzeitigesEnde true false = false := by
  decide +kernel

/-- Ränder der Meldefristen und des Schutzes; ein Karfreitag als letzter Tag (26. März 2027) bleibt offen. -/
theorem lag_karenz_meldefristen_raender :
    bisZum ⟨2027, 3, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧
    lag_antrittMeldungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = .ja ∧
    lag_antrittMeldungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 8⟩ = .ja ∧
    lag_antrittMeldungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 9⟩ = .nein ∧
    lag_freistellungSchutz ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 1⟩ = .ja ∧
    lag_karenzMeldung false ⟨2027, 6, 1⟩ ⟨2027, 7, 27⟩ ⟨2027, 7, 27⟩ = .ja ∧
    lag_karenzMeldung false ⟨2027, 6, 1⟩ ⟨2027, 7, 27⟩ ⟨2027, 7, 28⟩ = .nein ∧
    lag_karenzMeldung true ⟨2027, 6, 1⟩ ⟨2027, 7, 27⟩ ⟨2027, 7, 1⟩ = .ja ∧
    lag_karenzMeldung true ⟨2027, 6, 1⟩ ⟨2027, 7, 27⟩ ⟨2027, 7, 28⟩ = .nein ∧
    lag_begruendungFristgerecht ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    lag_begruendungFristgerecht ⟨2027, 6, 3⟩ ⟨2027, 6, 8⟩ = .ja ∧ lag_begruendungFristgerecht ⟨2027, 6, 3⟩ ⟨2027, 6, 9⟩ = .nein ∧
    lag_adoptionMeldung true .ja = .ja ∧ lag_adoptionMeldung true .nein = .nein ∧ lag_adoptionMeldung false .ja = .offen ∧
    lag_wechselFrist true 2 ≠ lag_wechselFrist false 2 := by
  decide +kernel

/-- Schutz am Tag der Geburt, am Tag des Antritts und vier Monate davor; Aufschub bis zum siebenten Geburtstag, Klage am 28. und 29. Tag, Nebenbeschäftigung bei anderen nur mit Zustimmung. -/
theorem lag_karenz_schutz_und_aufschub_raender :
    lag_karenzSchutz ⟨2026, 1, 1⟩ ⟨2025, 12, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2026, 1, 1⟩ false = .ja ∧
    lag_karenzSchutz ⟨2026, 1, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 31⟩ ⟨2026, 9, 1⟩ false = .ja ∧
    lag_karenzSchutz ⟨2026, 1, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 31⟩ ⟨2026, 10, 1⟩ false = .ja ∧
    lag_karenzSchutz ⟨2026, 1, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 31⟩ ⟨2026, 4, 30⟩ false = .nein ∧
    lag_karenzSchutz ⟨2026, 1, 1⟩ ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 31⟩ ⟨2026, 5, 1⟩ false = .ja ∧
    lag_wechselFrist true 1 = .bisEndeSchutzfrist ∧ lag_wechselFrist false 1 = .monateVorEnde 3 ∧
    lag_aufschubVerbrauch ⟨2027, 1, 1⟩ ⟨2034, 1, 2⟩ ⟨2033, 9, 1⟩ 4 = .nein ∧
    lag_aufschubVerbrauch ⟨2027, 1, 1⟩ ⟨2034, 1, 2⟩ ⟨2033, 9, 1⟩ 5 = .offen ∧
    lag_aufschubVerbrauch ⟨2027, 1, 1⟩ ⟨2034, 1, 2⟩ ⟨2034, 1, 1⟩ 0 = .offen ∧
    lag_aufschubVerbrauch ⟨2027, 1, 1⟩ ⟨2034, 1, 2⟩ ⟨2033, 12, 31⟩ 0 = .nein ∧
    lag_aufschubVerbrauch ⟨2027, 1, 1⟩ ⟨2034, 10, 1⟩ ⟨2034, 9, 1⟩ 1 = .offen ∧
    lag_aufschubAntritt ⟨2027, 6, 1⟩ ⟨2027, 10, 1⟩ false (some ⟨2027, 6, 29⟩) = .nein ∧
    lag_aufschubAntritt ⟨2027, 6, 1⟩ ⟨2027, 10, 1⟩ false (some ⟨2027, 6, 30⟩) = .ja ∧
    lag_aufschubAntritt ⟨2027, 6, 1⟩ ⟨2027, 10, 1⟩ true (some ⟨2027, 6, 29⟩) = .ja ∧
    lag_nebenbeiErlaubt 55111 55110 true false 365 365 91 = some .nein ∧
    lag_nebenbeiErlaubt 55111 55110 false false 365 365 91 = some .ja ∧
    lag_nebenbeiErlaubt 55111 55110 false true 365 365 92 = some .nein ∧
    lag_nebenbeiErlaubt 55111 55110 false false 183 365 42 = some .ja ∧
    lag_nebenbeiErlaubt 55111 55110 false false 183 365 43 = some .offen ∧
    lag_nebenbeiErlaubt 55110 55110 true false 365 365 200 = some .ja := by
  decide +kernel

end AustrianLawLean.LAG.Elternkarenz
