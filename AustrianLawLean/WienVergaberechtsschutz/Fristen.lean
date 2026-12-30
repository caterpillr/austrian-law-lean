import AustrianLawLean.LandesVergabe.Fristkern

/-!
# Wiener Vergaberechtsschutzgesetz 2020 (WVRG 2020): Antrags-, Folgen-, Einwendungs- und Entscheidungsfristen, Mutwillensstrafe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer `20000606`. Dokumentnummern (`LWI…`): § 9 `LWI40014251`, § 17 `LWI40014259`, § 18 `LWI40014260`, § 19 `LWI40014261`,
§ 22 `LWI40014264`, § 24 `LWI40014266`, § 27 `LWI40014269`, § 29 `LWI40014271`, § 30 `LWI40014272`, § 31 `LWI40014273`.

## Modelliert

* § 18 Abs 1 mit § 19 Abs 1 und 2: Antrag auf Nichtigerklärung, zehn bzw. 15 Tage (Direktvergabe zehn Tage ab Kenntnis), längstens
  bis zur Zuschlagserteilung oder Widerrufserklärung (`antragsEnde`, `direktEnde`).
* § 19 Abs 3: Anfechtung der Ausschreibung bis sieben Tage vor Ablauf der Angebotsfrist (Lesart: acht Tage davor sicher), wenn
  diese mehr als 17 bzw. 22 Tage beträgt (`ausschreibungEnde`).
* § 22 Abs 3: zehn Tage für begründete Einwendungen (`einwendungsEnde`).
* § 29 Abs 2 mit § 9 Abs 2: Feststellungsantrag, sechs Monate ab dem Tag, an dem man vom Zuschlag oder Widerruf wusste oder
  wissen konnte, bei rechtzeitig beantragter Verfahrenshilfe ab der Zustellung (`feststellungsEnde`).
* § 29 Abs 4: Der Feststellungsantrag nach § 28 Abs 1 ist unzulässig, wenn der Verstoß mit einer Nachprüfung geltend gemacht
  werden konnte (`feststellungRechtzeitig`).
* § 31 Abs 6 und 7: Frist, bis zu der der Antrag eingebracht sein muss, damit die Abs 2 bis 5 gelten (`abs6Ende`,
  `abs6Rechtzeitig`).
* § 24, § 27 Abs 2 und § 30 Abs 2: Entscheidungsfristen (`entscheidungNichtigerklaerung`, `entscheidungEinstweilig`,
  `entscheidungFeststellung`).
* § 17 Abs 1: Höchstgrenze der Mutwillensstrafe (`mutwillenstrafeImRahmen`, in Cent).

## Geltungsbeginn

Die Fassung gilt seit 12. August 2020 (§ 34 Abs 1: Tag nach der Kundmachung; das Datum aus den Angaben des RIS). § 34 Abs 4 lässt
für Schlichtungs- und Nachprüfungsverfahren, die beim Inkrafttreten von LGBl. Nr. 44/2024 schon eingeleitet waren, die bisherigen
Bestimmungen gelten; die hier verwendeten Dokumente gelten laut RIS seit 12. August 2020. § 34 Abs 3 ordnet das alte Recht (Einleitung des Vergabeverfahrens) für beim
Verwaltungsgericht Wien anhängige Verfahren und für Feststellungsverfahren zu beendeten Vergabeverfahren an. Für andere Anträge zu
älteren Vergabeverfahren sagt er nichts; das Modell gibt bei einer Einleitung vor dem 12. August 2020 vorsichtig kein Ergebnis.
Das Wiener Vergaberechtsschutzgesetz 2014 ist nicht modelliert.

## Lesarten

* **Antragstag** ist der Tag der Einbringung oder der Postaufgabe (Postlauf, § 33 Abs 3 AVG, über § 17 VwGVG). Per E-Mail, Fax oder ERV außerhalb der
  kundgemachten Amtsstunden Eingebrachtes gilt erst mit deren Wiederbeginn als eingebracht (LVwG Tirol, LVwG-2023/S1/1681-5; für dieses Land Analogie); nicht für elektronische Zustelldienste.
  § 33 Abs 3 AVG betrifft nur Fristen: Liegt der Zuschlag oder Widerruf zwischen Postaufgabe und Einlangen, entscheidet das Modell nicht,
  ob der Antrag noch zulässig war.
* **Entscheidungsfristen:** Zwischen rechnerischem und verschobenem Ende `offen`. Die 15 Tage nach Zurückstellung zur Verbesserung
  zählen ab dem ersten Einlangen (Lesart; ab dem Wiedereinlangen wäre auch lesbar).
* **Entscheidung = Absendung:** Ausdrücklich sagt das nur § 27 Abs 2; für § 24 und § 30 wird dasselbe gelesen.
* **Verschiebung am freien Tag** nach § 33 Abs 2 AVG (`Fristende.endeAvgOderArt5`).
* **Sechs Wochen nach Ablauf der Einwendungsfrist** (§ 24): 42 Tage ab dem letzten Tag dieser Frist (`einwendungsEnde`, Eingabe).
* **§ 31 Abs 6 Satz 2** („Abweichend vom ersten Satz“): Die 30 Tage gelten nur in den beiden genannten Fällen; ein nicht verbliebener
  Bieter mit Z 3 oder 4 bleibt bei Satz 1.
* **Einwendungen und Verhandlung** (§ 22 Abs 3): Die Einwendungen „können“ spätestens in einer früheren Verhandlung erhoben werden; ob
  das die Frist kürzt, ist offen.
* **Verfahrenshilfe und § 31 Abs 6:** § 9 Abs 2 verschiebt nur die Fristen der §§ 28 Abs 4 und 29 Abs 2; `abs6Ende` rechnet ohne sie.
* Weitere Lesarten zum Rechenkern stehen in `LandesVergabe.Fristkern`.

## Rechtsprechung

* LVwG Wien 13. 7. 2023, VGW-123/072/7698/2023 (Hilfsbegründung, § 19 Abs 1): Die Zehntagefrist lief ab der Mitteilung der
  Entscheidung per E-Mail, auch ohne nähere Begründung, weil die Auslobung diese bestandsfest ausgeschlossen hatte; der per Post
  eingebrachte Antrag war verspätet (im Entscheidungstext gelesen).

Abfragen am 30. Dezember 2026: ‚Wiener Vergaberechtsschutzgesetz‘ Vwgh 56 Treffer, Lvwg 60, Vfgh 8; ‚WVRG‘ Vwgh 105, Lvwg 448,
Vfgh 9 (bei über 100 Treffern nur die erste Seite).

* VwGH 5. 3. 2021, Ra 2018/04/0141: Nach § 36 Abs 2 WVRG 2014 lief die Frist von sechs Monaten ab der Zuschlagserteilung, nicht ab
  der Kenntnis. § 29 Abs 2 WVRG 2020 knüpft an die Kenntnis an; für ältere Vergabeverfahren liefert das Modell kein Ergebnis. Die objektive Frist des alten Rechts stand
  nach demselben Rechtssatz unter dem Vorbehalt des Unionsrechts (EuGH C-166/14, MedEval).

Die Trefferlisten sind nur nach Schlagworten durchgesehen, die meisten Entscheidungen nicht gelesen; das ist keine
erschöpfende Suche. Die Lesarten sind, wo nichts anderes steht, solche des Modells.

## Befunde

* § 22 Abs 3 setzt dem in Aussicht genommenen Bieter keine Einwendungsfrist; Oberösterreich (§ 6 Abs 3) und Tirol (§ 13 Abs 3) setzen
  auch ihm eine.
* § 22 Abs 3 nennt die Bekanntmachung der Verfahrenseinleitung „nach § 21 Abs. 1“; die Bekanntmachung ist in § 21 Abs 2 geregelt. Das
  Modell nimmt den Tag der Bekanntmachung als Eingabe.
* § 30 Abs 2 setzt für die Feststellung nach § 28 Abs 1 Z 1 und für Z 5 außerhalb von Verfahren nach § 8 Abs 4 Z 3 keine
  Entscheidungsfrist.
* Die Frist eines verbliebenen Bieters sind 30 Tage ab der Mitteilung der Zuschlagserteilung; bei Mitteilung am Tag des Zuschlags
  endet sie vor den sechs Monaten, zum Beispiel `wien_abs6_bieter_beispiel`.

## Nicht modelliert

* § 18 Abs 2 (gemeinsame Anfechtung von Ausscheiden und Zuschlagsentscheidung), § 20 Abs 3
  (verspäteter Antrag als Feststellungsantrag).
* § 20 Abs 4 (Einbringung bei der in der Ausschreibung falsch genannten Behörde), § 25 Abs 3 (Frist für den Antrag auf
  einstweilige Verfügung).
* § 16 (Wiedereinsetzung, zwei Wochen nach Wegfall des Hindernisses).
* § 28 Abs 4 (Fortführung als Feststellungsverfahren nach Zuschlag, sechs Wochen, längstens sechs Monate; Zeiten vor VfGH und VwGH
  zählen nicht); § 29 Abs 3 und 5 (Zulässigkeit).
* § 31 Abs 1 bis 5, 8 und 9 (Voraussetzungen, Folgen, Geldbuße), § 14 und § 15 (Gebühren), § 17 Abs 2 (Verwaltungsübertretung).

@nicht-modelliert p9@LWI40014251/abs1: Voraussetzungen und Einbringung des Verfahrenshilfeantrags; gerechnet wird nur die Wirkung auf die Feststellungsfrist
@nicht-modelliert p9@LWI40014251/abs3: Voraussetzungen und Einbringung des Verfahrenshilfeantrags; gerechnet wird nur die Wirkung auf die Feststellungsfrist
@nicht-modelliert p9@LWI40014251/abs4: Voraussetzungen und Einbringung des Verfahrenshilfeantrags; gerechnet wird nur die Wirkung auf die Feststellungsfrist
@nicht-modelliert p17/abs1/satz2: Bemessung ist Ermessen
@nicht-modelliert p17/abs2: Verwaltungsstrafe gegen Auftraggeber, nicht die Mutwillensstrafe
@nicht-modelliert p18/abs1: Interesse am Vertrag und Schaden werden nicht geprüft; in den Fristfunktionen steckt nur die zeitliche Grenze
@nicht-modelliert p18/abs2: gemeinsame Anfechtung und aufschiebende Wirkung
@nicht-modelliert p18/abs3: gemeinsame Anfechtung und aufschiebende Wirkung
@nicht-modelliert p22/abs1: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p22/abs2: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p22/abs3/satz3: sinngemäße Geltung des § 42 Abs 3 AVG (Wiedererlangung der Parteistellung)
@nicht-modelliert p27/abs1: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p30/abs1: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p29/abs1: Zulässigkeit und Inhalt des Antrags, nicht Gegenstand der Fristfunktionen
@nicht-modelliert p29/abs3: Zulässigkeit und Inhalt des Antrags, nicht Gegenstand der Fristfunktionen
@nicht-modelliert p29/abs5: Zulässigkeit und Inhalt des Antrags, nicht Gegenstand der Fristfunktionen
@nicht-modelliert p31/abs1: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p31/abs2: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p31/abs3: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p31/abs4: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p31/abs5: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p31/abs8: Geldbuße mit Bemessung; nicht nachgebaut
@nicht-modelliert p31/abs9: Geldbuße mit Bemessung; nicht nachgebaut

-/

-- Modultabelle: §§ 9 Abs 2, 17 Abs 1, 18 Abs 1, 19 Abs 1 und 2, 22 Abs 3, 24, 27 Abs 2, 29 Abs 2, 30 Abs 2, 31 Abs 6 und 7 WVRG 2020: Antrags-, Einwendungs-, Feststellungs- und Entscheidungsfristen, Mutwillensstrafe | `wien_abs6_bieter_beispiel`

namespace AustrianLawLean.WienVergaberechtsschutz.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung (Zustellweg Ausgang antragsfristTage direktvergabeFristTage)
open AustrianLawLean.LandesVergabe.Fristkern (Ziffer Verfahrenshilfe antragAusgang feststellungsFrist vertragsFrist
  vertragsRechtzeitig wahrt einwendungsFrist feststellungWahrt ausschreibungAusgang entschiedenInTagen imDeckel)

/-- Seit 12. August 2020, gemessen am Tag der Einleitung des Vergabeverfahrens (`einleitung`, siehe Kopf). -/
def inkraft2020 (einleitung : Datum) : Bool := Datum.le ⟨2020, 8, 12⟩ einleitung

/-- § 18 Abs 1 und § 19 Abs 1: Antrag auf Nichtigerklärung am `antragstag`, Frist ab Übermittlung oder Bekanntmachung (`beginn`),
nur bis zur Zuschlagserteilung oder Widerrufserklärung (`zuschlagOderWiderruf`). Für die Anfechtung der
Ausschreibung gibt `ausschreibungEnde` die längere Frist.

@key p19/abs1
-/
def antragsEnde (einleitung beginn : Datum) (w : Zustellweg) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) :
    Option Ausgang :=
  if !inkraft2020 einleitung then none else antragAusgang beginn (antragsfristTage w) zuschlagOderWiderruf antragstag

/-- § 19 Abs 2: Direktvergabe, zehn Tage ab Kenntnis oder Kennenmüssen (`kenntnis`), mit derselben Grenze.

@key p19/abs2
-/
def direktEnde (einleitung kenntnis : Datum) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if !inkraft2020 einleitung then none else antragAusgang kenntnis direktvergabeFristTage zuschlagOderWiderruf antragstag

/-- § 19 Abs 3: Anfechtung der Ausschreibung (auch der Frist für Wettbewerbsarbeiten und Teilnahmeanträge), rückwärts vom Ablauf der
Angebotsfrist gerechnet, ab der Bekanntmachung (`bekanntmachung`); bei Direktvergabe mit vorheriger Bekanntmachung
(`direktMitBek`) nicht verlängert. `elektronisch`: Unterlagen auf elektronischem Weg bereitgestellt.

@key p19/abs3
-/
def ausschreibungEnde (einleitung bekanntmachung angebotsfristEnde : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg)
    (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if !inkraft2020 einleitung then none
  else ausschreibungAusgang bekanntmachung angebotsfristEnde direktMitBek elektronisch w zuschlagOderWiderruf antragstag

/-- Ergebnis zu § 22 Abs 3. -/
inductive Einwendung where
  /-- Der Absatz setzt für diese Partei keine Frist. -/
  | keineFrist
  /-- Die Frist endet so. -/
  | frist (ende : Fristende.Ende)
  deriving DecidableEq, Repr

/-- § 22 Abs 3: zehn Tage ab Bekanntmachung der Verfahrenseinleitung für begründete Einwendungen. Ausgenommen ist der in einer
Zuschlagsentscheidung für den Zuschlag in Aussicht genommene Bieter (`zuschlagsbieter`): Für ihn setzt der Absatz keine Frist
(`keineFrist`). `none`: Die Frist lässt sich nicht sagen (Einleitung vor dem 12. August 2020, COVID-Zeit).

@key p22/abs3/satz1-2
-/
def einwendungsEnde (einleitung : Datum) (zuschlagsbieter : Bool) (bekanntmachung : Datum) (verhandlung : Option Datum) :
    Option Einwendung :=
  if !inkraft2020 einleitung then none else if zuschlagsbieter then some .keineFrist
  else (einwendungsFrist bekanntmachung verhandlung false).map .frist

/-- § 29 Abs 2 mit § 9 Abs 2: Feststellungsantrag nach § 28 Abs 1, sechs Monate ab dem Tag, an dem man vom Zuschlag oder Widerruf
wusste oder wissen konnte (`kenntnis`).

@key p29/abs2
@key p9@LWI40014251/abs2
-/
def feststellungsEnde (einleitung kenntnis : Datum) (vh : Verfahrenshilfe) : Option Fristende.Ende :=
  if !inkraft2020 einleitung then none else feststellungsFrist kenntnis vh

/-- § 29 Abs 2 und 4: Ist der Feststellungsantrag nach § 28 Abs 1 am `antragstag` weder verspätet noch wegen des Vorrangs der
Nachprüfung ausgeschlossen? `nachpruefungMoeglich`: Der Verstoß hätte in einem Nachprüfungsverfahren geltend gemacht werden
können. `ja` heißt nur, dass diese beiden nicht entgegenstehen.

@key p29/abs4
-/
def feststellungRechtzeitig (einleitung kenntnis : Datum) (vh : Verfahrenshilfe) (nachpruefungMoeglich : Wertung.Wertung)
    (antragstag : Datum) : Wertung.Wertung :=
  if !inkraft2020 einleitung then .offen
  else feststellungWahrt (feststellungsEnde einleitung kenntnis vh) nachpruefungMoeglich antragstag

/-- § 31 Abs 6 und 7: Frist, bis zu der der Antrag nach § 28 Abs 1 Z 2, 3 oder 4 (`z`) eingebracht sein muss, damit die Abs 2 bis 5
gelten. `bieter`: verbliebener Bieter; `mitteilung`: Mitteilung der Zuschlagserteilung; `bekanntgabe`: erstmalige Verfügbarkeit der
nachträglichen Bekanntgabe; `ausnahme`: Abs 7 (nur Z 2): Die Auftraggeberin hat die begründete Zuschlagsentscheidung zulässig
bekannt gemacht und erst nach zehn Tagen zugeschlagen.

@key p31/abs6
@key p31/abs7
-/
def abs6Ende (z : Ziffer) (bieter : Bool) (ausnahme : Wertung.Wertung) (einleitung zuschlag : Datum)
    (mitteilung bekanntgabe : Option Datum) :
    Option Fristende.Ende :=
  if !inkraft2020 einleitung then none else vertragsFrist z bieter ausnahme zuschlag mitteilung bekanntgabe

/-- Ob ein Antrag am `antragstag` die Frist des § 31 Abs 6 wahrt. -/
def abs6Rechtzeitig (z : Ziffer) (bieter : Bool) (ausnahme : Wertung.Wertung)
    (einleitung zuschlag : Datum)
    (mitteilung bekanntgabe : Option Datum) (antragstag : Datum) : Wertung.Wertung :=
  if !inkraft2020 einleitung then .offen
  else vertragsRechtzeitig z bieter ausnahme zuschlag mitteilung bekanntgabe antragstag

/-- § 24: Entscheidung über den Nichtigerklärungsantrag „spätestens jedoch sechs Wochen nach Ablauf der Frist zur Erhebung von
Einwendungen gemäß § 22 Abs. 3“ (`einwendungsEnde`: letzter Tag dieser Frist).

@key p24
-/
def entscheidungNichtigerklaerung (einleitung einwendungsEnde entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2020 einleitung then .offen else entschiedenInTagen einwendungsEnde entscheidung 42

/-- § 27 Abs 2: einstweilige Verfügung binnen zehn Tagen, nach Zurückstellung zur Verbesserung (`verbessert`) binnen 15 Tagen.

@key p27/abs2
-/
def entscheidungEinstweilig (einleitung einlangen entscheidung : Datum) (verbessert : Bool) : Wertung.Wertung :=
  if !inkraft2020 einleitung then .offen
  else entschiedenInTagen einlangen entscheidung (if verbessert then 15 else 10)

/-- Die Feststellungsanträge des § 28 Abs 1 und 2. `unterAbs4Z3` bei Z 5: Verfahren nach § 8 Abs 4 Z 3 (Widerruf ohne Mitteilung
oder Bekanntmachung der Widerrufsentscheidung). -/
inductive FeststellungsAntrag where
  | z1
  | z2
  | z3
  | z4
  | z5 (unterAbs4Z3 : Bool)
  | abs2
  deriving DecidableEq, Repr

/-- § 30 Abs 2: Entscheidung binnen sechs Wochen (42 Tage) nach Einlangen, aber nur für § 28 Abs 1 Z 2 bis 4 und Abs 2 sowie für Z 5
im Verfahren nach § 8 Abs 4 Z 3. `none`: Das Wiener Vergaberechtsschutzgesetz setzt für diesen Antrag keine Frist; eine
allgemeine Entscheidungsfrist des VwGVG ist nicht geprüft.

@key p30/abs2
-/
def entscheidungFeststellung (antrag : FeststellungsAntrag) (einleitung einlangen entscheidung : Datum) :
    Option Wertung.Wertung :=
  match antrag with
  | .z1 => none
  | .z5 false => none
  | _ => some (if !inkraft2020 einleitung then .offen else entschiedenInTagen einlangen entscheidung 42)

/-- § 17 Abs 1: Die Mutwillensstrafe ist höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20 000 Euro. `none`:
Einleitung vor dem 12. August 2020.

@key p17/abs1/satz1
-/
def mutwillenstrafeImRahmen (einleitung : Datum) (auftragswertCent strafeCent : Nat) : Option Bool :=
  if !inkraft2020 einleitung then none else some (imDeckel auftragswertCent strafeCent 2000000)

/-- § 17 Abs 1: Die Strafe ist im Rahmen nie höher als 20 000 Euro. (Ausgewiesen: folgt aus der Definition.) -/
theorem wien_mutwillen_deckel (e : Datum) (a s : Nat) (h : mutwillenstrafeImRahmen e a s = some true) : s ≤ 2000000 := by
  unfold mutwillenstrafeImRahmen at h
  split at h
  · cases h
  · exact LandesVergabe.Fristkern.imDeckel_hoechstens a s _ (Option.some.inj h)

/-- § 30 Abs 2 setzt für Z 1 keine Frist, gleich wann entschieden wird. (Ausgewiesen: folgt aus der Definition.) -/
theorem wien_feststellung_z1_ohne_frist (e a b : Datum) : entscheidungFeststellung .z1 e a b = none := rfl

/-- § 17 Abs 1: 25 000 Euro übersteigen den Deckel, 20 000 Euro nicht. -/
example : mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ 300000000 2500000 = some false ∧
    mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ 300000000 2000000 = some true ∧
    mutwillenstrafeImRahmen ⟨2020, 8, 11⟩ 300000000 2000000 = none := by
  decide

/-- § 18 Abs 1 und § 19 Abs 1: zehn bzw. 15 Tage, aber nicht mehr nach dem Zuschlag; vor dem 12. August 2020 keine Antwort. -/
example :
    antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung none ⟨2026, 6, 12⟩ =
      some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) ∧
    antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .postOderAnders (some ⟨2026, 6, 8⟩) ⟨2026, 6, 9⟩ = some .nichtMehrZulaessig ∧
    antragsEnde ⟨2020, 8, 11⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung none ⟨2026, 6, 9⟩ = none := by
  decide

/-- § 19 Abs 2: Kenntnis am 2. Juni 2026, zehn Tage. -/
example : direktEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ none ⟨2026, 6, 12⟩ = some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) := by
  decide

/-- § 22 Abs 3: zehn Tage für andere Parteien, keine Frist für den in Aussicht genommenen Bieter. -/
example : einwendungsEnde ⟨2026, 1, 5⟩ false ⟨2026, 3, 2⟩ none = some (.frist (.am (Datum.toTag ⟨2026, 3, 12⟩))) ∧
    einwendungsEnde ⟨2026, 1, 5⟩ true ⟨2026, 3, 2⟩ none = some .keineFrist := by
  decide +kernel

/-- § 29 Abs 2 (Monatsende) und § 9 Abs 2 (Verfahrenshilfe). -/
example : feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩ .nichtBeantragt = some (.am (Datum.toTag ⟨2027, 3, 1⟩)) ∧
    feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩ (.beantragt ⟨2027, 3, 1⟩ (some ⟨2027, 5, 3⟩)) =
      some (.am (Datum.toTag ⟨2027, 11, 3⟩)) := by
  decide +kernel

/-- § 31 Abs 6 Satz 2 Z 1: Zuschlag und Mitteilung am 2. März 2026; am 1. April rechtzeitig, am 2. April nicht; der nicht verbliebene
Bieter mit Z 3 hat noch Zeit. -/
theorem wien_abs6_bieter_beispiel :
    abs6Rechtzeitig .z3 true .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 1⟩ = .ja ∧
    abs6Rechtzeitig .z3 true .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 2⟩ = .nein ∧
    abs6Rechtzeitig .z3 false .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 2⟩ = .ja := by
  decide +kernel

/-- § 27 Abs 2 und § 30 Abs 2: Einlangen am 2. Juni 2026; Einwendungsfrist bis 15. Juni 2026, § 24 bis 27. Juli 2026. -/
example : entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 13⟩ false = .nein ∧
    entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 17⟩ true = .ja ∧
    entscheidungNichtigerklaerung ⟨2026, 1, 5⟩ ⟨2026, 6, 15⟩ ⟨2026, 7, 27⟩ = .ja ∧
    entscheidungNichtigerklaerung ⟨2026, 1, 5⟩ ⟨2026, 6, 15⟩ ⟨2026, 7, 28⟩ = .nein ∧
    entscheidungFeststellung .z2 ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 7, 14⟩ = some .ja ∧
    entscheidungFeststellung .z2 ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 7, 15⟩ = some .nein ∧
    entscheidungFeststellung (.z5 true) ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 7, 15⟩ = some .nein ∧
    entscheidungFeststellung (.z5 false) ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 9, 1⟩ = none := by
  decide +kernel

/-- Bei 1 000 000 Euro Auftragswert entscheidet das eine Prozent: 10 000 Euro sind zulässig, ein Cent mehr nicht. -/
example : mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ 100000000 1000000 = some true ∧ mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ 100000000 1000001 = some false := by
  decide

/-- § 19 Abs 3: Angebotsfrist 18 Tage nach Bekanntmachung am 2. März 2026: sicher bis 12. März, der 13. offen. Vor dem 12. August
2020 eingeleitet: keine Antwort. -/
example : ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ =
      some (.bis (.offen (Datum.toTag ⟨2026, 3, 12⟩) (Datum.toTag ⟨2026, 3, 13⟩))) ∧
    ausschreibungEnde ⟨2020, 8, 11⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ = none ∧
    ausschreibungEnde ⟨2020, 8, 12⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 19⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ =
      some (.bis (.am (Datum.toTag ⟨2026, 3, 12⟩))) := by
  decide +kernel

/-- § 29 Abs 4: Steht fest, dass der Verstoß mit einer Nachprüfung geltend zu machen war, ist der Antrag unzulässig. -/
theorem wien_feststellung_vorrang :
    feststellungRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .ja ⟨2026, 3, 3⟩ = .nein ∧
    feststellungRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .nein ⟨2026, 9, 2⟩ = .ja ∧
    feststellungRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .nein ⟨2026, 9, 3⟩ = .nein ∧
    feststellungRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .offen ⟨2026, 9, 2⟩ = .offen ∧
    feststellungRechtzeitig ⟨2020, 8, 11⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .ja ⟨2026, 3, 3⟩ = .offen := by
  decide +kernel

end AustrianLawLean.WienVergaberechtsschutz.Fristen
