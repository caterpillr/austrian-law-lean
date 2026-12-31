import AustrianLawLean.LandesVergabe.Fristkern

/-!
# Tiroler Vergabenachprüfungsgesetz 2018: Antrags-, Folgen-, Einwendungs- und Entscheidungsfristen, Mutwillensstrafe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer `20000737`. Dokumentnummern (`LTI…`): § 4 `LTI40041106`, § 9 `LTI40041111`, § 10 `LTI40041112`, § 13 `LTI40041115`,
§ 19 `LTI40041121`, § 21 `LTI40041123`, § 23 `LTI40041125`, § 28 `LTI40041935`.

## Modelliert

* § 9 Abs 1 mit § 10 Abs 1 und 2: Antrag auf Nachprüfung, zehn bzw. 15 Tage (Direktvergabe zehn Tage ab Kenntnis), längstens bis zur
  Zuschlagserteilung oder zum Widerruf (`antragsEnde`, `direktEnde`). Elektronisch heißt hier auch per Fax.
* § 10 Abs 3: Anfechtung der Ausschreibung (auch der Aufforderung zum Teilnahmeantrag und in Konzessionsverfahren) bis sieben Tage
  vor Ablauf der Angebots- oder Teilnahmeantragsfrist (Lesart: acht Tage davor sicher), wenn diese mehr als 17 bzw. 22 Tage beträgt
  (`ausschreibungEnde`).
* § 13 Abs 3: zehn Tage für begründete Einwendungen (`einwendungsEnde`).
* § 19 Abs 2 mit § 4 Abs 2: Feststellungsantrag, sechs Monate ab dem Tag, an dem man vom Zuschlag oder Widerruf wusste oder
  wissen konnte, bei rechtzeitig beantragter Verfahrenshilfe ab der Zustellung (`feststellungsEnde`).
* § 19 Abs 4: Der Feststellungsantrag nach § 18 Abs 1 ist unzulässig, wenn der Verstoß mit einer Nachprüfung geltend gemacht
  werden konnte (`feststellungRechtzeitig`).
* § 21 Abs 7 und 8: Frist, bis zu der der Antrag eingebracht sein muss, damit die Abs 2 bis 6 gelten (`abs7Ende`,
  `abs7Rechtzeitig`).
* § 23 Abs 1 bis 3: Entscheidungsfristen (zwei Monate; zehn bzw. 15 Tage; vier Monate).
* § 23 Abs 4: Höchstgrenze der Mutwillensstrafe, bei Konzessionsvergaben höchstens 40.000 Euro (`mutwillenstrafeImRahmen`).

## Geltungsbeginn

Die Fassung gilt nach der Tabelle des RIS seit 22. August 2018. § 28 Abs 2 ordnet das alte Recht (Einleitung des Vergabeverfahrens)
für beim Landesverwaltungsgericht anhängige Verfahren und für Feststellungsverfahren zu beendeten Vergabeverfahren an. Für andere
Anträge zu älteren Vergabeverfahren sagt er nichts; das Modell gibt bei einer Einleitung vor dem 22. August 2018 vorsichtig kein
Ergebnis. Die bis 28. Februar 2019 geltende Fassung von § 21 Abs 7 Z 2 (§ 28 Abs 4) nannte weniger Bekanntgaben; für einen nicht
verbliebenen Bieter mit Z 2 und einer früheren Bekanntgabe gibt es daher kein Ergebnis (`altZ2Unklar`).

## Lesarten

* **Antragstag** ist der Tag der Einbringung oder der Postaufgabe (Postlauf, § 33 Abs 3 AVG, über § 17 VwGVG). Per E-Mail, Fax oder ERV außerhalb der
  kundgemachten Amtsstunden Eingebrachtes gilt erst mit deren Wiederbeginn als eingebracht (LVwG Tirol, LVwG-2023/S1/1681-5); für elektronische Zustelldienste gilt das nicht.
  § 33 Abs 3 AVG betrifft nur Fristen: Liegt der Zuschlag oder Widerruf zwischen Postaufgabe und Einlangen, entscheidet das Modell nicht,
  ob der Antrag noch zulässig war.
* **Entscheidungsfristen:** Zwischen rechnerischem und verschobenem Ende `offen`. Die 15 Tage nach Zurückstellung zur Verbesserung
  zählen ab dem ersten Einlangen (Lesart; ab dem Wiedereinlangen wäre auch lesbar).
* **Entscheidung = Absendung** (§ 23): Ausdrücklich sagt das nur § 23 Abs 2; für Abs 1 und 3 wird dasselbe gelesen.
* **Verschiebung am freien Tag** nach § 33 Abs 2 AVG (`Fristende.endeAvgOderArt5`).
* **§ 21 Abs 7 Satz 2** („Abweichend davon“): Die 30 Tage gelten nur in den beiden genannten Fällen; ein nicht verbliebener Bieter mit
  Z 3 oder 4 bleibt bei Satz 1.
* **Einwendungen und Verhandlung** (§ 13 Abs 3): Der Text sagt, die Einwendungen „können“ spätestens in einer früheren Verhandlung
  erhoben werden; ob das die Frist kürzt, ist offen.
* **Verfahrenshilfe und § 21 Abs 7:** § 4 Abs 2 verschiebt nur die Frist für den Feststellungsantrag; ob auch die Fristen des § 21
  Abs 7, ist offen. `abs7Ende` rechnet ohne Verfahrenshilfe.
* Weitere Lesarten zum Rechenkern stehen in `LandesVergabe.Fristkern`.

## Rechtsprechung

Abfragen am 30. Dezember 2026 nach ‚Tiroler Vergabenachprüfungsgesetz‘ (2018 und 2006): Vwgh 34 Treffer, Lvwg 39, Vfgh 2.

* LVwG Tirol 10. 7. 2023, LVwG-2023/S1/1681-5: Ein im elektronischen Rechtsverkehr außerhalb der kundgemachten Amtsstunden
  eingebrachter Nachprüfungsantrag gilt erst mit deren Wiederbeginn als eingebracht; die Aufgabe zur Post hätte die Frist gewahrt. Der
  Fall betraf die Anfechtung der Ausschreibung (§ 10 Abs 3); für den Antragstag gilt dasselbe in diesem Modell.

Die Trefferlisten sind nur nach Schlagworten durchgesehen, die meisten Entscheidungen nicht gelesen; das ist keine
erschöpfende Suche. Die Lesarten sind, wo nichts anderes steht, solche des Modells.

## Befunde

* Die Frist eines verbliebenen Bieters sind 30 Tage ab der Mitteilung, die eines nicht verbliebenen mit Z 3 oder 4 sechs Monate
  (Lesart des Satzes 2). Bei Mitteilung am Tag des Zuschlags endet die erste früher, zum Beispiel `ti_abs7_bieter_beispiel`.
* Die Entscheidungsfrist für Feststellungen ist in Tirol vier Monate.

## Nicht modelliert

* § 11 Abs 3 (Einbringung bei der in der Ausschreibung falsch genannten Behörde), § 15 Abs 3 (Frist für den Antrag auf
  einstweilige Verfügung); Wiedereinsetzung (§ 33 VwGVG).
* § 9 Abs 2 (gemeinsame Anfechtung von Ausscheiden und Zuschlagsentscheidung) und § 9 Abs 5 (Schlichtung).
* § 18 Abs 4 (Fortführung als Feststellungsverfahren nach Zuschlag, sechs Wochen, längstens sechs Monate; Zeiten vor VfGH und VwGH
  zählen nicht); § 19 Abs 3, 5 und 6 (Zulässigkeit).
* § 21 Abs 1 bis 6 und 9 bis 11 (Voraussetzungen, Folgen, Geldbuße), § 24 (Gebühren).

@nicht-modelliert p4@LTI40041106/abs1: Voraussetzungen und Einbringung des Verfahrenshilfeantrags; gerechnet wird nur die Wirkung auf die Feststellungsfrist
@nicht-modelliert p4@LTI40041106/abs3: Voraussetzungen und Einbringung des Verfahrenshilfeantrags; gerechnet wird nur die Wirkung auf die Feststellungsfrist
@nicht-modelliert p4@LTI40041106/abs4: Voraussetzungen und Einbringung des Verfahrenshilfeantrags; gerechnet wird nur die Wirkung auf die Feststellungsfrist
@nicht-modelliert p9@LTI40041111/abs1: Interesse am Vertrag und Schaden werden nicht geprüft; in den Fristfunktionen steckt nur die zeitliche Grenze
@nicht-modelliert p9@LTI40041111/abs2: gemeinsame Anfechtung, aufschiebende Wirkung, Verbindung der Verfahren und Schlichtung
@nicht-modelliert p9@LTI40041111/abs3: gemeinsame Anfechtung, aufschiebende Wirkung, Verbindung der Verfahren und Schlichtung
@nicht-modelliert p9@LTI40041111/abs4: gemeinsame Anfechtung, aufschiebende Wirkung, Verbindung der Verfahren und Schlichtung
@nicht-modelliert p9@LTI40041111/abs5: gemeinsame Anfechtung, aufschiebende Wirkung, Verbindung der Verfahren und Schlichtung
@nicht-modelliert p13/abs1: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p13/abs2: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p13/abs4: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p13/abs3/satz4: sinngemäße Geltung des § 42 Abs 3 AVG (Wiedererlangung der Parteistellung)
@nicht-modelliert p19/abs1: Zulässigkeit und Inhalt des Antrags, nicht Gegenstand der Fristfunktionen
@nicht-modelliert p19/abs3: Zulässigkeit und Inhalt des Antrags, nicht Gegenstand der Fristfunktionen
@nicht-modelliert p19/abs5: Zulässigkeit und Inhalt des Antrags, nicht Gegenstand der Fristfunktionen
@nicht-modelliert p19/abs6: Zulässigkeit und Inhalt des Antrags, nicht Gegenstand der Fristfunktionen
@nicht-modelliert p21/abs1: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p21/abs2: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p21/abs3: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p21/abs4: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p21/abs5: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p21/abs6: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p21/abs9: Geldbuße mit Bemessung; nicht nachgebaut
@nicht-modelliert p21/abs10: Geldbuße mit Bemessung; nicht nachgebaut
@nicht-modelliert p21/abs11: Geldbuße mit Bemessung; nicht nachgebaut
@nicht-modelliert p23/abs4/satz2: Bemessung nach § 19 VStG ist Ermessen
@nicht-modelliert p28/abs2: Übergang vom Gesetz von 2006; das Modell gibt für ältere Vergabeverfahren kein Ergebnis
@nicht-modelliert p28/abs4: Wortlaut für die Zeit bis 28. Februar 2019 nicht nachgebaut; altZ2Unklar gibt dafür kein Ergebnis
@nicht-modelliert p28/abs5: Wortlaut für die Zeit bis 28. Februar 2019 nicht nachgebaut; altZ2Unklar gibt dafür kein Ergebnis
@nicht-modelliert p28/abs8: Wortlaut für die Zeit bis 28. Februar 2019 nicht nachgebaut; altZ2Unklar gibt dafür kein Ergebnis

-/

-- Modultabelle: §§ 4 Abs 2, 9 Abs 1, 10 Abs 1 und 2, 13 Abs 3, 19 Abs 2, 21 Abs 7 und 8, 23 Tiroler Vergabenachprüfungsgesetz 2018: Antrags-, Einwendungs-, Feststellungs- und Entscheidungsfristen, Mutwillensstrafe | `ti_feststellung_sechs_monate`, `ti_abs7_bieter_beispiel`, `ti_mutwillen_konzession`

namespace AustrianLawLean.TirVergabenachpruefung.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung (Zustellweg Ausgang antragsfristTage direktvergabeFristTage)
open AustrianLawLean.LandesVergabe.Fristkern (Ziffer Verfahrenshilfe Verfahrensart antragAusgang feststellungsFrist vertragsFrist
  vertragsRechtzeitig wahrt einwendungsFrist feststellungWahrt ausschreibungAusgang entschiedenInMonaten entschiedenInTagen imDeckel)

/-- Seit 22. August 2018, gemessen am Tag der Einleitung des Vergabeverfahrens (`einleitung`, siehe Kopf).

@key p28/abs1
-/
def inkraft2018 (einleitung : Datum) : Bool := Datum.le ⟨2018, 8, 22⟩ einleitung

/-- § 9 Abs 1 und § 10 Abs 1: Antrag auf Nachprüfung am `antragstag`, Frist ab Übermittlung oder Bekanntmachung (`beginn`), nur bis
zur Erteilung des Zuschlages oder zum Widerruf (`zuschlagOderWiderruf`). Elektronisch heißt
hier auch per Fax. Für die Anfechtung der Ausschreibung gibt `ausschreibungEnde` die längere Frist.

@key p10/abs1
-/
def antragsEnde (einleitung beginn : Datum) (w : Zustellweg) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) :
    Option Ausgang :=
  if !inkraft2018 einleitung then none else antragAusgang beginn (antragsfristTage w) zuschlagOderWiderruf antragstag

/-- § 10 Abs 2: Direktvergabe, zehn Tage ab Kenntnis oder Kennenmüssen (`kenntnis`), mit derselben Grenze.

@key p10/abs2
-/
def direktEnde (einleitung kenntnis : Datum) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if !inkraft2018 einleitung then none else antragAusgang kenntnis direktvergabeFristTage zuschlagOderWiderruf antragstag

/-- § 10 Abs 3: Anfechtung der Ausschreibung (auch der Aufforderung zum Teilnahmeantrag und in Konzessionsverfahren), rückwärts vom
Ablauf der Angebots- oder Teilnahmeantragsfrist gerechnet, ab der Bekanntmachung oder Bereitstellung (`bekanntmachung`); bei
Direktvergabe mit vorheriger Bekanntmachung (`direktMitBek`) nicht verlängert. `elektronisch`: Unterlagen mit Fax oder sonst auf
elektronischem Weg bereitgestellt.

@key p10/abs3
-/
def ausschreibungEnde (einleitung bekanntmachung angebotsfristEnde : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg)
    (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if !inkraft2018 einleitung then none
  else ausschreibungAusgang bekanntmachung angebotsfristEnde direktMitBek elektronisch w zuschlagOderWiderruf antragstag

/-- § 13 Abs 3: zehn Tage für begründete Einwendungen. Für den in Aussicht genommenen Bieter ab Zustellung der persönlichen
Verständigung, für andere ab Bekanntmachung der Verfahrenseinleitung.

@key p13/abs3/satz1-3
-/
def einwendungsEnde (einleitung : Datum) (zuschlagsbieter : Bool) (verstaendigung bekanntmachung : Datum)
    (verhandlung : Option Datum) : Option Fristende.Ende :=
  if !inkraft2018 einleitung then none
  else einwendungsFrist (if zuschlagsbieter then verstaendigung else bekanntmachung) verhandlung false

/-- § 19 Abs 2 mit § 4 Abs 2: Feststellungsantrag nach § 18 Abs 1, sechs Monate ab dem Tag, an dem man vom Zuschlag oder Widerruf
wusste oder wissen konnte (`kenntnis`).

@key p19/abs2
@key p4@LTI40041106/abs2
-/
def feststellungsEnde (einleitung kenntnis : Datum) (vh : Verfahrenshilfe) : Option Fristende.Ende :=
  if !inkraft2018 einleitung then none else feststellungsFrist kenntnis vh

/-- § 19 Abs 2 und 4: Ist der Feststellungsantrag nach § 18 Abs 1 am `antragstag` weder verspätet noch wegen des Vorrangs der
Nachprüfung ausgeschlossen? `nachpruefungMoeglich`: Der Verstoß hätte in einem Nachprüfungsverfahren geltend gemacht werden
können. `ja` heißt nur, dass diese beiden nicht entgegenstehen.

@key p19/abs4
-/
def feststellungRechtzeitig (einleitung kenntnis : Datum) (vh : Verfahrenshilfe) (nachpruefungMoeglich : Wertung.Wertung)
    (antragstag : Datum) : Wertung.Wertung :=
  if !inkraft2018 einleitung then .offen
  else feststellungWahrt (feststellungsEnde einleitung kenntnis vh) nachpruefungMoeglich antragstag

/-- § 28 Abs 4: Bis 28. Februar 2019 nannte § 21 Abs 7 Z 2 nur Bekanntgaben nach § 61 Abs 1 oder 2 bzw. § 231 Abs 1 oder 2
BVergG 2018 und § 34 Abs 1 oder 2 BVergGKonz 2018. Ob eine frühere Bekanntgabe darunter fällt, ist keine Eingabe des Modells: dann
kein Ergebnis.

@key p28/abs3
-/
def altZ2Unklar (z : Ziffer) (bieter : Bool) (bekanntgabe : Option Datum) : Bool :=
  z = .z2 && !bieter && match bekanntgabe with
    | some b => !Datum.le ⟨2019, 3, 1⟩ b
    | none => false

/-- § 21 Abs 7 und 8: Frist, bis zu der der Antrag nach § 18 Abs 1 Z 2, 3 oder 4 (`z`) eingebracht sein muss, damit die Abs 2 bis 6
gelten. `bieter`: verbliebener Bieter; `ausnahme`: Abs 8 (nur Z 2): Der Auftraggeber hat die begründete Zuschlagsentscheidung
zulässig bekannt gemacht und erst nach zehn Tagen zugeschlagen.

@key p21/abs7
@key p21/abs8
-/
def abs7Ende (z : Ziffer) (bieter : Bool) (ausnahme : Wertung.Wertung) (einleitung zuschlag : Datum)
    (mitteilung bekanntgabe : Option Datum) :
    Option Fristende.Ende :=
  if !inkraft2018 einleitung || altZ2Unklar z bieter bekanntgabe then none
  else vertragsFrist z bieter ausnahme zuschlag mitteilung bekanntgabe

/-- Ob ein Antrag am `antragstag` die Frist des § 21 Abs 7 wahrt. -/
def abs7Rechtzeitig (z : Ziffer) (bieter : Bool) (ausnahme : Wertung.Wertung)
    (einleitung zuschlag : Datum)
    (mitteilung bekanntgabe : Option Datum) (antragstag : Datum) : Wertung.Wertung :=
  if !inkraft2018 einleitung then .offen
  else if altZ2Unklar z bieter bekanntgabe ∧ ¬ (z = .z2 ∧ ausnahme = .ja) then .offen
  else vertragsRechtzeitig z bieter ausnahme zuschlag mitteilung bekanntgabe antragstag

/-- § 23 Abs 1: Nichtigerklärung „spätestens jedoch innerhalb von zwei Monaten nach dem Einlangen des Antrages“.

@key p23/abs1
-/
def entscheidungNichtigerklaerung (einleitung einlangen entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2018 einleitung then .offen else entschiedenInMonaten einlangen entscheidung 2

/-- § 23 Abs 2: einstweilige Verfügung binnen zehn Tagen, nach Zurückstellung zur Verbesserung (`verbessert`) binnen 15 Tagen.

@key p23/abs2
-/
def entscheidungEinstweilig (einleitung einlangen entscheidung : Datum) (verbessert : Bool) : Wertung.Wertung :=
  if !inkraft2018 einleitung then .offen
  else entschiedenInTagen einlangen entscheidung (if verbessert then 15 else 10)

/-- § 23 Abs 3: Feststellung nach § 18 Abs 1 und 2 binnen vier Monaten nach dem Einlangen.

@key p23/abs3
-/
def entscheidungFeststellung (einleitung einlangen entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2018 einleitung then .offen else entschiedenInMonaten einlangen entscheidung 4

/-- § 23 Abs 4: Höchstgrenze der Mutwillensstrafe „in Nachprüfungsverfahren und in Verfahren zur Erlassung einer einstweiligen
Verfügung“: ein Prozent des geschätzten Auftragswertes, höchstens 20.000 Euro, bei Konzessionsvergaben (`konzession`) höchstens
40.000 Euro. `none`: im Feststellungsverfahren (nicht geregelt) oder bei einer Einleitung vor dem 22. August 2018.

@key p23/abs4/satz1
-/
def mutwillenstrafeImRahmen (einleitung : Datum) (verfahren : Verfahrensart) (auftragswertCent strafeCent : Nat)
    (konzession : Bool) : Option Bool :=
  if !inkraft2018 einleitung then none else
  match verfahren with
  | .feststellung => none
  | _ => some (imDeckel auftragswertCent strafeCent (if konzession then 4000000 else 2000000))

/-- § 23 Abs 4: Zum Beispiel übersteigen 25 000 Euro den Deckel, bei Konzessionsvergaben nicht. -/
theorem ti_mutwillen_konzession :
    mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ .nachpruefung 300000000 2500000 false = some false ∧
    mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ .nachpruefung 300000000 2500000 true = some true ∧
    mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ .einstweiligeVerfuegung 500000000 4000001 true = some false ∧
    mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ .feststellung 300000000 2500000 false = none := by
  decide

/-- § 9 Abs 1 und § 10 Abs 1: zehn bzw. 15 Tage, aber nicht mehr nach dem Zuschlag; ein Vergabeverfahren von vor dem 22. August 2018:
keine Antwort. -/
example :
    antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung none ⟨2026, 6, 12⟩ =
      some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) ∧
    antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .postOderAnders (some ⟨2026, 6, 8⟩) ⟨2026, 6, 9⟩ = some .nichtMehrZulaessig ∧
    antragsEnde ⟨2026, 1, 5⟩ ⟨2020, 3, 25⟩ .elektronischOderBekanntmachung none ⟨2020, 4, 1⟩ = none ∧
    antragsEnde ⟨2018, 8, 21⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung none ⟨2026, 6, 9⟩ = none := by
  decide

/-- § 10 Abs 2: Kenntnis am 2. Juni 2026, zehn Tage. -/
example : direktEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ none ⟨2026, 6, 12⟩ = some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) := by
  decide

/-- § 13 Abs 3: zehn Tage, bei früherer Verhandlung offen. -/
example : einwendungsEnde ⟨2026, 1, 5⟩ true ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ none = some (.am (Datum.toTag ⟨2026, 3, 12⟩)) ∧
    einwendungsEnde ⟨2026, 1, 5⟩ false ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ (some ⟨2026, 3, 10⟩) =
      some (.offen (Datum.toTag ⟨2026, 3, 10⟩) (Datum.toTag ⟨2026, 3, 16⟩)) := by
  decide +kernel

/-- § 19 Abs 2: Kenntnis am 31. August 2026, Ende am 28. Februar 2027 (Sonntag), daher 1. März; in der COVID-Zeit (Kenntnis am
20. April 2020) kein Ende. -/
theorem ti_feststellung_sechs_monate :
    feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩ .nichtBeantragt = some (.am (Datum.toTag ⟨2027, 3, 1⟩)) ∧
    feststellungsEnde ⟨2019, 1, 5⟩ ⟨2020, 4, 20⟩ .nichtBeantragt = none := by
  decide +kernel

/-- § 21 Abs 7 Satz 2 Z 1: Zuschlag und Mitteilung am 2. März 2026. Am 1. April ist der Antrag des verbliebenen Bieters rechtzeitig,
am 2. April nicht; wer nicht verblieben ist und Z 3 beantragt, hat am 2. April noch Zeit. -/
theorem ti_abs7_bieter_beispiel :
    abs7Rechtzeitig .z3 true .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 1⟩ = .ja ∧
    abs7Rechtzeitig .z3 true .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 2⟩ = .nein ∧
    abs7Rechtzeitig .z3 false .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 2⟩ = .ja := by
  decide +kernel

/-- Vor dem 1. März 2019 hatte Z 2 eine engere Fassung: für den nicht verbliebenen Bieter kein Ergebnis, für den verbliebenen
schon. -/
example : abs7Ende .z2 false .nein ⟨2018, 9, 3⟩ ⟨2019, 1, 7⟩ (some ⟨2019, 1, 7⟩) (some ⟨2019, 1, 7⟩) = none ∧
    abs7Ende .z2 true .nein ⟨2018, 9, 3⟩ ⟨2019, 1, 7⟩ (some ⟨2019, 1, 7⟩) (some ⟨2019, 1, 7⟩) =
      some (.am (Datum.toTag ⟨2019, 2, 6⟩)) := by
  decide +kernel

/-- § 23: Einlangen am 4. März 2026 (zwei Monate bis 4. Mai) und am 2. Juni 2026 (zehn Tage, 15 Tage, vier Monate). -/
example : entscheidungNichtigerklaerung ⟨2026, 1, 5⟩ ⟨2026, 3, 4⟩ ⟨2026, 5, 4⟩ = .ja ∧
    entscheidungNichtigerklaerung ⟨2026, 1, 5⟩ ⟨2026, 3, 4⟩ ⟨2026, 5, 5⟩ = .nein ∧
    entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 13⟩ false = .nein ∧
    entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 17⟩ true = .ja ∧
    entscheidungFeststellung ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 10, 2⟩ = .ja ∧
    entscheidungFeststellung ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 10, 6⟩ = .nein := by
  decide +kernel

/-- Bei 1 000 000 Euro Auftragswert entscheidet das eine Prozent: 10 000 Euro sind zulässig, ein Cent mehr nicht. -/
example : mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ .nachpruefung 100000000 1000000 false = some true ∧ mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ .nachpruefung 100000000 1000001 false = some false := by
  decide

/-- § 10 Abs 3: Angebotsfrist 18 Tage nach Bekanntmachung am 2. März 2026: sicher bis 12. März, der 13. offen. Vor dem 22. August
2018 eingeleitet: keine Antwort. -/
example : ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ =
      some (.bis (.offen (Datum.toTag ⟨2026, 3, 12⟩) (Datum.toTag ⟨2026, 3, 13⟩))) ∧
    ausschreibungEnde ⟨2018, 8, 21⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ = none ∧
    ausschreibungEnde ⟨2018, 8, 22⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 19⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ =
      some (.bis (.am (Datum.toTag ⟨2026, 3, 12⟩))) := by
  decide +kernel

/-- § 19 Abs 4: Steht fest, dass der Verstoß mit einer Nachprüfung geltend zu machen war, ist der Antrag unzulässig. -/
theorem ti_feststellung_vorrang :
    feststellungRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .ja ⟨2026, 3, 3⟩ = .nein ∧
    feststellungRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .nein ⟨2026, 9, 2⟩ = .ja ∧
    feststellungRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .nein ⟨2026, 9, 3⟩ = .nein ∧
    feststellungRechtzeitig ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .offen ⟨2026, 9, 2⟩ = .offen ∧
    feststellungRechtzeitig ⟨2018, 8, 21⟩ ⟨2026, 3, 2⟩ .nichtBeantragt .ja ⟨2026, 3, 3⟩ = .offen := by
  decide +kernel

end AustrianLawLean.TirVergabenachpruefung.Fristen
