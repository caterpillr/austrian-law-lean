import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinsame Fristen des Disziplinarrechts der Kammern: Verfolgung und Tilgung

Keine Rechtsauskunft. Siehe README.

Die Bausteine sind dieselben für die Tierärztekammer (`AustrianLawLean.TAeKG.Disziplinar`, §§ 62 und 65 TÄKG) und die
Apothekerkammer (`AustrianLawLean.ApoKG.Disziplinar`, §§ 40 und 67 ApoKG): eine Frist in Jahren ab einem Tag, eine Hemmung in
Tagen, die Verschiebung des Endes nach der jeweiligen Regel des Fristenrechts (`Grundlagen.Fristende`: Samstag, Sonntag,
Feiertage und Karfreitag), die Auswertung gegen eine Handlung oder gegen den Tag heute, die Tilgungsfrist bei mehreren
Verurteilungen und der Eintritt der Tilgung. Die Fristen selbst (Jahre, Ausnahmen, Beginn) stehen in den Modulen der Kammern.

Annahmen (Lesarten; der Text sagt dazu nichts, wo nicht anders genannt):
1. **Zählweise:** Eine Frist „ab“ einem Tag von `n` Jahren endet am Jahrestag (gleicher Tag, `n` Jahre später); die
   Hemmungstage werden danach angehängt. Die Hemmungstage sind Eingaben **je Frist**: nur die Tage, die in den (durch die Hemmung
   verlängerten) Lauf genau dieser Frist fallen, ohne Doppelzählung. Ob die Eingabe das einhält, prüft das Modell nicht.
2. **Verschiebung:** Fällt das rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, rückt es nach der gewählten Regel auf den
   nächsten Werktag: für die TÄKG-Module § 33 Abs 2 AVG (über § 72 Abs 1 Z 1 TÄKG), für die ApoKG-Module § 84 Abs 1 Z 5 StPO
   (über § 70 Abs 1 ApoKG). Ob diese Regel die Verjährung und die Tilgung erfasst, ist eine Lesart. Wo Ende und verschobenes Ende
   verschieden sind, gibt das Modell `offen` (zwischen dem rechnerischen und dem verschobenen Tag), danach `nein` bzw. `ja`.
   Die Feiertage kommen aus `Grundlagen.Fristende.argKalender`. Der Karfreitag zählt bei `avg33` und `zpo126` nach dem Wortlaut
   der Regel als freier Tag und ist dort nicht offen. Gegenlesart: Art 5 EuFrÜb (`Regel.art5`; dort kein 24. Dezember, der
   Karfreitag hängt an der Notifikation) ist nicht gerechnet.
3. **Tilgung:** Die Tilgung tritt am Tag nach dem Ende ein (`getilgt`).
4. **Keine Verschiebung nach vorn:** Eine Handlung am Fristende oder davor ist rechtzeitig.
5. **COVID-19 (22. März bis 30. April 2020):** Ob die COVID-19-Gesetze (COVID-19-VwBG, 1. COVID-19-JuBG) eine dieser Fristen
   gehemmt oder verlängert haben, ist nicht geprüft und offen. Die Bausteine rechnen ohne Hemmung durch sie. Ob die Verjährung des
   Disziplinarrechts unter die Verfahrensfristen fällt, ist ebenfalls offen.

## Geltungsbeginn

Die Bausteine enthalten keine Fassung. Den Geltungsbeginn nennen die Kammer-Module (`fassungAb`, `fassungVerjaehrungAb`,
`fassungTilgungAb`); `inFassung` gibt davor `none`.
-/

namespace AustrianLawLean.Kammern.Disziplinarfristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Der Tag als Zahl des Fristkalenders (`AVG.Fristen.tagNr`). -/
def tagVon (d : Datum) : AustrianLawLean.AVG.Fristen.Tag :=
  AustrianLawLean.AVG.Fristen.tagNr d.jahr d.monat d.tag

/-- Der Fristkalender der Bausteine (Annahme 2): Feiertage nach § 7 ARG, Karfreitag offen. -/
def kalender : Fristkalender := argKalender .offen

/-- Das Ende einer Frist mit dem rechnerischen letzten Tag `rechnerisch` nach der Verschiebungsregel `regel`. -/
def endeNach (regel : Regel) (rechnerisch : Datum) : Ende :=
  let t := tagVon rechnerisch
  Ende.aus t (regel.ende kalender t).spaet

/-- Eine Verfolgungshandlung `handlung` gegenüber dem Fristende. Ohne Handlung zählt der Tag `heute`: Solange das späteste
    mögliche Ende nicht verstrichen ist, ist die Antwort `offen`. Ansonsten gilt `Ende.rechtzeitig`: `ja` bis zum frühesten Ende,
    `nein` nach dem spätesten, dazwischen `offen`. -/
def rechtzeitig (regel : Regel) (rechnerisch : Datum) (handlung : Option Datum) (heute : Datum) : Wertung :=
  match handlung with
  | some h => (endeNach regel rechnerisch).rechtzeitig (tagVon h)
  | none => if tagVon heute ≤ (endeNach regel rechnerisch).spaet then .offen else .nein

/-- Tilgung kraft Gesetzes am Tag `tag` nach dem Ende (Annahme 3): `nein` bis zum frühesten Ende, `ja` nach dem spätesten,
    dazwischen `offen`. -/
def getilgt (regel : Regel) (rechnerisch : Datum) (tag : Datum) : Wertung :=
  let e := endeNach regel rechnerisch
  if tagVon tag ≤ e.frueh then .nein else if e.spaet < tagVon tag then .ja else .offen

/-- Das rechnerische Ende einer Frist von `jahre` Jahren ab dem Tag `beginn`, verlängert um `hemmungTage` Tage (Annahme 1). -/
def fristEnde (beginn : Datum) (jahre hemmungTage : Nat) : Datum :=
  (beginn.plusJahre jahre).plusTage hemmungTage

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Der Beginn einer Frist, die nach dem Schlussteil des ApoKG § 40 Abs 1 erst ab einem Erfolg läuft, der nach der Beendigung
    eingetreten ist: der spätere der beiden Tage. § 62 TÄKG nennt keinen Erfolg. -/
def beginnMitErfolg (beendigung : Datum) (erfolg : Option Datum) : Datum :=
  match erfolg with
  | some e => spaeter beendigung e
  | none => beendigung

/-- Eine noch nicht getilgte rechtskräftige Verurteilung: ihre Strafen, je mit dem Beginn der Tilgungsfrist (Rechtskraft, bei
    Geldstrafe die vollständige Zahlung oder die Feststellung der Uneinbringlichkeit; `none`, solange der Beginn fehlt). -/
abbrev Verurteilung (α : Type) := List (α × Option Datum)

/-- Das rechnerische Tilgungsende der noch nicht getilgten Verurteilungen eines Kammermitglieds. `jahre` gibt die Tilgungsfrist
    je Strafart. Gibt es insgesamt nur eine Strafe, gilt ihre Einzelfrist. Bei mehr als einer Strafe (in einem oder mehreren
    Erkenntnissen) endet die Tilgung gemeinsam nach der spätesten Einzelfrist, verlängert um so viele Jahre, als
    **Verurteilungen** vorliegen; die letzte zählt mit (Wortlaut: „verlängert sich aber um so viele Jahre, als rechtskräftige und
    noch nicht getilgte Verurteilungen vorliegen“). `none`, wenn die Liste leer ist, eine Verurteilung keine Strafe nennt oder ein
    Beginn fehlt. -/
def tilgungsEnde {α : Type} (jahre : α → Nat) (verurteilungen : List (Verurteilung α)) : Option Datum :=
  if verurteilungen.any List.isEmpty then none else
  match verurteilungen.flatten with
  | [] => none
  | [(s, b)] => b.map (fun d => d.plusJahre (jahre s))
  | (s, b) :: rest => do
      let e0 ← b.map (fun d => d.plusJahre (jahre s))
      let es ← rest.mapM (fun sb => sb.2.map (fun d => d.plusJahre (jahre sb.1)))
      pure ((es.foldl spaeter e0).plusJahre verurteilungen.length)

/-- Die Tilgung am Tag `tag`. `none`: Der Stichtag liegt vor `ab`, ein genannter Beginn liegt vor `ab`, eine Liste ist leer oder
    einer Strafe, die keine Geldstrafe ist, fehlt die Rechtskraft. Ist eine Geldstrafe weder bezahlt noch uneinbringlich
    (Beginn `none`), hat ihre Frist nicht begonnen: Die Antwort ist `nein`, für alle Strafen (gemeinsame Tilgung). Ob das
    Erkenntnis einer solchen Geldstrafe schon unter diese Fassung fällt, prüft das Modell dann nicht. -/
def tilgungsStand {α : Type} (jahre : α → Nat) (istGeldstrafe : α → Bool) (regel : Regel) (ab stichtag tag : Datum)
    (verurteilungen : List (Verurteilung α)) : Option Wertung :=
  let strafen := verurteilungen.flatten
  if verurteilungen.any List.isEmpty || !Datum.le ab stichtag
      || strafen.any (fun sb => match sb.2 with | some d => !Datum.le ab d | none => !istGeldstrafe sb.1) then none
  else if strafen.any (fun sb => sb.2.isNone) then some .nein
  else (tilgungsEnde jahre verurteilungen).map (fun e => getilgt regel e tag)

/-- Die Fassung gilt für Tage ab dem Geltungsbeginn; davor ist die Antwort `none` (die Fassung wurde nicht modelliert). -/
def inFassung (geltungsbeginn tag : Datum) (w : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginn tag then some w else none

/-! ## Beispiele -/

example : rechtzeitig Regel.avg33 ⟨2027, 3, 3⟩ (some ⟨2027, 3, 3⟩) ⟨2027, 3, 3⟩ = .ja := by decide
example : rechtzeitig Regel.avg33 ⟨2027, 3, 3⟩ (some ⟨2027, 3, 4⟩) ⟨2027, 3, 4⟩ = .nein := by decide
example : rechtzeitig Regel.avg33 ⟨2027, 3, 3⟩ none ⟨2027, 3, 2⟩ = .offen := by decide
example : rechtzeitig Regel.avg33 ⟨2027, 3, 3⟩ none ⟨2027, 3, 4⟩ = .nein := by decide
/-- Das Ende fällt auf Sonntag, den 10. Januar 2027: bis Montag, 11. Januar, ist die Antwort `offen` (Verschiebung nach § 33 AVG
    möglich oder nicht). -/
example : rechtzeitig Regel.avg33 ⟨2027, 1, 10⟩ (some ⟨2027, 1, 11⟩) ⟨2027, 1, 11⟩ = .offen := by decide
/-- Am Dienstag, 12. Januar 2027 (nach dem verschobenen Ende) ist es `nein`. -/
example : rechtzeitig Regel.avg33 ⟨2027, 1, 10⟩ (some ⟨2027, 1, 12⟩) ⟨2027, 1, 12⟩ = .nein := by decide
/-- Das rechnerische Ende ist der Nationalfeiertag, Dienstag 26. Oktober 2027: am 27. Oktober ist es `offen`. -/
example : rechtzeitig Regel.avg33 ⟨2027, 10, 26⟩ (some ⟨2027, 10, 27⟩) ⟨2027, 10, 27⟩ = .offen := by decide
/-- Samstag, 5. Mai 2035: Verschiebung nach § 84 StPO auf Montag, 7. Mai; die Tilgung ist am 7. Mai `offen`, am 8. Mai `ja`. -/
example : getilgt Regel.zpo126 ⟨2035, 5, 5⟩ ⟨2035, 5, 7⟩ = .offen := by decide
example : getilgt Regel.zpo126 ⟨2035, 5, 5⟩ ⟨2035, 5, 8⟩ = .ja := by decide
example : getilgt Regel.zpo126 ⟨2035, 5, 5⟩ ⟨2035, 5, 5⟩ = .nein := by decide
example : beginnMitErfolg ⟨2016, 3, 1⟩ (some ⟨2016, 6, 1⟩) = ⟨2016, 6, 1⟩ := by decide
example : tilgungsEnde (fun n : Nat => n) [[(1, some ⟨2020, 5, 4⟩)], [(5, some ⟨2019, 1, 1⟩)]] = some ⟨2026, 1, 1⟩ := by decide
/-- Dieselben Strafen in einer Verurteilung: nur ein Jahr Zuschlag. -/
example : tilgungsEnde (fun n : Nat => n) [[(1, some ⟨2020, 5, 4⟩), (5, some ⟨2019, 1, 1⟩)]] = some ⟨2025, 1, 1⟩ := by decide
example : tilgungsEnde (fun n : Nat => n) [[(3, some ⟨2020, 1, 1⟩)]] = some ⟨2023, 1, 1⟩ := by decide
example : tilgungsEnde (fun n : Nat => n) [[(3, some ⟨2020, 1, 1⟩)], [(1, none)]] = none := by decide
example : tilgungsEnde (fun n : Nat => n) [[]] = none := by decide

end AustrianLawLean.Kammern.Disziplinarfristen
