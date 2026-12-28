import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Feuerwehrgesetz 2015: feuerpolizeiliche Beschau (§§ 14 bis 16, § 87 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Feuerwehrgesetz 2015 (Gesetzesnummer 20001094), Gesamtfassung abgerufen am 27. Dezember 2026. Dokumente:
§ 14 `LNO40015091`, § 15 `LNO40015092`, § 16 `LNO40015093`, § 87 `LNO40054123`.

## Geltungsbeginn

§§ 14 bis 16 seit 1. Jänner 2016 (§ 88 Abs 1; dieselben Dokumente in der Fassung vom 2. Jänner 2016). Die Frist des § 14
Abs 1 beginnt nach § 87 Abs 1 rückwirkend mit 1. Jänner 2011. Die Funktionen geben vor dem 1. Jänner 2016 `none`.

**§ 14 Abs 1 NÖ FG 2015 (Auszug):** „Die Brandsicherheit von Bauwerken ist mindestens einmal innerhalb von 10 Jahren zu
überprüfen.“
**§ 87 Abs 1 NÖ FG 2015:** „Die Überprüfungsfrist gemäß § 14 Abs. 1 beginnt rückwirkend mit 1. Jänner 2011. Nach diesem
Zeitpunkt bereits durchgeführte Überprüfungen gelten als Erfüllung der Überprüfungspflicht.“
**§ 15 Abs 1 NÖ FG 2015 (Auszug):** „Der zuständige Rauchfangkehrer hat den Eigentümer oder Nutzungsberechtigten des
Bauwerks spätestens zwei Monate vor Durchführung der feuerpolizeilichen Beschau zu verständigen . Vier Wochen vor dem Termin
der Durchführung bis zum ordnungsgemäßen Abschluss ist ein Wechsel des Rauchfangkehrers nicht zulässig.“
**§ 15 Abs 7 NÖ FG 2015 (Auszug):** „… obwohl eine nachweisliche Verständigung erfolgte und keine schriftliche Mitteilung der
Verhinderung 48 Stunden vor dem Beschautermin beim Rauchfangkehrer einlangte.“

## Lesarten

* **Zehn Jahre:** gezählt ab der letzten Überprüfung (ab 1. Jänner 2011, wenn es seither keine gab) bis zum gleich
  bezeichneten Tag zehn Jahre später. Fällt dieser Tag auf einen Samstag, Sonntag oder Feiertag, ist offen, ob die Frist auf
  den nächsten Werktag rückt (der Text ordnet für diese Überprüfungsfrist keine Verfahrensregel an;
  `Fristende.rechtzeitigMitOderOhneVerschiebung`). Für ein nach dem 1. Jänner 2011 errichtetes Bauwerk ohne Überprüfung sagt der Text
  nicht, ob der Zeitraum 2011 oder mit der Errichtung beginnt: bis 31. Dezember 2020 `ja`, nach zehn Jahren ab Errichtung
  `nein`, dazwischen `offen`.
* **Zwei Monate** (Rückwärtsfrist): vorwärts und rückwärts gezählt; gehen die Ergebnisse auseinander (Monatsende) oder
  hängt es an einem freien Tag, ist die Antwort `offen` (`rueckwaertsGewahrt`).
* **Vier Wochen** (Wechselsperre): ein bloßer Zeitablauf, ab dem 28. Tag vor dem Termin, ohne Verschiebung; die Gegenlesart
  würde die Sperre an einem freien Tag früher beginnen lassen.
* **§ 16:** Ohne ordnungsgemäße Verständigung besteht bei der regelmäßigen Beschau keine Zutrittspflicht (LVwG, nicht
  höchstgerichtlich).
* **Nachbeschau (§ 15 Abs 4):** die zwei Monate des § 15 Abs 1 nennt der Text nur für die Beschau; ohne Bescheid ist
  die Zutrittspflicht bei der Nachbeschau `offen`.
* **§ 15 Abs 7:** war zwar nachweislich, aber nicht zwei Monate vorher verständigt, ist die Kostenpflicht `offen`.
* **§ 15 Abs 7 Satz 2:** „48 Stunden vor dem Beschautermin“ heißt: die Mitteilung langt spätestens 48 Stunden vorher ein.
  Ohne nachweisliche Verständigung entsteht aus diesem Satz keine Kostenpflicht.

## Nicht modelliert

* § 14 Abs 2 (Beschau außer der Reihe bei begründetem Verdacht): eine Befugnis ohne Merkmal neben dem Verdacht; der
  Zutritt dazu ist in `zutrittZuGestatten`.
* § 14 Abs 3 (Prüfgegenstände), § 15 Abs 1 Sätze 1 bis 4 (welcher Rauchfangkehrer, Durchführungsplan), Abs 6 (Auskunftsperson),
  Abs 8 (Höhe der Kosten durch Verordnung).
* § 16 Abs 1 (Vorlage von Unterlagen) außer der Zutritts- und Auskunftspflicht.
* Die Folgen für das Verwaltungsverfahren (AVG), Vollstreckung.

@nicht-modelliert 20001094/p14/abs2: Befugnis der Gemeinde bei begründetem Verdacht, ohne weiteres Merkmal; die Zutrittsfrage steht bei § 16 Abs 2.
@nicht-modelliert 20001094/p14/abs3: Prüfgegenstand: verweist auf alle feuerpolizeilichen Vorschriften und offene Missstände.
@nicht-modelliert 20001094/p15/abs1/satz1-4: Wer die Beschau durchführt und wie sie geplant wird (Gewerbeberechtigung, Zuständigkeit, Durchführungsplan).
@nicht-modelliert 20001094/p15/abs2/satz3: Niederschrift über das Ergebnis und Übermittlung an die Gemeinde auf Verlangen.
@nicht-modelliert 20001094/p15/abs2/satz4: Bekanntgabe an eine andere zuständige Behörde.
@nicht-modelliert 20001094/p15/abs6: Wer bei Betrieben zusätzlich beizuziehen ist (Teilnehmer, ohne Rechtsfolge im Modell).
@nicht-modelliert 20001094/p15/abs7/satz3-4: Einhebung der Kosten durch den Rauchfangkehrer und Vorschreibung durch die Gemeinde bei Nichtzahlung.
@nicht-modelliert 20001094/p15/abs8: Höhe der Kosten durch Verordnung der Landesregierung.
@nicht-modelliert 20001094/p16/abs1/satz2: Vorlage von Unterlagen, soweit erforderlich; ob sie erforderlich sind, sagt der Einzelfall.
@nicht-modelliert 20001094/p87/abs2-4: Durch LGBl. Nr. 62/2020 entfallen.
@nicht-modelliert 20001094/p87/abs5-13: Übergangsrecht der Feuerwehrorganisation, nicht der Beschau.

## Rechtsprechung

Abfrage ‚feuerpolizeiliche Beschau‘ im RIS am 27. Dezember 2026 (Entscheidungstexte): ordentliche Gerichte 12, VwGH 6,
LVwG 39 Treffer. Ausgewertet sind nur die unten genannten Entscheidungen; nicht alle Treffer sind gelesen.

* LVwG Niederösterreich LVwG-S-1757/001-2018, 17. 5. 2019: die Verletzung der Mitwirkungspflicht ‚Gestattung des Zutritts‘ »setzt die Durchführung einer feuerpolizeilichen Beschau im Sinne des § 15 NÖ Feuerwehrgesetz 2015 tatbildlich voraus« (ECLI:AT:LVWGNI:2019:LVwG.S.1757.001.2018).
* LVwG Niederösterreich LVwG-S-1553/001-2022, 14. 7. 2023, nach einer verkürzt angekündigten Beschau: »war der Beschwerdeführer somit gegenständlich auch nicht verpflichtet, den Zutritt zur Durchführung der feuerpolizeilichen Beschau zu gestatten« (ECLI:AT:LVWGNI:2023:LVwG.S.1553.001.2022). Darauf stützt sich `zutrittZuGestatten`.
* LVwG Niederösterreich LVwG-S-978/001-2023, 4. 7. 2024 (ECLI:AT:LVWGNI:2024:LVwG.S.978.001.2023): das Überprüfungsintervall
  läuft rückwirkend ab 1. Jänner 2011, unabhängig von Fertigstellungsmeldungen (stützt `naechsteBis`).
* LVwG Niederösterreich LVwG-S-533/001-2025, 10. 7. 2025: »Die Mitwirkungspflichten gemäß § 16 NÖ FG 2015 bei einer Nachbeschau können nur zur Anwendung gelangen, wenn diese dem NÖ FG 2015« entsprechend angeordnet wurde (ECLI:AT:LVWGNI:2025:LVwG.S.533.001.2025); dort fehlte der Bescheid nach § 15 Abs 2 (stützt `nachbeschauNoetig`).
-/

-- Modultabelle: §§ 14 bis 16, 87 Abs 1 NÖ FG 2015 (feuerpolizeiliche Beschau alle zehn Jahre, Verständigung, Mängel, Kosten) | `beschau_vor_frist`, `beschau_nach_frist`, `verstaendigung_ja_wahrt_zwei_monate`

namespace AustrianLawLean.NOeFwG.Feuerbeschau

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 88 Abs 1: Inkrafttreten. -/
def giltAb : Datum := ⟨2016, 1, 1⟩

/-- § 87 Abs 1: Beginn der Überprüfungsfrist. -/
def fristBeginn : Datum := ⟨2011, 1, 1⟩

/-- Der rechnerisch letzte Tag, an dem die nächste Beschau erfolgen muss: zehn Jahre nach der letzten; ohne Beschau seit 2011 endet
bei einem am 1. Jänner 2011 bestehenden Bauwerk der mit 1. Jänner 2011 beginnende Zeitraum mit 31. Dezember 2020. `letzte = none`: seit 2011 keine.
@key 20001094/p87/abs1 -/
def naechsteBis (letzte : Option Datum) : Datum :=
  match letzte with
    | some d => if Datum.lt d fristBeginn then ⟨2020, 12, 31⟩ else Datum.plusJahre d 10
    | none => ⟨2020, 12, 31⟩

/-- § 14 Abs 1: Ist die Frist der regelmäßigen Beschau am Tag `tag` noch gewahrt, wenn seit `letzte` keine stattfand?
`errichtet` ist der Tag, seit dem das Bauwerk besteht. `ja` bis zum rechnerischen Ende, `nein` danach; `offen`, wenn das Ende
auf einen freien Tag fällt und sich die Lesarten unterscheiden, oder wenn bei einem nach dem 1. Jänner 2011 errichteten
Bauwerk ohne Beschau offen ist, ab wann gezählt wird. Vor dem 1. Jänner 2016 und vor der Errichtung `none`.
@key 20001094/p14/abs1 -/
def fristGewahrt (letzte : Option Datum) (errichtet tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb || Datum.lt tag errichtet then none else
  some (if (letzte.all (fun d => Datum.lt d fristBeginn)) && Datum.lt fristBeginn errichtet then
      if rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre errichtet 10) tag = .nein then .nein
      else if rechtzeitigMitOderOhneVerschiebung (naechsteBis letzte) tag = .ja then .ja
      else .offen
    else rechtzeitigMitOderOhneVerschiebung (naechsteBis letzte) tag)

/-- Der Tag zwei Monate vor `termin`, rückwärts gezählt. -/
def zweiMonateVor (termin : Datum) : Datum :=
  Datum.plusMonate ⟨termin.jahr - 1, termin.monat, termin.tag⟩ 10

/-- Rückwärts berechnete Frist „spätestens … vor“: `vorwaerts` sagt, ob der Zeitraum ab der Handlung vorwärts gezählt
reicht, `letzter` ist der rückwärts gezählte letzte Tag. `ja`, wenn die Handlung beide Zählweisen wahrt und auch vor einem
vorgezogenen Werktag liegt; `nein`, wenn sie beide verfehlt; sonst `offen`. Für Handlungen vor 2000 rechnet der Kalender
nicht: `offen`. -/
def rueckwaertsGewahrt (vorwaerts : Bool) (handlung letzter : Datum) : Wertung :=
  let frueh := vorangehenderWerktag argKalender letzter.toTag
  if handlung.jahr < 2000 then .offen
  else if vorwaerts && decide (handlung.toTag ≤ frueh) then .ja
  else if !vorwaerts && Datum.lt letzter handlung then .nein
  else .offen

/-- § 15 Abs 1 Satz 5: Die Verständigung muss spätestens zwei Monate vor der Beschau erfolgen.
@key 20001094/p15/abs1/satz5 -/
def verstaendigungRechtzeitig (verstaendigung termin : Datum) : Option Wertung :=
  if Datum.lt termin giltAb then none else
  some (rueckwaertsGewahrt (Datum.le (Datum.plusMonate verstaendigung 2) termin) verstaendigung (zweiMonateVor termin))

/-- § 15 Abs 1 Satz 6: Ab vier Wochen vor dem Termin ist ein Wechsel des Rauchfangkehrers bis zum ordnungsgemäßen
Abschluss unzulässig.
@key 20001094/p15/abs1/satz6 -/
def wechselZulaessig (wechsel termin : Datum) (abgeschlossen : Bool) : Option Bool :=
  if Datum.lt termin giltAb then none else some (abgeschlossen || Datum.lt (Datum.plusTage wechsel 28) termin)

/-- § 15 Abs 5 Z 1 bis 3: Feuerwehrkommandant (oder benanntes Mitglied) als Sachverständiger.
@key 20001094/p15/abs5 -/
def kommandantBeizuziehen (tag : Datum) (erhoehteBrandgefahrOderErschwernis personenrisiko brandschutzeinrichtung : Bool) :
    Option Bool :=
  if Datum.lt tag giltAb then none else
  some (erhoehteBrandgefahrOderErschwernis || personenrisiko || brandschutzeinrichtung)

/-- Ergebnis einer Beschau, soweit § 15 Abs 2 daran anknüpft. `inAngemessenerFristBehoben := false` heißt: Die vom
Rauchfangkehrer gesetzte Frist ist abgelaufen, und bei ihrem Ablauf war der Mangel nicht behoben (auch wenn er später
behoben wurde). Solange die Frist läuft, ist die Eingabe `true`: Sie ist nicht versäumt. -/
structure Befund where
  mangel : Bool
  inAngemessenerFristBehoben : Bool
  unmittelbareGefahr : Bool
  verweigert : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 2 Sätze 1 und 2: Muss der Rauchfangkehrer der Gemeinde schriftlich anzeigen?
@key 20001094/p15/abs2/satz1
@key 20001094/p15/abs2/satz2 -/
def anzeigePflicht (tag : Datum) (b : Befund) : Option Bool :=
  if Datum.lt tag giltAb then none else
  some ((b.mangel && (!b.inAngemessenerFristBehoben || b.unmittelbareGefahr)) || b.verweigert)

/-- § 15 Abs 2 letzter Satz: Muss die Gemeinde die Behebung nach diesem Satz mit Bescheid auftragen? Nur für
feuerpolizeiliche Mängel, die nicht innerhalb der Frist des Rauchfangkehrers behoben wurden.
@key 20001094/p15/abs2/satz5 -/
def behebungsbescheid (tag : Datum) (feuerpolizeilich : Bool) (b : Befund) : Option Bool :=
  if Datum.lt tag giltAb then none else some (feuerpolizeilich && b.mangel && !b.inAngemessenerFristBehoben)

/-- § 15 Abs 3: Bei Gefahr im Verzug verfügt die Gemeinde die Maßnahmen auf Kosten, wenn die sofortige Behebung nicht
sichergestellt ist.
@key 20001094/p15/abs3 -/
def ersatzvornahmeSofort (tag : Datum) (gefahrImVerzug behebungSichergestellt : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else some (gefahrImVerzug && !behebungSichergestellt)

/-- § 15 Abs 4: Nachbeschau, wenn ein Bescheid nach Abs 2 die Behebung aufgetragen hat und dessen Frist abgelaufen ist. Ist die
Behebung auf andere geeignete Weise nachgewiesen, „kann“ sie entfallen: dann `offen` (Ermessen).
@key 20001094/p15/abs4 -/
def nachbeschauNoetig (tag : Datum) (bescheid fristAbgelaufen : Bool) (andersNachgewiesen : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (if bescheid && fristAbgelaufen then Wertung.oder (Wertung.nicht andersNachgewiesen) .offen else .nein)

/-- Wofür Kosten verlangt werden. -/
inductive Kostenfall where
  /-- Durchgeführte Beschau oder Nachbeschau (§ 15 Abs 7 Satz 1). -/
  | durchgefuehrt
  /-- Die Beschau konnte nicht durchgeführt werden; `meldungStunden` = Stunden, die die schriftliche Mitteilung der
  Verhinderung vor dem Termin einlangte (`none`: keine). -/
  | gescheitert (nachweislichVerstaendigt fristgerecht : Bool) (meldungStunden : Option Nat)
  deriving DecidableEq, Repr

/-- § 15 Abs 7 Sätze 1 und 2: Kostentragung durch Eigentümer oder Nutzungsberechtigten. War nachweislich, aber nicht zwei
Monate vorher verständigt, ist offen, ob Satz 2 diese Verständigung meint.
@key 20001094/p15/abs7/satz1
@key 20001094/p15/abs7/satz2 -/
def kostenpflicht (tag : Datum) (fall : Kostenfall) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (match fall with
    | .durchgefuehrt => .ja
    | .gescheitert verst fristgerecht meldung =>
        if !verst || meldung.any (fun h => decide (48 ≤ h)) then .nein else if fristgerecht then .ja else .offen)

/-- Art der Überprüfung. -/
inductive Beschauart where
  /-- Regelmäßige Beschau (§ 14 Abs 1). -/
  | regelmaessig
  /-- Beschau wegen begründeten Verdachts (§ 14 Abs 2). -/
  | anlass
  /-- Nachbeschau (§ 15 Abs 4). -/
  | nachbeschau
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2: Ist Zutritt zu gestatten? `angekuendigt`: der Eigentümer oder Nutzungsberechtigte wurde
ordnungsgemäß (§ 15 Abs 1: zwei Monate vorher) verständigt; `zugestimmt`: er war mit einer kürzeren Frist einverstanden;
`bescheid`: ein Bescheid verpflichtet ihn. Bei der regelmäßigen Beschau besteht die Pflicht nur dann (Lesart des LVwG
Niederösterreich, siehe Rechtsprechung); bei Anlass- und Nachbeschau ist sie ohne Bescheid offen.
@key 20001094/p16/abs1/satz1
@key 20001094/p16/abs2 -/
def zutrittZuGestatten (tag : Datum) (art : Beschauart) (angekuendigt zugestimmt bescheid : Bool) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (if bescheid then .ja
    else match art with
      | .regelmaessig => Wertung.ofBool (angekuendigt || zugestimmt)
      | .anlass => .offen
      | .nachbeschau => .offen)

/-! ## Sätze -/

/-- Bis zum rechnerischen Ende und bis zum verschobenen Ende ist die Frist gewahrt. -/
theorem beschau_vor_frist (letzte : Option Datum) (errichtet tag : Datum) (h : Datum.lt tag giltAb = false)
    (hv : Datum.lt tag errichtet = false) (ha : Datum.lt fristBeginn errichtet = false)
    (e : tag.toTag ≤ (naechsteBis letzte).toTag)
    (e' : tag.toTag ≤ (fristendeAvg33 (naechsteBis letzte)).toTag) :
    fristGewahrt letzte errichtet tag = some .ja := by
  unfold fristGewahrt
  rw [h, hv, ha]
  simp only [Bool.and_false, Bool.or_self, Bool.false_eq_true, ite_false]
  unfold rechtzeitigMitOderOhneVerschiebung Ende.aus
  by_cases c : (naechsteBis letzte).toTag = (fristendeAvg33 (naechsteBis letzte)).toTag
  · simp [c, Ende.rechtzeitig, Wertung.ofBool, e']
  · simp [c, Ende.rechtzeitig, e]

/-- Nach dem rechnerischen und dem verschobenen Ende ist die Frist versäumt. -/
theorem beschau_nach_frist (letzte : Option Datum) (errichtet tag : Datum) (h : Datum.lt tag giltAb = false)
    (hv : Datum.lt tag errichtet = false) (ha : Datum.lt fristBeginn errichtet = false)
    (e : (naechsteBis letzte).toTag < tag.toTag)
    (e' : (fristendeAvg33 (naechsteBis letzte)).toTag < tag.toTag) :
    fristGewahrt letzte errichtet tag = some .nein := by
  unfold fristGewahrt
  rw [h, hv, ha]
  simp only [Bool.and_false, Bool.or_self, Bool.false_eq_true, ite_false]
  unfold rechtzeitigMitOderOhneVerschiebung Ende.aus
  have n1 : ¬ tag.toTag ≤ (naechsteBis letzte).toTag := Nat.not_le.mpr e
  have n2 : ¬ tag.toTag ≤ (fristendeAvg33 (naechsteBis letzte)).toTag := Nat.not_le.mpr e'
  by_cases c : (naechsteBis letzte).toTag = (fristendeAvg33 (naechsteBis letzte)).toTag
  · simp [c, Ende.rechtzeitig, Wertung.ofBool, n2]
  · simp [c, Ende.rechtzeitig, n1, e']

/-- Ein `ja` zur Verständigung gibt es nur, wenn von ihr an vorwärts gezählt zwei Monate bis zum Termin liegen. -/
theorem verstaendigung_ja_wahrt_zwei_monate (v termin : Datum) (h : verstaendigungRechtzeitig v termin = some .ja) :
    Datum.le (Datum.plusMonate v 2) termin = true := by
  unfold verstaendigungRechtzeitig rueckwaertsGewahrt at h
  split at h
  · simp at h
  · cases c : Datum.le (Datum.plusMonate v 2) termin
    · simp [c] at h
      split at h
      · simp at h
      · split at h <;> simp at h
    · rfl

/-! ## Beispiele -/

example : naechsteBis none = ⟨2020, 12, 31⟩ := by decide +kernel
example : naechsteBis (some ⟨2009, 5, 5⟩) = ⟨2020, 12, 31⟩ := by decide +kernel
example : naechsteBis (some ⟨2016, 6, 15⟩) = ⟨2026, 6, 15⟩ := by decide +kernel
example : fristGewahrt (some ⟨2016, 6, 15⟩) ⟨1990, 1, 1⟩ ⟨2026, 6, 15⟩ = some .ja := by decide +kernel
example : fristGewahrt (some ⟨2016, 6, 15⟩) ⟨1990, 1, 1⟩ ⟨2026, 6, 16⟩ = some .nein := by decide +kernel
-- 13. Juni 2026 ist ein Samstag: ob die Frist bis Montag läuft, ist offen.
example : fristGewahrt (some ⟨2016, 6, 13⟩) ⟨1990, 1, 1⟩ ⟨2026, 6, 15⟩ = some .offen := by decide +kernel
example : fristGewahrt (some ⟨2016, 6, 13⟩) ⟨1990, 1, 1⟩ ⟨2026, 6, 16⟩ = some .nein := by decide +kernel
example : fristGewahrt none ⟨1990, 1, 1⟩ ⟨2015, 12, 31⟩ = none := by decide +kernel
example : fristGewahrt (some ⟨2016, 6, 15⟩) ⟨1990, 1, 1⟩ ⟨2026, 6, 1⟩ = some .ja :=
  beschau_vor_frist _ _ _ (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
example : fristGewahrt (some ⟨2016, 6, 15⟩) ⟨1990, 1, 1⟩ ⟨2027, 1, 4⟩ = some .nein :=
  beschau_nach_frist _ _ _ (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)

-- 2022 errichtet, nie beschaut: ob ab 2011 oder ab Errichtung gezählt wird, ist offen.
example : fristGewahrt none ⟨2022, 5, 2⟩ ⟨2026, 1, 1⟩ = some .offen := by decide +kernel
example : fristGewahrt none ⟨2022, 5, 2⟩ ⟨2032, 5, 4⟩ = some .nein := by decide +kernel
example : fristGewahrt none ⟨2012, 5, 2⟩ ⟨2020, 12, 31⟩ = some .ja := by decide +kernel
example : fristGewahrt none ⟨2022, 5, 2⟩ ⟨2021, 1, 1⟩ = none := by decide +kernel

example : verstaendigungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ = some .ja := by decide +kernel
example : verstaendigungRechtzeitig ⟨2026, 3, 12⟩ ⟨2026, 5, 11⟩ = some .nein := by decide +kernel
-- Monatsende: vorwärts gezählt reicht der 31. Dezember, rückwärts gezählt nur der 28.
example : verstaendigungRechtzeitig ⟨2025, 12, 31⟩ ⟨2026, 2, 28⟩ = some .offen := by decide +kernel
example : verstaendigungRechtzeitig ⟨2025, 12, 23⟩ ⟨2026, 2, 28⟩ = some .ja := by decide +kernel
-- Der rückwärts gezählte letzte Tag ist ein Sonntag (8. März 2026): ob dann nur der Freitag genügt, ist offen.
example : verstaendigungRechtzeitig ⟨2026, 3, 8⟩ ⟨2026, 5, 8⟩ = some .offen := by decide +kernel
example : Datum.le (Datum.plusMonate ⟨2026, 3, 10⟩ 2) ⟨2026, 5, 11⟩ = true :=
  verstaendigung_ja_wahrt_zwei_monate _ _ (by decide +kernel)
example : verstaendigungRechtzeitig ⟨2015, 9, 1⟩ ⟨2015, 12, 1⟩ = none := by decide +kernel
example : verstaendigungRechtzeitig ⟨1999, 9, 1⟩ ⟨2016, 3, 1⟩ = some .offen := by decide +kernel
example : wechselZulaessig ⟨2026, 5, 3⟩ ⟨2026, 6, 1⟩ false = some true := by decide +kernel
example : wechselZulaessig ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ false = some false := by decide +kernel
example : wechselZulaessig ⟨2026, 6, 4⟩ ⟨2026, 6, 1⟩ true = some true := by decide +kernel
example : kommandantBeizuziehen ⟨2026, 1, 1⟩ false false false = some false := by decide +kernel
example : kommandantBeizuziehen ⟨2026, 1, 1⟩ true false false = some true := by decide +kernel
example : kommandantBeizuziehen ⟨2026, 1, 1⟩ false true false = some true := by decide +kernel
example : kommandantBeizuziehen ⟨2026, 1, 1⟩ false false true = some true := by decide +kernel

example : anzeigePflicht ⟨2026, 1, 1⟩ ⟨true, false, false, false⟩ = some true := by decide +kernel
example : anzeigePflicht ⟨2026, 1, 1⟩ ⟨true, true, false, false⟩ = some false := by decide +kernel
example : anzeigePflicht ⟨2026, 1, 1⟩ ⟨true, true, true, false⟩ = some true := by decide +kernel
example : anzeigePflicht ⟨2026, 1, 1⟩ ⟨false, false, true, false⟩ = some false := by decide +kernel
example : anzeigePflicht ⟨2026, 1, 1⟩ ⟨false, false, false, true⟩ = some true := by decide +kernel
example : behebungsbescheid ⟨2026, 1, 1⟩ true ⟨true, false, false, false⟩ = some true := by decide +kernel
example : behebungsbescheid ⟨2026, 1, 1⟩ true ⟨true, true, false, false⟩ = some false := by decide +kernel
example : behebungsbescheid ⟨2026, 1, 1⟩ false ⟨true, false, false, false⟩ = some false := by decide +kernel
example : ersatzvornahmeSofort ⟨2026, 1, 1⟩ true false = some true := by decide +kernel
example : ersatzvornahmeSofort ⟨2026, 1, 1⟩ true true = some false := by decide +kernel
example : ersatzvornahmeSofort ⟨2026, 1, 1⟩ false false = some false := by decide +kernel
example : nachbeschauNoetig ⟨2026, 1, 1⟩ true true .ja = some .offen := by decide +kernel
example : nachbeschauNoetig ⟨2026, 1, 1⟩ true true .nein = some .ja := by decide +kernel
example : nachbeschauNoetig ⟨2026, 1, 1⟩ false true .nein = some .nein := by decide +kernel
example : nachbeschauNoetig ⟨2026, 1, 1⟩ true false .nein = some .nein := by decide +kernel
example : kostenpflicht ⟨2026, 1, 1⟩ .durchgefuehrt = some .ja := by decide +kernel
example : kostenpflicht ⟨2026, 1, 1⟩ (.gescheitert true true (some 48)) = some .nein := by decide +kernel
example : kostenpflicht ⟨2026, 1, 1⟩ (.gescheitert true true (some 47)) = some .ja := by decide +kernel
example : kostenpflicht ⟨2026, 1, 1⟩ (.gescheitert true true none) = some .ja := by decide +kernel
example : kostenpflicht ⟨2026, 1, 1⟩ (.gescheitert true false none) = some .offen := by decide +kernel
example : kostenpflicht ⟨2026, 1, 1⟩ (.gescheitert false false none) = some .nein := by decide +kernel
example : zutrittZuGestatten ⟨2026, 1, 1⟩ .anlass false false false = some .offen := by decide +kernel
example : zutrittZuGestatten ⟨2026, 1, 1⟩ .anlass false false true = some .ja := by decide +kernel
example : zutrittZuGestatten ⟨2026, 1, 1⟩ .regelmaessig true false false = some .ja := by decide +kernel
example : zutrittZuGestatten ⟨2026, 1, 1⟩ .regelmaessig false true false = some .ja := by decide +kernel
example : zutrittZuGestatten ⟨2026, 1, 1⟩ .regelmaessig false false false = some .nein := by decide +kernel
example : zutrittZuGestatten ⟨2026, 1, 1⟩ .nachbeschau false false false = some .offen := by decide +kernel
example : zutrittZuGestatten ⟨2015, 1, 1⟩ .regelmaessig true false false = none := by decide +kernel

end AustrianLawLean.NOeFwG.Feuerbeschau
