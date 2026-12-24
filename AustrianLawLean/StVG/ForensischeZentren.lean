import AustrianLawLean.StVG.PflichtenGefangener

/-!
# Forensisch-therapeutische Zentren (§ 158 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 158 (`NOR40250229`), seit 1. März 2023, davor `NOR40145186`.

§ 158 Abs 1 und 2 wurde zum 1. März 2023 neu benannt (forensisch-therapeutisches Zentrum statt Anstalt für geistig abnorme Rechtsbrecher, § 181 Abs 32). Im Vergleich mit dem Wortlaut vom 28. Februar 2023 (`NOR40145186`) sind die hier gerechneten Regeln gleich; das Modell rechnet sie deshalb ohne Stichtag. Die Abs 3 bis 5 sind unverändert.

Zitate:
* **§ 158 StVG:**
  * § 158 Abs 1 Satz 1: „Die strafrechtliche Unterbringung in einem forensisch-therapeutischen Zentrum ist in den dafür besonders bestimmten Anstalten oder in den dafür besonders bestimmten Außenstellen der Anstalten zum Vollzug von Freiheitsstrafen zu vollziehen, soweit in diesem Bundesgesetz nichts anderes bestimmt wird.“
  * § 158 Abs 1 Satz 2: „§ 8 Abs. 4 gilt dem Sinne nach.“
  * § 158 Abs 2 Satz 1: „In den forensisch-therapeutischen Zentren darf auch der Strafvollzug an Strafgefangenen durchgeführt werden, die wegen ihres psychischen Zustandes in anderen Vollzugsanstalten nicht sachgemäß behandelt werden können oder die sich wegen psychischer Besonderheiten nicht für den allgemeinen Vollzug eignen.“
  * § 158 Abs 2 Satz 2: „Dies gilt für den Vollzug der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher und für den Vollzug der Unterbringung in einer Anstalt für gefährliche Rückfallstäter dem Sinne nach.“
  * § 158 Abs 3 Satz 1: „Bei der Einrichtung von Anstalten, die der Unterbringung nach § 21 Abs. 1 des Strafgesetzbuches dienen, ist insbesondere auf die Erfordernisse Bedacht zu nehmen, die sich im Zusammenhang mit der psychiatrischen Behandlung der Untergebrachten (§ 165) ergeben.“
  * § 158 Abs 3 Satz 2: „Die Anstalten sind zur Führung und Aufbewahrung von Krankengeschichten zu verpflichten.“
  * § 158 Abs 4 Satz 1: „Die Unterbringung nach § 21 Abs. 1 des Strafgesetzbuches darf durch Aufnahme in eine öffentliche Krankenanstalt für Psychiatrie vollzogen werden, wenn“
  * § 158 Abs 4 Z 1: „unter Berücksichtigung des Zustandes des unterzubringenden Rechtsbrechers mit den Einrichtungen das Auslangen gefunden werden kann, wie sie in der öffentlichen Krankenanstalt für die Unterbringung von psychisch Kranken nach dem Unterbringungsgesetz bestehen, im Fall einer besonderen Vereinbarung (§ 167a Abs. 3 zweiter Satz) aber mit den danach vorgesehenen Einrichtungen;“
  * § 158 Abs 4 Z 2: „der Rechtsbrecher und sein gesetzlicher Vertreter ihre Zustimmung erteilen und“
  * § 158 Abs 4 Z 3: „dem Leiter der Krankenanstalt Gelegenheit zu einer Äußerung gegeben worden ist.“
  * § 158 Abs 5: „Die Unterbringung nach § 21 Abs. 2 des Strafgesetzbuches darf auch in besonderen Abteilungen der Anstalten zum Vollzug von Freiheitsstrafen vollzogen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz): § 158 2 Treffer. VwGH und VfGH nicht abgefragt.
* **§ 158 Abs 4, OGH RS0110008:** Wird ein nach § 21 Abs 2 StGB Verurteilter in eine öffentliche Krankenanstalt für Psychiatrie überstellt, ist das Unterbringungsgericht für das Unterbringungsverfahren mit den Einschränkungen des § 71 StVG zuständig (zum früheren Wortlaut; nicht gerechnet).
* **OGH RS0053912:** betrifft die Zuständigkeit (Beschluss eines unzuständigen Gerichts); nicht einschlägig für die Rechnung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Kein gesetzlicher Vertreter (Abs 4 Z 2):** Verlangt wird die Zustimmung des Rechtsbrechers ‚und sein gesetzlicher Vertreter‘. Gibt es keinen Vertreter, sagt der Text nicht, ob dessen Zustimmung entfällt; das Modell gibt ‚offen‘ aus.

## Befunde

* **Aufnahme in die Krankenanstalt (`stvgKrankenanstaltAufnahme`):** Auslangen der Einrichtungen, Zustimmung und Äußerungsgelegenheit sind nebeneinander nötig.

**Annahmen:** Tatfragen sind Eingaben. Kosten regelt § 158 nicht. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* @nicht-modelliert p158/abs1/satz2: sinngemäße Geltung von § 8 Abs 4; Verweisung ohne eigene Voraussetzung
* @nicht-modelliert p158/abs3/satz1: Bedachtnahme bei der Einrichtung von Anstalten; Planungsgebot ohne Rechtsfolge im Einzelfall

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 158 StVG (Vollzugsort und Aufnahme in eine Krankenanstalt), OGH RS0110008 | `stvgVollzugsort`, `stvgKrankenanstaltAufnahme`

namespace AustrianLawLean.StVG.ForensischeZentren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)

/-- § 158 Abs 1 Satz 1: Die Unterbringung in einem forensisch-therapeutischen Zentrum ist in dafür besonders bestimmten Anstalten oder Außenstellen zu vollziehen, soweit
    nichts anderes bestimmt ist.
@key p158/abs1/satz1 -/
def vollzugInBesondererAnstalt (strafrechtlicheUnterbringung abweichendBestimmt : Bool) : Folge :=
  if abweichendBestimmt then .nichtGeregelt else Folge.angeordnet (Wertung.ofBool strafrechtlicheUnterbringung)

/-- § 158 Abs 2 Satz 1: In den Zentren darf Strafvollzug an Gefangenen erfolgen, die wegen ihres psychischen Zustands anderswo nicht sachgemäß behandelt werden können oder
    sich wegen psychischer Besonderheiten nicht für den allgemeinen Vollzug eignen.
@key p158/abs2/satz1 -/
def strafvollzugImZentrum (anderswoNichtSachgemaessBehandelbar nichtFuerAllgemeinenVollzugGeeignet : Wertung) : Folge :=
  Folge.angeordnet (Wertung.oder anderswoNichtSachgemaessBehandelbar nichtFuerAllgemeinenVollzugGeeignet)

/-- § 158 Abs 2 Satz 2: Dasselbe gilt für die Unterbringung Entwöhnungsbedürftiger und gefährlicher Rückfallstäter.
@key p158/abs2/satz2 -/
def massnahmeImZentrum (entwoehnungOderRueckfallstaeter : Bool) (anderswoNichtSachgemaessBehandelbar nichtFuerAllgemeinenVollzugGeeignet : Wertung) : Folge :=
  Folge.angeordnet (Wertung.und (Wertung.ofBool entwoehnungOderRueckfallstaeter) (Wertung.oder anderswoNichtSachgemaessBehandelbar nichtFuerAllgemeinenVollzugGeeignet))

/-- § 158 Abs 3 Satz 2: Die Anstalten für die Unterbringung nach § 21 Abs 1 StGB sind zur Führung und Aufbewahrung von Krankengeschichten verpflichtet.
@key p158/abs3/satz2 -/
def krankengeschichtenFuehren (anstaltNachP21Abs1 : Bool) : Folge := Folge.angeordnet (Wertung.ofBool anstaltNachP21Abs1)

/-- § 158 Abs 4: Die Unterbringung nach § 21 Abs 1 StGB darf durch Aufnahme in eine öffentliche Krankenanstalt für Psychiatrie vollzogen werden, wenn mit deren
    Einrichtungen (bei besonderer Vereinbarung nach § 167a Abs 3 mit den dort vorgesehenen) das Auslangen gefunden werden kann, der Rechtsbrecher und sein gesetzlicher
    Vertreter zustimmen und der Leiter Gelegenheit zur Äußerung hatte.
@key p158/abs4/satz1
@key p158/abs4/z1
@key p158/abs4/z2
@key p158/abs4/z3 -/
def aufnahmeInKrankenanstalt (unterbringungNachP21Abs1 hatGesetzlichenVertreter rechtsbrecherStimmtZu vertreterStimmtZu leiterHatteGelegenheit : Bool)
    (auslangenMitEinrichtungen : Wertung) : Folge :=
  let rest := Folge.wenn (Wertung.und auslangenMitEinrichtungen (Wertung.ofBool leiterHatteGelegenheit))
  if !unterbringungNachP21Abs1 then .ausgeschlossen
  else if !rechtsbrecherStimmtZu then .ausgeschlossen
  else if hatGesetzlichenVertreter && !vertreterStimmtZu then .ausgeschlossen
  else if hatGesetzlichenVertreter then rest
  else if rest == .ausgeschlossen then .ausgeschlossen
  else .offen

/-- § 158 Abs 5: Die Unterbringung nach § 21 Abs 2 StGB darf auch in besonderen Abteilungen der Anstalten zum Vollzug von Freiheitsstrafen vollzogen werden.
@key p158/abs5 -/
def besondereAbteilungErlaubt (unterbringungNachP21Abs2 : Bool) : Folge :=
  if unterbringungNachP21Abs2 then .besteht else .nichtGeregelt

/-! ## Grenzfälle -/

/-- § 158 Abs 1 bis 3 und 5. -/
theorem stvgVollzugsort :
    vollzugInBesondererAnstalt true false = .besteht ∧ vollzugInBesondererAnstalt false false = .nichtGeregelt ∧ vollzugInBesondererAnstalt true true = .nichtGeregelt
      ∧ strafvollzugImZentrum .ja .nein = .besteht ∧ strafvollzugImZentrum .nein .ja = .besteht ∧ strafvollzugImZentrum .nein .nein = .nichtGeregelt
      ∧ strafvollzugImZentrum .offen .nein = .offen
      ∧ massnahmeImZentrum true .ja .nein = .besteht ∧ massnahmeImZentrum false .ja .ja = .nichtGeregelt ∧ massnahmeImZentrum true .nein .nein = .nichtGeregelt
      ∧ krankengeschichtenFuehren true = .besteht ∧ krankengeschichtenFuehren false = .nichtGeregelt
      ∧ besondereAbteilungErlaubt true = .besteht ∧ besondereAbteilungErlaubt false = .nichtGeregelt := by decide

/-- § 158 Abs 4. -/
theorem stvgKrankenanstaltAufnahme :
    aufnahmeInKrankenanstalt true true true true true .ja = .besteht ∧ aufnahmeInKrankenanstalt false true true true true .ja = .ausgeschlossen
      ∧ aufnahmeInKrankenanstalt true true false true true .ja = .ausgeschlossen ∧ aufnahmeInKrankenanstalt true true true false true .ja = .ausgeschlossen
      ∧ aufnahmeInKrankenanstalt true true true true false .ja = .ausgeschlossen ∧ aufnahmeInKrankenanstalt true true true true true .nein = .ausgeschlossen
      ∧ aufnahmeInKrankenanstalt true true true true true .offen = .offen ∧ aufnahmeInKrankenanstalt true false true false true .ja = .offen
      ∧ aufnahmeInKrankenanstalt true false true false false .ja = .ausgeschlossen ∧ aufnahmeInKrankenanstalt true false true false true .nein = .ausgeschlossen := by decide

end AustrianLawLean.StVG.ForensischeZentren
