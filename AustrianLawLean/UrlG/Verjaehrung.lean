import AustrianLawLean.Grundlagen.Lesarten
import AustrianLawLean.ABGB.VerjaehrungKlage

/-!
# Verjährung des Urlaubsanspruchs in Kalendertagen (§ 4 Abs 5 UrlG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Urlaubsgesetz (UrlG) § 4 (`NOR40137145`), CC BY 4.0. Das Modul beantwortet eine Frage: Ist der
Urlaubsanspruch verjährt, wenn an einem bestimmten Tag geklagt wird? `AngG.Arbeitsvertrag`, `UrlG.Anspruch` und `UrlG.Ersatzleistung` benützen es, ebenso
`LAG.Urlaub` (§ 100 Abs 7 LAG, Satz 1 wortgleich) und `HeimarbG.Urlaub` (§ 21 Abs 5 HeimarbG, ohne Karenz).

Zitat:
* **§ 4 Abs 5 UrlG:** „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres, in dem er entstanden ist. Diese Frist
  verlängert sich bei Inanspruchnahme einer Karenz gemäß dem Väter-Karenzgesetz (VKG), BGBl. Nr. 651/1989, oder gemäß dem Mutterschutzgesetz 1979
  (MSchG), BGBl. Nr. 221/1979, um den Zeitraum der Karenz.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH 8 ObA 62/18b** (29. 8. 2019, `JJT_20190829_OGH0002_008OBA00062_18B0000_000`): »Durch Geltendmachung des Anspruchs innerhalb des Zeitraums des
  § 4 Abs 5 UrlG wird nach § 1497 ABGB auch die Verjährung unterbrochen (RS0118906).« Es ist also eine echte Verjährung, die eine Klage wahrt.
* **Langer Krankenstand hemmt (OGH RS0113021):** Ist der Arbeitnehmer »infolge übermäßig langen Krankenstandes gehindert, auf Urlaub zu gehen«, ist
  die Verjährung während des Krankenstandes gehemmt. Im Modell ist das eine behauptete Hemmung (`offen`). Ebenso, aber nur nebenbei, OGH 9 ObA 32/24g
  (26. 6. 2024, `JJT_20240626_OGH0002_009OBA00032_24G0000_000`, Rz 14): Kann der Urlaub »infolge krankheitsbedingter Arbeitsunfähigkeit« nicht
  verbraucht werden, ist die Verjährung »seit Beginn des Krankenstands gehemmt«. Der Fall betraf die Vertragsbedienstetenordnung der Stadt Linz; der
  Satz gibt die Rechtsprechung zu § 4 Abs 5 UrlG wieder.
* **Fehlender Hinweis (OGH RS0134421):** Der unionsrechtlich gesicherte Teil verjährt ohne Aufforderung und Hinweis des Arbeitgebers nicht; das rechnet
  `AngG.Arbeitsvertrag.unionsrechtlicherUrlaubVerjaehrt`, nicht dieses Modul.
* **Freier letzter Tag:** Abgefragt am 23. 12. 2026 (Justiz, Volltext in Rechtssätzen und Entscheidungen): ‚§ 4 Abs 5 UrlG‘ mit ‚Verjährung‘ und ‚Sonntag‘
  (3 Treffer, keiner zu dieser Frage), mit ‚§ 903‘ (kein Treffer), mit ‚Feststellungsklage‘ (5) und mit ‚Unterbrechung‘ (7). Keine Entscheidung sagt, ob
  die Frist des § 4 Abs 5 rückt, wenn ihr letzter Tag frei ist.

## Annahmen und Lesarten

1. **Zwei Jahre:** Die Frist endet mit Ablauf des Tages, der durch seine Benennung dem Ende des Urlaubsjahres zwei Jahre später entspricht (§ 902 Abs 2
   ABGB; Klemmregel am 29. Februar, `Datum.plusMonate`).
2. **Freier letzter Tag (Lesart, Folgerung):** Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, genügt die Klage am nächsten Werktag, wie bei
   anderen Verjährungsfristen (§ 903 Satz 3 ABGB, `NOR12018627`, OGH RS0017550; Samstag: Art 5 EuFrÜb, `NOR12010626`); am Karfreitag ist es `offen`.
   **Gegenlesart:** Der Urlaub ist zu verbrauchen, nicht einzuklagen; der Verbrauch ist keine Handlung, die am letzten Tag vorzunehmen ist, und die Frist
   endete dann auch an einem freien Tag. Das Modell folgt ihr nicht, weil es nach der Klage fragt und die Klage die Verjährung unterbricht.
3. **Zeitraum der Karenz (§ 4 Abs 5 Satz 2):** Das Gesetz sagt nicht, ob er in Kalendertagen oder in Monaten zu rechnen ist; eine Entscheidung dazu ist
   nicht gefunden (Abfragen in `LAG.UrlaubKarenz`). `verjaehrt` rechnet beides, bei angebrochenen Monaten mit ab- und mit aufgerundeter Zahl, und
   antwortet nur, wenn alle Rechnungen gleich ausgehen, sonst `offen`. Welche Karenz zählt, entscheidet das Modell nicht.
4. Eine Klage wahrt die Frist nur, wenn sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das Modell setzt das voraus.
5. Daten sind gültige Kalendertage. Eine Klage vor dem Ende des Urlaubsjahres ist nicht verjährt; ob der Anspruch schon entstanden ist
   (§ 2 Abs 2 UrlG), prüft das Modul nicht. Endet die Frist vor dem Jahr 2000, sind die vier Tage danach `offen` (`ABGB.VerjaehrungKlage`).
6. **Ältere Fassungen:** Bis 27. 3. 2012 verlängerte sich die Frist nur „um jenen Zeitraum, um den die Karenz zehn Monate übersteigt“ (`NOR40031556`,
   Fassung 1. 7. 2002 bis 27. 3. 2012; davor für den Karenzurlaub ebenso, `NOR12097973`). Für Urlaubsjahre, die davor endeten, gilt: War die Frist nach
   dieser Regel schon vor dem 28. 3. 2012 abgelaufen, bleibt der Anspruch verjährt; BGBl. I Nr. 19/2012 enthält keine Übergangsbestimmung, und Gesetze
   wirken nicht zurück (§ 5 ABGB, `NOR12017695`). Lief sie an diesem Tag noch, ist nicht geklärt, welche Regel gilt: Gerechnet wird mit beiden, bei
   verschiedenem Ausgang ist es `offen`. Wie viele Tage die zehn Monate haben, sagt das Gesetz nicht; das Modell rechnet mit 303 und mit 306. Die zwei
   Jahre sind in allen Fassungen seit 1990 gleich.
7. **Frühjahr 2020 (Folgerung):** Lief die Frist am 22. März 2020, wird sie um bis zu 40 Tage länger (§ 2 1. COVID-19-JuBG, gerechnet in
   `ABGB.VerjaehrungKlage`). Eine Entscheidung zum Urlaub ist dazu nicht gesucht. Fällt eine Karenz in dieselbe Zeit, zählt ein Tag, den beide
   erfassen, nur einmal (Folgerung, wie bei zwei Hemmungen in `AHG.Haftung`). Ist nicht angegeben, wann die Karenz begann, wird mit keinem und mit den
   meisten möglichen gemeinsamen Tagen gerechnet; gehen die Rechnungen auseinander, ist es `offen`.
8. **Karenz nach Ablauf (Folgerung):** Verlängert werden kann nur eine Frist, die noch läuft. Begann die Karenz erst, als der Anspruch schon verjährt
   war, zählt sie nicht. Ist ihr Beginn nicht angegeben, setzt das Modell voraus, dass sie rechtzeitig begann. Ob eine Karenz vor dem Ende des
   Urlaubsjahres zählt, sagt das Gesetz nicht ausdrücklich; das Modell zählt, was übergeben wird.
9. **Widersprüchliche Karenz:** Passen Monate und Tage nicht zusammen (ein Monat hat 28 bis 31 Tage), ist es nach den zwei Jahren `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 5 UrlG: Verjährung bei Klage in Kalendertagen, freier letzter Tag, Karenz in Tagen und Monaten; OGH 8 ObA 62/18b, RS0113021 | `ohne_hinweis_nie_sicher_verjaehrt`, `urlaub_klage_bis_zum_letzten_tag`, `urlaub_mit_hemmung_nie_verjaehrt`, `karenz_verlaengert_die_frist`, `urlaub_verjaehrung_beispiele`, `urlaub_covid_beispiele`, `urlaub_karenz_vor_2012`, `urlaub_karenz_vor_2000`, `urlaub_karenz_beispiele`, `urlaub_karenz_im_covid_zeitraum`, `gemeinsame_tage_grenzen`, `urlaub_karenz_nach_ablauf`, `urlaub_karenz_widerspruch`

namespace AustrianLawLean.UrlG.Verjaehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Lesarten (zusammen zusammen_ja_gdw)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.AHG.Haftung (covidVon covidBis)
open AustrianLawLean.ABGB.VerjaehrungKlage (verjaehrtBeiKlage klage_bis_zum_letzten_tag klage_mit_hemmung_nie_verjaehrt)

/-- Der Zeitraum einer Karenz, um den sich die Frist verlängert, in beiden Einheiten (Annahme 3). -/
structure Karenz where
  /-- Volle Monate der Karenz. -/
  monate : Nat
  /-- Kommt zu den vollen Monaten ein angebrochener dazu? -/
  angebrochen : Bool
  /-- Kalendertage der Karenz, erster und letzter Tag eingeschlossen. -/
  tage : Nat
  /-- Erster Tag einer Karenz ohne Unterbrechung. `none`: nicht angegeben oder mehrere Teile. -/
  beginn : Option Datum
  deriving DecidableEq, Repr

/-- Zahl der Monate, einen angebrochenen aufgerundet. -/
def Karenz.monateAufgerundet (z : Karenz) : Nat := z.monate + if z.angebrochen then 1 else 0

/-- Passen Monate und Tage zusammen? Jeder Monat hat 28 bis 31 Tage (Annahme 9). -/
def Karenz.stimmig (z : Karenz) : Bool := decide (28 * z.monate ≤ z.tage) && decide (z.tage ≤ 31 * z.monateAufgerundet)

/-- Der rechnerische letzte Tag der Frist, wenn die Karenz in Monaten gerechnet wird: zwei Jahre und `karenzMonate` nach dem Ende des Urlaubsjahres. -/
def letzterTagMonate (ende : Datum) (karenzMonate : Nat) : Datum := ende.plusMonate (24 + karenzMonate)

/-- Der rechnerische letzte Tag der Frist, wenn die Karenz in Kalendertagen gerechnet wird: `karenzTage` Tage nach dem Ende der zwei Jahre (Ende ab 2000). -/
def letzterTagTage (ende : Datum) (karenzTage : Nat) : Datum := (ende.plusMonate 24).plusTage karenzTage

/-- Wie `letzterTagTage`, auch wenn die zwei Jahre vor 2000 enden. Die Tageszählung beginnt mit dem 1. 1. 2000; der Kalender wiederholt sich alle 400
    Jahre, darum wird 400 Jahre später gerechnet und wieder zurück. -/
def letzterTagTageAlle (ende : Datum) (karenzTage : Nat) : Datum :=
  if (ende.plusMonate 24).jahr < 2000 then
    let d := letzterTagTage ⟨ende.jahr + 400, ende.monat, ende.tag⟩ karenzTage
    ⟨d.jahr - 400, d.monat, d.tag⟩
  else letzterTagTage ende karenzTage

/-- Verjährt, wenn eine von mehreren Rechnungen gilt und offen ist, welche? Einig oder `offen`; ohne Rechnung `offen`. -/
def beiEnden (k : Fristkalender) (ende klage : Datum) (hemmungBehauptet : Bool) : List Datum → Wertung
  | [] => .offen
  | [d] => verjaehrtBeiKlage k ende d klage hemmungBehauptet
  | d :: rest => zusammen (verjaehrtBeiKlage k ende d klage hemmungBehauptet) (beiEnden k ende klage hemmungBehauptet rest)

/-- Höchstzahl der Tage vom 22. 3. bis 30. 4. 2020, die eine Karenz von `tage` Tagen erfassen kann, wenn ihr Beginn nicht bekannt ist: nur Tage nach
    dem Beginn der Frist, und nicht mehr, als die verlängerte Frist in diese Zeit reicht (Annahme 7). -/
def doppelteTageHoechstens (ende : Datum) (tage : Nat) : Nat :=
  min tage (min (covidBis - max ende.toTag (covidVon - 1)) ((letzterTagMonate ende 0).toTag + tage + 1 - covidVon))

/-- Tage vom 22. 3. bis 30. 4. 2020, die eine Karenz von `tage` Tagen ab dem Tag `beginn` erfasst; sie zählen nur einmal (Annahme 7). -/
def doppelteTage (ende : Datum) (tage : Nat) (beginn : Datum) : Nat :=
  min (doppelteTageHoechstens ende tage) (min (beginn.toTag + tage) (covidBis + 1) - max beginn.toTag covidVon)

/-- Zieht `abzug` Tage vom rechnerischen letzten Tag `d` ab, nie unter das Ende der zwei Jahre. -/
def kuerze (ende : Datum) (abzug : Nat) (d : Datum) : Datum :=
  if abzug = 0 then d else Datum.ofTag (max (letzterTagMonate ende 0).toTag (d.toTag - abzug))

/-- Die Verjährung mit der ganzen Karenz: nur einig, wenn die Rechnung in Tagen und die in Monaten (ab- und aufgerundet) gleich ausgehen (Annahme 3),
    sonst `offen`. Tage, die auch § 2 1. COVID-19-JuBG erfasst, zählen einmal (Annahme 7). -/
def mitGanzerKarenz (k : Fristkalender) (ende klage : Datum) (z : Karenz) (hemmungBehauptet : Bool) : Wertung :=
  let rechne := fun abzug => beiEnden k ende klage hemmungBehauptet
    ([letzterTagTageAlle ende z.tage, letzterTagMonate ende z.monate, letzterTagMonate ende z.monateAufgerundet].map (kuerze ende abzug))
  match z.beginn with
  | some b => rechne (doppelteTage ende z.tage b)
  | none => zusammen (rechne 0) (rechne (doppelteTageHoechstens ende z.tage))

/-- Die Verjährung nach der Fassung bis 27. 3. 2012: Es verlängert nur der Teil der Karenz, der zehn Monate übersteigt, in Tagen (zehn Monate mit 306
    und mit 303 Tagen) und in Monaten (Annahme 6). -/
def mitTeilUeberZehnMonate (k : Fristkalender) (ende klage : Datum) (z : Karenz) (hemmungBehauptet : Bool) : Wertung :=
  beiEnden k ende klage hemmungBehauptet
    (if z.monateAufgerundet ≤ 10 then [letzterTagMonate ende 0]
     else [letzterTagTageAlle ende (z.tage - Datum.monateObergrenze 10), letzterTagTageAlle ende (z.tage - Datum.monateUntergrenze 10),
      letzterTagMonate ende (z.monate - 10), letzterTagMonate ende (z.monateAufgerundet - 10)])

/-- § 4 Abs 5 Satz 2 UrlG nach der maßgeblichen Fassung. Endete das Urlaubsjahr ab dem 28. 3. 2012, verlängert die ganze Karenz. Davor: War die Frist
    nach der alten Regel am 28. 3. 2012 schon abgelaufen, bleibt es dabei; sonst antwortet die Funktion nur, wenn beide Regeln gleich ausgehen (Annahme 6).
@key 10008376/p4/abs5/satz2 -/
def nachFassung (k : Fristkalender) (ende klage : Datum) (hemmungBehauptet : Bool) (z : Karenz) : Wertung :=
  if Datum.lt ende ⟨2012, 3, 28⟩ then
    if mitTeilUeberZehnMonate k ende ⟨2012, 3, 28⟩ z hemmungBehauptet = .ja then mitTeilUeberZehnMonate k ende klage z hemmungBehauptet
    else zusammen (mitTeilUeberZehnMonate k ende klage z hemmungBehauptet) (mitGanzerKarenz k ende klage z hemmungBehauptet)
  else mitGanzerKarenz k ende klage z hemmungBehauptet

/-- Zwei Jahre ohne und mit Karenz; `regel` sagt, wie die Karenz verlängert. Bis zum Ende der zwei Jahre ist nichts verjährt. Danach: eine
    widersprüchliche Karenz ergibt `offen` (Annahme 9), und eine Karenz, die erst nach der Verjährung begann, zählt nicht (Annahme 8). -/
def mitKarenz (k : Fristkalender) (ende klage : Datum) (karenz : Option Karenz) (hemmungBehauptet : Bool) (regel : Karenz → Wertung) : Wertung :=
  let ohne := verjaehrtBeiKlage k ende (letzterTagMonate ende 0) klage hemmungBehauptet
  match karenz with
  | none => ohne
  | some z =>
    if Datum.le klage (letzterTagMonate ende 0) then .nein
    else if z.stimmig then
      match z.beginn.map (fun b => verjaehrtBeiKlage k ende (letzterTagMonate ende 0) b hemmungBehauptet) with
      | some .ja => ohne
      | some .offen => zusammen ohne (regel z)
      | _ => regel z
    else .offen

/-- § 4 Abs 5 UrlG: Ist der Urlaubsanspruch aus dem Urlaubsjahr, das am `ende` endet, verjährt, wenn am Tag `klage` geklagt wird? Zwei Jahre, verlängert
    um eine Karenz (`none`: keine) nach der maßgeblichen Fassung (`nachFassung`). Bei behaupteter Hemmung oder Unterbrechung ist es nach dem Ende
    `offen`. Ob der Arbeitgeber auf die Verjährung hingewiesen hat, fragt diese Funktion nicht (`AngG.Arbeitsvertrag.unionsrechtlicherUrlaubVerjaehrt`).
@key 10008376/p4/abs5/satz1 -/
def verjaehrt (k : Fristkalender) (ende klage : Datum) (karenz : Option Karenz) (hemmungBehauptet : Bool) : Wertung :=
  mitKarenz k ende klage karenz hemmungBehauptet (nachFassung k ende klage hemmungBehauptet)

/-- Für Gesetze, bei denen nicht entschieden ist, ob der Urlaub ohne Aufforderung und Hinweis verjährt (LAG, HeimarbG): Ohne Hinweis wird aus `ja` ein
    `offen`. -/
def mitHinweis (w : Wertung) (hinweisErfolgt : Bool) : Wertung := if hinweisErfolgt then w else zusammen w .nein

/-- **Befund:** Ohne Hinweis ist nach `mitHinweis` nie etwas sicher verjährt; `nein` bleibt `nein`, und mit Hinweis ändert sich nichts. -/
theorem ohne_hinweis_nie_sicher_verjaehrt (w : Wertung) :
    mitHinweis w false ≠ .ja ∧ mitHinweis .nein false = .nein ∧ mitHinweis w true = w := by
  cases w <;> decide

/-- **Befund (§ 4 Abs 5):** Bis zum letzten Tag der zwei Jahre ist der Anspruch nicht verjährt, für jeden Kalender, mit und ohne Karenz. Mit Karenz
    heißt das: Sie verkürzt die Frist nie. -/
theorem urlaub_klage_bis_zum_letzten_tag (k : Fristkalender) (ende klage : Datum) (karenz : Option Karenz) (h : Bool)
    (hz : Datum.le klage (letzterTagMonate ende 0) = true) : verjaehrt k ende klage karenz h = .nein := by
  cases karenz with
  | none => exact klage_bis_zum_letzten_tag k ende _ klage h hz
  | some z => simp [verjaehrt, mitKarenz, hz]

/-- Hilfssatz: Bei behaupteter Hemmung ist keine Rechnung ein sicheres `ja`. -/
theorem bei_enden_mit_hemmung (k : Fristkalender) (ende klage : Datum) (l : List Datum) : beiEnden k ende klage true l ≠ .ja := by
  match l with
  | [] => simp [beiEnden]
  | [d] => exact klage_mit_hemmung_nie_verjaehrt k ende d klage
  | d :: e :: rest =>
    intro h
    exact klage_mit_hemmung_nie_verjaehrt k ende d klage ((zusammen_ja_gdw _ _).1 h).1

/-- Hilfssatz: dasselbe für die ganze Karenz. -/
theorem ganze_karenz_mit_hemmung (k : Fristkalender) (ende klage : Datum) (z : Karenz) : mitGanzerKarenz k ende klage z true ≠ .ja := by
  unfold mitGanzerKarenz
  dsimp only
  split
  · exact bei_enden_mit_hemmung k ende klage _
  · exact fun h => bei_enden_mit_hemmung k ende klage _ ((zusammen_ja_gdw _ _).1 h).1

/-- Ist eine Hemmung oder Unterbrechung behauptet (etwa ein langer Krankenstand, RS0113021), ist der Anspruch im Modell nie sicher verjährt, mit und
    ohne Karenz. -/
theorem urlaub_mit_hemmung_nie_verjaehrt (k : Fristkalender) (ende klage : Datum) (karenz : Option Karenz) :
    verjaehrt k ende klage karenz true ≠ .ja := by
  have ho := klage_mit_hemmung_nie_verjaehrt k ende (letzterTagMonate ende 0) klage
  have hr : ∀ z, nachFassung k ende klage true z ≠ .ja := by
    intro z
    unfold nachFassung
    split
    · split
      · exact bei_enden_mit_hemmung k ende klage _
      · exact fun h => ganze_karenz_mit_hemmung k ende klage z ((zusammen_ja_gdw _ _).1 h).2
    · exact ganze_karenz_mit_hemmung k ende klage z
  unfold verjaehrt mitKarenz
  dsimp only
  split
  · exact ho
  · split
    · simp
    · split
      · split
        · exact ho
        · exact fun h => ho ((zusammen_ja_gdw _ _).1 h).1
        · exact hr _
      · simp

/-- **Befund (§ 4 Abs 5 Satz 2):** Eine Karenz verkürzt die Frist nie: Was mit Karenz verjährt ist, dessen zwei Jahre sind auch ohne Karenz rechnerisch
    abgelaufen. -/
theorem karenz_verlaengert_die_frist (k : Fristkalender) (ende klage : Datum) (z : Karenz) (h : Bool)
    (hv : verjaehrt k ende klage (some z) h = .ja) : Datum.le klage (letzterTagMonate ende 0) = false := by
  cases hle : Datum.le klage (letzterTagMonate ende 0) with
  | false => rfl
  | true =>
    rw [urlaub_klage_bis_zum_letzten_tag k ende klage (some z) h hle] at hv
    exact absurd hv (by decide)

/-- Beispiele ohne Karenz. Urlaubsjahr bis 30. 9. 2024: am Mittwoch, 30. 9. 2026, nicht verjährt, am 1. 10. verjährt, bei behaupteter Hemmung `offen`.
    Urlaubsjahr bis 31. 12. 2026, Ende am Sonntag, 31. 12. 2028: am Dienstag, 2. 1. 2029, nicht verjährt (Neujahr ist frei), am 3. 1. verjährt. Urlaubsjahr
    bis 29. 2. 2024, Ende am Samstag, 28. 2. 2026: am Montag, 2. 3., nicht verjährt, am 3. 3. verjährt. Urlaubsjahr bis 26. 3. 2025, Ende am Karfreitag,
    26. 3. 2027: am Dienstag nach Ostern `offen`, am Mittwoch verjährt. Klage noch im Urlaubsjahr: nicht verjährt. -/
theorem urlaub_verjaehrung_beispiele :
    verjaehrt (argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 9, 30⟩ none false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 10, 1⟩ none false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 10, 1⟩ none true = .offen ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 2⟩ none false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 1, 3⟩ none false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2026, 3, 2⟩ none false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2026, 3, 3⟩ none false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2025, 3, 26⟩ ⟨2027, 3, 30⟩ none false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2025, 3, 26⟩ ⟨2027, 3, 31⟩ none false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2026, 6, 1⟩ none false = .nein := by
  decide +kernel

/-- Beispiele zu § 2 1. COVID-19-JuBG. Urlaubsjahr bis 31. 5. 2018, rechnerisches Ende am Sonntag, 31. 5. 2020: 40 Tage länger, am Freitag, 10. 7. 2020,
    nicht verjährt, am 11. 7. verjährt. Urlaubsjahr bis 31. 12. 2019, Ende am Freitag, 31. 12. 2021, und 40 Tage: am Mittwoch, 9. 2. 2022, nicht
    verjährt, am 10. 2. verjährt. Urlaubsjahr bis 31. 12. 2017, Ende am Dienstag, 31. 12. 2019: am 2. 1. 2020 verjährt. -/
theorem urlaub_covid_beispiele :
    verjaehrt (argKalender .offen) ⟨2018, 5, 31⟩ ⟨2020, 7, 10⟩ none false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2018, 5, 31⟩ ⟨2020, 7, 11⟩ none false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2019, 12, 31⟩ ⟨2022, 2, 9⟩ none false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2019, 12, 31⟩ ⟨2022, 2, 10⟩ none false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2017, 12, 31⟩ ⟨2020, 1, 2⟩ none false = .ja := by
  decide +kernel

/-- Beispiele zur Fassung bis 27. 3. 2012. Sechs Monate Karenz (184 Tage) verlängerten damals nicht: Endeten die zwei Jahre am Dienstag, 27. 3. 2012, ist der
    Anspruch am 28. 3. verjährt; endeten sie einen Tag später, ist es vom 29. 3. bis zum Ende der ganzen Karenz am Freitag, 28. 9. 2012, `offen`. Zwölf Monate
    (365 Tage), Urlaubsjahr bis 31. 12. 2005: Die Frist verlängert sich um zwei Monate bis Ende Februar 2008, am 28. 2. nicht verjährt, bis zum Montag, 3. 3.,
    `offen`, am 4. 3. verjährt. Genau zehn Monate verlängern nicht, am 1. 1. 2008 verjährt. Zehn Monate und elf Tage: im Jänner 2008 `offen`, am 1. 2. verjährt. Urlaubsjahr bis 27. 3. 2012 mit zwölf Monaten: am Montag,
    26. 5. 2014, nach beiden Regeln nicht verjährt, vom 27. 5. 2014 bis 27. 3. 2015 `offen`, danach verjährt. Urlaubsjahr bis 28. 3. 2012: ganze
    Karenz, am Montag, 30. 3. 2015, nicht verjährt, am 31. 3. verjährt. -/
theorem urlaub_karenz_vor_2012 :
    verjaehrt (argKalender .offen) ⟨2010, 3, 27⟩ ⟨2012, 3, 27⟩ (some ⟨6, false, 184, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2010, 3, 27⟩ ⟨2012, 3, 28⟩ (some ⟨6, false, 184, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2010, 3, 28⟩ ⟨2012, 3, 28⟩ (some ⟨6, false, 184, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2010, 3, 28⟩ ⟨2012, 3, 29⟩ (some ⟨6, false, 184, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2010, 3, 28⟩ ⟨2012, 9, 28⟩ (some ⟨6, false, 184, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2010, 3, 28⟩ ⟨2012, 9, 29⟩ (some ⟨6, false, 184, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2005, 12, 31⟩ ⟨2008, 2, 28⟩ (some ⟨12, false, 365, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2005, 12, 31⟩ ⟨2008, 2, 29⟩ (some ⟨12, false, 365, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2005, 12, 31⟩ ⟨2008, 3, 3⟩ (some ⟨12, false, 365, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2005, 12, 31⟩ ⟨2008, 3, 4⟩ (some ⟨12, false, 365, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2009, 12, 31⟩ ⟨2012, 1, 3⟩ (some ⟨10, false, 304, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2005, 12, 31⟩ ⟨2008, 1, 1⟩ (some ⟨10, false, 304, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2005, 12, 31⟩ ⟨2008, 1, 1⟩ (some ⟨10, true, 315, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2005, 12, 31⟩ ⟨2008, 1, 31⟩ (some ⟨10, true, 315, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2005, 12, 31⟩ ⟨2008, 2, 1⟩ (some ⟨10, true, 315, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 27⟩ ⟨2014, 5, 26⟩ (some ⟨12, false, 365, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 27⟩ ⟨2014, 5, 27⟩ (some ⟨12, false, 365, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 27⟩ ⟨2015, 3, 27⟩ (some ⟨12, false, 365, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 27⟩ ⟨2015, 3, 28⟩ (some ⟨12, false, 365, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 28⟩ ⟨2015, 3, 30⟩ (some ⟨12, false, 365, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 28⟩ ⟨2015, 3, 31⟩ (some ⟨12, false, 365, none⟩) false = .ja := by
  decide +kernel

/-- Beispiele zu Fristen, deren zwei Jahre vor 2000 enden. Die Tagesrechnung stimmt auch dort: 365 Tage nach dem 31. 12. 1997 ist der 31. 12. 1998, zehn Tage
    nach dem 31. 3. 1998 der 10. 4. 1998. Urlaubsjahr bis 31. 12. 1995 mit zwölf Monaten Karenz: am 1. 6. 2000 verjährt. Urlaubsjahr bis 31. 12. 1996: mit sechs
    Monaten am 1. 2. 1999 verjährt, mit 22 Monaten am 1. 7. 1999 nicht, außer die Karenz begann erst am 1. 6. 1999, nach dem Ablauf. Urlaubsjahr bis 31. 3. 1997 mit 22 Monaten
    (670 Tagen), davon zählen zwölf: am 29. 3. 2000 nicht verjährt, bis zum Montag, 3. 4., `offen`, am 4. 4. verjährt. -/
theorem urlaub_karenz_vor_2000 :
    verjaehrt (argKalender .offen) ⟨1995, 12, 31⟩ ⟨2000, 6, 1⟩ (some ⟨12, false, 365, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨1996, 12, 31⟩ ⟨1999, 2, 1⟩ (some ⟨6, false, 181, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨1996, 12, 31⟩ ⟨1999, 7, 1⟩ (some ⟨22, false, 670, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨1996, 12, 31⟩ ⟨1999, 7, 1⟩ (some ⟨22, false, 670, some ⟨1999, 6, 1⟩⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨1997, 3, 31⟩ ⟨2000, 3, 29⟩ (some ⟨22, false, 670, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨1997, 3, 31⟩ ⟨2000, 3, 30⟩ (some ⟨22, false, 670, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨1997, 3, 31⟩ ⟨2000, 4, 3⟩ (some ⟨22, false, 670, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨1997, 3, 31⟩ ⟨2000, 4, 4⟩ (some ⟨22, false, 670, none⟩) false = .ja ∧
    letzterTagTageAlle ⟨1995, 12, 31⟩ 365 = ⟨1998, 12, 31⟩ ∧
    letzterTagTageAlle ⟨1996, 3, 31⟩ 10 = ⟨1998, 4, 10⟩ ∧
    letzterTagTageAlle ⟨1997, 12, 31⟩ 1 = ⟨2000, 1, 1⟩ ∧
    letzterTagTageAlle ⟨1998, 1, 1⟩ 1 = ⟨2000, 1, 2⟩ := by
  decide +kernel

/-- Beispiele zu Karenz und § 2 1. COVID-19-JuBG, Urlaubsjahr bis 31. 12. 2018, zwei Monate (61 Tage). Karenz 1. 3. bis 30. 4. 2020: Sie erfasst alle 40 Tage, die
    Frist wird nur um die Karenz länger, am 1. 3. 2021 nicht verjährt, am 2. 3. `offen`, am 3. 3. verjährt. Karenz 1. 4. bis 31. 5. 2020: 30 gemeinsame Tage, also
    zehn Tage mehr, am 10. 3. nicht verjährt, am 12. 3. `offen`, am 13. 3. verjährt. Karenz ab 1. 5. 2020: kein gemeinsamer Tag, 40 Tage mehr, am 9. 4. nicht
    verjährt, am 12. 4. `offen`, am 13. 4. verjährt. Beginn nicht angegeben: vom 2. 3. bis 12. 4. `offen`. Karenz von 20 Tagen ab 1. 4. 2020: am 9. 2. 2021 nicht
    verjährt, am 23. 2. verjährt. Karenz vom 1. bis 22. 3. 2020: ein gemeinsamer Tag, am 11. 3. 2021 `offen`, am 12. 3. verjährt. -/
theorem urlaub_karenz_im_covid_zeitraum :
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 1⟩ (some ⟨2, false, 61, some ⟨2020, 3, 1⟩⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 2⟩ (some ⟨2, false, 61, some ⟨2020, 3, 1⟩⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 3⟩ (some ⟨2, false, 61, some ⟨2020, 3, 1⟩⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 10⟩ (some ⟨2, false, 61, some ⟨2020, 4, 1⟩⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 12⟩ (some ⟨2, false, 61, some ⟨2020, 4, 1⟩⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 13⟩ (some ⟨2, false, 61, some ⟨2020, 4, 1⟩⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 4, 9⟩ (some ⟨2, false, 61, some ⟨2020, 5, 1⟩⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 4, 12⟩ (some ⟨2, false, 61, some ⟨2020, 5, 1⟩⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 4, 13⟩ (some ⟨2, false, 61, some ⟨2020, 5, 1⟩⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 1⟩ (some ⟨2, false, 61, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 2⟩ (some ⟨2, false, 61, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 4, 12⟩ (some ⟨2, false, 61, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 4, 13⟩ (some ⟨2, false, 61, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 2, 9⟩ (some ⟨0, true, 20, some ⟨2020, 4, 1⟩⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 2, 10⟩ (some ⟨0, true, 20, some ⟨2020, 4, 1⟩⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 2, 23⟩ (some ⟨0, true, 20, some ⟨2020, 4, 1⟩⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 11⟩ (some ⟨0, true, 22, some ⟨2020, 3, 1⟩⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2018, 12, 31⟩ ⟨2021, 3, 12⟩ (some ⟨0, true, 22, some ⟨2020, 3, 1⟩⟩) false = .ja := by
  decide +kernel

/-- Die gemeinsamen Tage von Karenz und Frühjahr 2020 an den Rändern. Karenz ab 1. 3. 2020: mit 21 Tagen (bis 21. 3.) keiner, mit 22 Tagen einer, mit 31 zehn, mit 61
    alle 40; ab 30. 4. einer, ab 1. 5. keiner. Es zählen nur Tage nach dem Beginn der Frist: Ende des Urlaubsjahres am 10. 4. 2020 höchstens 20, am
    30. 4. keiner. Beginn unbekannt: höchstens so viele, wie die Karenz Tage hat (20) und wie die verlängerte Frist in die Zeit reicht (Fristende mit Karenz am 31. 3.
    2020: zehn; am 1. 3. 2020: keiner). -/
theorem gemeinsame_tage_grenzen :
    doppelteTage ⟨2018, 12, 31⟩ 21 ⟨2020, 3, 1⟩ = 0 ∧ doppelteTage ⟨2018, 12, 31⟩ 22 ⟨2020, 3, 1⟩ = 1 ∧
    doppelteTage ⟨2018, 12, 31⟩ 31 ⟨2020, 3, 1⟩ = 10 ∧ doppelteTage ⟨2018, 12, 31⟩ 61 ⟨2020, 3, 1⟩ = 40 ∧
    doppelteTage ⟨2018, 12, 31⟩ 61 ⟨2020, 4, 30⟩ = 1 ∧ doppelteTage ⟨2018, 12, 31⟩ 61 ⟨2020, 5, 1⟩ = 0 ∧
    doppelteTageHoechstens ⟨2020, 4, 10⟩ 61 = 20 ∧ doppelteTageHoechstens ⟨2020, 4, 30⟩ 61 = 0 ∧
    doppelteTageHoechstens ⟨2018, 12, 31⟩ 61 = 40 ∧ doppelteTageHoechstens ⟨2018, 12, 31⟩ 20 = 20 ∧
    doppelteTageHoechstens ⟨2018, 1, 1⟩ 90 = 10 ∧ doppelteTageHoechstens ⟨2017, 12, 31⟩ 61 = 0 := by
  decide +kernel

/-- Beispiele zu Annahme 8, zwölf Monate Karenz. Urlaubsjahr bis 30. 9. 2024, Frist bis Mittwoch, 30. 9. 2026: Eine Karenz ab dem 1. 10. 2026 kommt zu spät, der
    Anspruch ist an diesem Tag verjährt. Beginnt sie am 30. 9. 2026, ist er am 30. 9. 2027 nicht verjährt, am 1. 10. 2027 schon. Fristende am Karfreitag,
    26. 3. 2027, Karenz ab Dienstag nach Ostern: Ob die Frist da noch lief, ist `offen`, am 28. 3. 2028 ist der Anspruch jedenfalls verjährt. -/
theorem urlaub_karenz_nach_ablauf :
    verjaehrt (argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 10, 1⟩ (some ⟨12, false, 365, some ⟨2026, 10, 1⟩⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2024, 9, 30⟩ ⟨2027, 9, 30⟩ (some ⟨12, false, 365, some ⟨2026, 9, 30⟩⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2024, 9, 30⟩ ⟨2027, 10, 1⟩ (some ⟨12, false, 365, some ⟨2026, 9, 30⟩⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2025, 3, 26⟩ ⟨2027, 6, 1⟩ (some ⟨12, false, 366, some ⟨2027, 3, 30⟩⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2025, 3, 26⟩ ⟨2028, 3, 28⟩ (some ⟨12, false, 366, some ⟨2027, 3, 30⟩⟩) false = .ja := by
  decide +kernel

/-- Beispiele zu Annahme 9: null Monate und 1000 Tage passen nicht zusammen, nach den zwei Jahren ist es `offen`, bis dahin nicht verjährt. Zwei Monate
    haben im Modell 56 bis 62 Tage. -/
theorem urlaub_karenz_widerspruch :
    verjaehrt (argKalender .offen) ⟨2024, 9, 30⟩ ⟨2026, 9, 30⟩ (some ⟨0, false, 1000, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2024, 9, 30⟩ ⟨2036, 10, 1⟩ (some ⟨0, false, 1000, none⟩) false = .offen ∧
    Karenz.stimmig ⟨2, false, 56, none⟩ = true ∧
    Karenz.stimmig ⟨2, false, 55, none⟩ = false ∧
    Karenz.stimmig ⟨2, false, 62, none⟩ = true ∧
    Karenz.stimmig ⟨2, false, 63, none⟩ = false ∧
    Karenz.stimmig ⟨2, true, 63, none⟩ = true := by
  decide +kernel

/-- Beispiele mit Karenz, Urlaubsjahr bis 31. 12. 2026. Zwei volle Monate, 1. 7. bis 31. 8. 2027 (62 Tage): nach Monaten endet die Frist am Mittwoch,
    28. 2. 2029, nach Tagen am Samstag, 3. 3., also am Montag, 5. 3.: am 28. 2. nicht verjährt, vom 1. bis 5. 3. `offen`, am 6. 3. verjährt. Zwölf Monate
    (365 Tage): beide Rechnungen enden am Montag, 31. 12. 2029, am 1. 1. 2030 verjährt. 6. 5. 2027 bis 9. 1. 2029 (615 Tage, 20 volle Monate und ein
    angebrochener): am Montag, 2. 9. 2030, nach jeder Rechnung nicht verjährt, vom 3. bis 30. 9. `offen`, am 1. 10. verjährt. -/
theorem urlaub_karenz_beispiele :
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 2, 28⟩ (some ⟨2, false, 62, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 3, 1⟩ (some ⟨2, false, 62, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 3, 5⟩ (some ⟨2, false, 62, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 3, 6⟩ (some ⟨2, false, 62, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ (some ⟨12, false, 365, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 1, 1⟩ (some ⟨12, false, 365, none⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 2⟩ (some ⟨20, true, 615, none⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 3⟩ (some ⟨20, true, 615, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 30⟩ (some ⟨20, true, 615, none⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 10, 1⟩ (some ⟨20, true, 615, none⟩) false = .ja := by
  decide +kernel

end AustrianLawLean.UrlG.Verjaehrung
