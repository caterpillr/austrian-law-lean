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
* **Krankenstand hemmt (OGH RS0113021; 9 ObA 32/24g, 26. 6. 2024, `JJT_20240626_OGH0002_009OBA00032_24G0000_000`):** Kann der Urlaub »infolge
  krankheitsbedingter Arbeitsunfähigkeit« nicht verbraucht werden, ist die Verjährung »seit Beginn des Krankenstands gehemmt«. Im Modell ist das eine
  behauptete Hemmung (`offen`). Betriebliche Schwierigkeiten hemmen nicht (OGH
  RS0112066).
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
5. Daten sind gültige Kalendertage ab dem 1. 1. 2000. Eine Klage vor dem Ende des Urlaubsjahres ist nicht verjährt; ob der Anspruch schon entstanden ist
   (§ 2 Abs 2 UrlG), prüft das Modul nicht.
6. **Ältere Fassungen:** Bis 27. 3. 2012 verlängerte sich die Frist nur „um jenen Zeitraum, um den die Karenz zehn Monate übersteigt“ (`NOR40031556`,
   Fassung 1. 7. 2002 bis 27. 3. 2012; davor für den Karenzurlaub ebenso, `NOR12097973`). Welche Fassung für eine Karenz um diesen Tag gilt, ist nicht
   geprüft. Für Urlaubsjahre, die davor endeten, rechnet das Modell mit der ganzen Karenz und ohne Karenz; dazwischen ist es `offen`. Die zwei Jahre
   sind in allen Fassungen seit 1990 gleich.
7. **Frühjahr 2020 (Folgerung):** Lief die Frist am 22. März 2020, wird sie um bis zu 40 Tage länger (§ 2 1. COVID-19-JuBG, gerechnet in
   `ABGB.VerjaehrungKlage`). Eine Entscheidung zum Urlaub ist dazu nicht gesucht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 5 UrlG: Verjährung bei Klage in Kalendertagen, freier letzter Tag, Karenz in Tagen und Monaten; OGH 8 ObA 62/18b, RS0113021 | `urlaub_klage_bis_zum_letzten_tag`, `urlaub_mit_hemmung_nie_verjaehrt`, `karenz_verlaengert_die_frist`, `urlaub_verjaehrung_beispiele`, `urlaub_covid_beispiele`, `urlaub_karenz_vor_2012`, `urlaub_karenz_beispiele`

namespace AustrianLawLean.UrlG.Verjaehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Lesarten (zusammen zusammen_ja_gdw)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ABGB.VerjaehrungKlage (verjaehrtBeiKlage klage_bis_zum_letzten_tag klage_mit_hemmung_nie_verjaehrt verjaehrt_nur_nach_ablauf)

/-- Der Zeitraum einer Karenz, um den sich die Frist verlängert, in beiden Einheiten (Annahme 3). -/
structure Karenz where
  /-- Volle Monate der Karenz. -/
  monate : Nat
  /-- Kommt zu den vollen Monaten ein angebrochener dazu? -/
  angebrochen : Bool
  /-- Kalendertage der Karenz, erster und letzter Tag eingeschlossen. -/
  tage : Nat
  deriving DecidableEq, Repr

/-- Der rechnerische letzte Tag der Frist, wenn die Karenz in Monaten gerechnet wird: zwei Jahre und `karenzMonate` nach dem Ende des Urlaubsjahres. -/
def letzterTagMonate (ende : Datum) (karenzMonate : Nat) : Datum := ende.plusMonate (24 + karenzMonate)

/-- Der rechnerische letzte Tag der Frist, wenn die Karenz in Kalendertagen gerechnet wird: `karenzTage` Tage nach dem Ende der zwei Jahre. -/
def letzterTagTage (ende : Datum) (karenzTage : Nat) : Datum := (ende.plusMonate 24).plusTage karenzTage

/-- Die Verjährung mit der ganzen Karenz: nur einig, wenn die Rechnung in Tagen und die in Monaten gleich ausgehen (Annahme 3), sonst `offen`. -/
def mitGanzerKarenz (k : Fristkalender) (ende klage : Datum) (z : Karenz) (hemmungBehauptet : Bool) : Wertung :=
  zusammen (verjaehrtBeiKlage k ende (letzterTagTage ende z.tage) klage hemmungBehauptet)
    (zusammen (verjaehrtBeiKlage k ende (letzterTagMonate ende z.monate) klage hemmungBehauptet)
      (verjaehrtBeiKlage k ende (letzterTagMonate ende (z.monate + if z.angebrochen then 1 else 0)) klage hemmungBehauptet))

/-- § 4 Abs 5 UrlG: Ist der Urlaubsanspruch aus dem Urlaubsjahr, das am `ende` endet, verjährt, wenn am Tag `klage` geklagt wird? Zwei Jahre, verlängert
    um eine Karenz (`none`: keine; `mitGanzerKarenz`). Endete das Urlaubsjahr vor dem 28. 3. 2012, verlängerte höchstens ein Teil der Karenz (Annahme 6):
    Die Funktion antwortet dann nur, wenn es ohne und mit der ganzen Karenz gleich ausgeht. Bei behaupteter Hemmung oder Unterbrechung ist es nach dem
    Ende `offen`. -/
def verjaehrt (k : Fristkalender) (ende klage : Datum) (karenz : Option Karenz) (hemmungBehauptet : Bool) : Wertung :=
  match karenz with
  | none => verjaehrtBeiKlage k ende (letzterTagMonate ende 0) klage hemmungBehauptet
  | some z =>
    if Datum.lt ende ⟨2012, 3, 28⟩ then
      zusammen (mitGanzerKarenz k ende klage z hemmungBehauptet) (verjaehrtBeiKlage k ende (letzterTagMonate ende 0) klage hemmungBehauptet)
    else mitGanzerKarenz k ende klage z hemmungBehauptet

/-- Hilfssatz: Mit Karenz verjährt heißt auch, mit der ganzen Karenz verjährt. -/
theorem verjaehrt_mit_ganzer_karenz (k : Fristkalender) (ende klage : Datum) (z : Karenz) (h : Bool) (hv : verjaehrt k ende klage (some z) h = .ja) :
    mitGanzerKarenz k ende klage z h = .ja := by
  unfold verjaehrt at hv
  dsimp only at hv
  split at hv
  · exact ((zusammen_ja_gdw _ _).1 hv).1
  · exact hv

/-- **Befund (§ 4 Abs 5 Satz 1):** Bis zum letzten Tag der zwei Jahre ist der Anspruch nicht verjährt, für jeden Kalender. -/
theorem urlaub_klage_bis_zum_letzten_tag (k : Fristkalender) (ende klage : Datum) (h : Bool)
    (hz : Datum.le klage (letzterTagMonate ende 0) = true) : verjaehrt k ende klage none h = .nein :=
  klage_bis_zum_letzten_tag k ende _ klage h hz

/-- Ist eine Hemmung oder Unterbrechung behauptet (etwa ein langer Krankenstand, RS0113021), ist der Anspruch im Modell nie sicher verjährt, mit und
    ohne Karenz. -/
theorem urlaub_mit_hemmung_nie_verjaehrt (k : Fristkalender) (ende klage : Datum) (karenz : Option Karenz) :
    verjaehrt k ende klage karenz true ≠ .ja := by
  cases karenz with
  | none => exact klage_mit_hemmung_nie_verjaehrt k ende _ klage
  | some z =>
    intro h
    exact klage_mit_hemmung_nie_verjaehrt k ende _ klage ((zusammen_ja_gdw _ _).1 (verjaehrt_mit_ganzer_karenz k ende klage z true h)).1

/-- **Befund (§ 4 Abs 5 Satz 2):** Eine Karenz verkürzt die Frist nie: Was mit Karenz verjährt ist, dessen zwei Jahre sind auch ohne Karenz rechnerisch
    abgelaufen (für gültige Daten ab 2000). -/
theorem karenz_verlaengert_die_frist (k : Fristkalender) (ende klage : Datum) (z : Karenz) (h : Bool) (he : ende.gueltig = true)
    (he2 : 2000 ≤ ende.jahr) (hs : klage.gueltig = true) (hv : verjaehrt k ende klage (some z) h = .ja) :
    Datum.lt (letzterTagMonate ende 0) klage = true := by
  have hm := verjaehrt_nur_nach_ablauf k ende _ klage h
    ((zusammen_ja_gdw _ _).1 ((zusammen_ja_gdw _ _).1 (verjaehrt_mit_ganzer_karenz k ende klage z h hv)).2).1
  unfold letzterTagMonate at hm ⊢
  have hj : 2000 ≤ (ende.plusMonate (24 + z.monate)).jahr := by simp only [Datum.plusMonate]; omega
  have hs2 : 2000 ≤ klage.jahr := by
    have hm' := hm
    unfold Datum.lt at hm'
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hm'
    omega
  have h1 := Datum.toTag_lt _ _ (Datum.plusMonate_klemmt ende (24 + z.monate) he).1 hs hj hm
  have h2 := Datum.plusMonate_mono_monate ende (24 + 0) (24 + z.monate) he he2 (by omega)
  exact Datum.lt_of_toTag_lt _ _ (Datum.plusMonate_klemmt ende (24 + 0) he).1 hs hs2 (Nat.lt_of_le_of_lt h2 h1)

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

/-- Beispiele zur Fassung bis 27. 3. 2012, zwölf Monate Karenz (365 Tage). Urlaubsjahr bis 27. 3. 2012: am Donnerstag, 27. 3. 2014, nicht verjährt, am
    28. 3. 2014 und am Freitag, 27. 3. 2015, `offen`, am Montag, 30. 3. 2015, verjährt. Urlaubsjahr bis 28. 3. 2012: am Freitag, 27. 3. 2015, nicht
    verjährt. -/
theorem urlaub_karenz_vor_2012 :
    verjaehrt (argKalender .offen) ⟨2012, 3, 27⟩ ⟨2014, 3, 27⟩ (some ⟨12, false, 365⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 27⟩ ⟨2014, 3, 28⟩ (some ⟨12, false, 365⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 27⟩ ⟨2015, 3, 27⟩ (some ⟨12, false, 365⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 27⟩ ⟨2015, 3, 30⟩ (some ⟨12, false, 365⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2012, 3, 28⟩ ⟨2015, 3, 27⟩ (some ⟨12, false, 365⟩) false = .nein := by
  decide +kernel

/-- Beispiele mit Karenz, Urlaubsjahr bis 31. 12. 2026. Zwei volle Monate, 1. 7. bis 31. 8. 2027 (62 Tage): nach Monaten endet die Frist am Mittwoch,
    28. 2. 2029, nach Tagen am Samstag, 3. 3., also am Montag, 5. 3.: am 28. 2. nicht verjährt, vom 1. bis 5. 3. `offen`, am 6. 3. verjährt. Zwölf Monate
    (365 Tage): beide Rechnungen enden am Montag, 31. 12. 2029, am 1. 1. 2030 verjährt. 6. 5. 2027 bis 9. 1. 2029 (615 Tage, 20 volle Monate und ein
    angebrochener): am Montag, 2. 9. 2030, nach jeder Rechnung nicht verjährt, vom 3. bis 30. 9. `offen`, am 1. 10. verjährt. -/
theorem urlaub_karenz_beispiele :
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 2, 28⟩ (some ⟨2, false, 62⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 3, 1⟩ (some ⟨2, false, 62⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 3, 5⟩ (some ⟨2, false, 62⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 3, 6⟩ (some ⟨2, false, 62⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ (some ⟨12, false, 365⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 1, 1⟩ (some ⟨12, false, 365⟩) false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 2⟩ (some ⟨20, true, 615⟩) false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 3⟩ (some ⟨20, true, 615⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 30⟩ (some ⟨20, true, 615⟩) false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 10, 1⟩ (some ⟨20, true, 615⟩) false = .ja := by
  decide +kernel

end AustrianLawLean.UrlG.Verjaehrung
