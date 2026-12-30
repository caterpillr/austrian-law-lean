import AustrianLawLean.LandesVergabe.Fristkern

/-!
# Oö. Vergaberechtsschutzgesetz 2006: Antrags-, Folgen-, Einwendungs- und Entscheidungsfristen, Mutwillensstrafe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer `20000435`. Dokumentnummern (`LOO…`): § 3 `LOO40019227`, § 4 `LOO40019228`, § 6 `LOO40019230`, § 13
`LOO40019235`, § 14 `LOO40019236`, § 16 `LOO40019238`, § 20 `LOO40019243`, § 21 `LOO40007394`, § 21a `LOO40019246`. Außer § 21 (seit 21. Dezember
2006) gelten diese Dokumente nach der Tabelle des RIS seit 5. Oktober 2018. Die früheren Fassungen sind nicht abgeglichen.

## Modelliert

* § 3 Abs 1 mit § 4 Abs 1 und 2: Antrag auf Nachprüfung, zehn bzw. 15 Tage (Direktvergabe zehn Tage ab Kenntnis), längstens bis zur
  Zuschlagserteilung oder Widerrufserklärung (`antragsEnde`, `direktEnde`). Elektronisch heißt hier auch per Telefax.
* § 4 Abs 3: Anfechtung der Ausschreibung bis sieben Tage vor Ablauf der Angebotsfrist (Lesart: acht Tage davor sicher),
  wenn diese mehr als 17 bzw. 22 Tage beträgt (`ausschreibungEnde`).
* § 6 Abs 3: zehn Tage für begründete Einwendungen (`einwendungsEnde`).
* § 13 mit § 21a Abs 2: Feststellungsantrag, sechs Monate ab dem Tag, an dem man vom Zuschlag oder Widerruf wusste oder wissen
  konnte, bei rechtzeitig beantragter Verfahrenshilfe ab der Zustellung (`feststellungsEnde`).
* § 14 Abs 4: Der Feststellungsantrag nach § 12 Abs 1 ist unzulässig, wenn der Verstoß mit einer Nachprüfung geltend gemacht
  werden konnte (`feststellungRechtzeitig`).
* § 16 Abs 9 und 10: Frist, bis zu der der Antrag eingebracht sein muss, damit die Abs 2 bis 8 gelten (`abs9Ende`,
  `abs9Rechtzeitig`).
* § 20 Abs 1 bis 3: Entscheidungsfristen (`entscheidungNichtigerklaerung`, `entscheidungEinstweilig`, `entscheidungFeststellung`).
* § 21: Höchstgrenze der Mutwillensstrafe im Nachprüfungs- und Provisorialverfahren (`mutwillenstrafeImRahmen`, in Cent).

## Geltungsbeginn

Für Vorgänge vor dem 5. Oktober 2018 liefern die Fristfunktionen `none` bzw. `offen`, weil nicht geprüft ist, welche Fassung galt
(maßgeblich ist jeweils der Tag des Vorgangs: Beginn der Frist, Zuschlag, Einlangen). § 24 Abs 2 bis 4 sind Übergangsregeln zum
Oö. Vergabenachprüfungsgesetz von 2002; eine Regel zur Novelle LGBl. Nr. 77/2018 ist in § 24 nicht gefunden. Die
Mutwillensstrafe hat keine Datumseingabe: § 21 steht seit 21. Dezember 2006 in diesem Dokument.

## Lesarten

* **Antragstag** ist der Tag der Einbringung oder der Postaufgabe (Postlauf, § 33 Abs 3 AVG, über § 17 VwGVG). Per E-Mail, Fax oder ERV außerhalb der
  kundgemachten Amtsstunden Eingebrachtes gilt erst mit deren Wiederbeginn als eingebracht (LVwG Tirol, LVwG-2023/S1/1681-5; für dieses Land Analogie); nicht für elektronische Zustelldienste.
  § 33 Abs 3 AVG betrifft nur Fristen: Liegt der Zuschlag oder Widerruf zwischen Postaufgabe und Einlangen, entscheidet das Modell nicht,
  ob der Antrag noch zulässig war.
* **Entscheidungsfristen:** Zwischen rechnerischem und verschobenem Ende `offen`. Die 15 Tage nach Zurückstellung zur Verbesserung
  zählen ab dem ersten Einlangen (Lesart; ab dem Wiedereinlangen wäre auch lesbar).
* **Entscheidung = Absendung** (§ 20): Ausdrücklich sagt das nur § 20 Abs 2 für die einstweilige Verfügung; für Abs 1 und 3 wird
  dasselbe gelesen.
* **Verschiebung am freien Tag** nach § 33 Abs 2 AVG (`Fristende.endeAvgOderArt5`); wo AVG und Art 5 EuFrÜb nicht auf denselben Tag
  führen, ist das Ende offen.
* **§ 16 Abs 9 Satz 2** („Abweichend vom ersten Satz“): Die 30 Tage ersetzen die Sechs-Monats-Frist nur in den beiden genannten
  Fällen; ein nicht verbliebener Bieter mit Z 3 oder 4 bleibt bei Satz 1.
* **Verfahrenshilfe und § 16 Abs 9:** § 21a Abs 2 verschiebt nur die Frist für die Einbringung des Feststellungsantrags. Ob sie auch
  die Fristen des § 16 Abs 9 verschiebt, ist offen; `abs9Ende` rechnet ohne Verfahrenshilfe.
* Weitere Lesarten zum Rechenkern (sechs Monate nach dem Zuschlag, COVID-19) stehen in `LandesVergabe.Fristkern`.

## Rechtsprechung

* VwGH 2007/04/0148 (1. Juli 2010, zur früheren Fassung des § 4 Abs 3): Sieben volle Tage müssen bis zum Tag des Ablaufs der
  Angebotsfrist verbleiben (gelesen und zitiert in `LandesVergabe.Nachpruefung`; Übertragung auf die heutige Fassung ist Analogie).
* LVwG OÖ 17. 3. 2022, LVwG-840245/21/HW: Zu § 13 heißt es, ein Feststellungsantrag sei »innerhalb von sechs Monaten ab dem Zeitpunkt
  einzubringen, in dem der Antragsteller vom Zuschlag Kenntnis erlangt hat oder Kenntnis erlangen hätte können« (im Entscheidungstext gelesen).

Abfragen am 30. Dezember 2026 nach dem Gesetzestitel: ‚Vergaberechtsschutzgesetz 2006‘ Vwgh 11 Treffer, Lvwg 4 (ab 2014), Vfgh 0;
Vorgänger ‚Oö. Vergabenachprüfungsgesetz‘ Vwgh 12, Lvwg 0, Vfgh 2.
Die Trefferlisten sind nur nach Schlagworten durchgesehen, die meisten Entscheidungen nicht gelesen; das ist keine
erschöpfende Suche. Die Lesarten sind, wo nichts anderes steht, solche des Modells.

## Befunde

* Die Frist eines verbliebenen Bieters sind 30 Tage ab der Mitteilung, die eines nicht verbliebenen mit Z 3 oder 4 sechs Monate
  (Lesart des Satzes 2). Bei Mitteilung am Tag des Zuschlags endet die erste früher, zum Beispiel `oo_abs9_bieter_beispiel`.
* Die Entscheidungsfristen des § 20 nennen keine Rechtsfolge; das Modell sagt nur, ob rechtzeitig abgesendet wurde.

## Nicht modelliert

* § 5 Abs 3 und 4, § 8 Abs 6 und 7, § 14 Abs 2 und 3 (Einbringung bei der in der Ausschreibung falsch genannten Behörde);
  Wiedereinsetzung (§ 33 VwGVG).
* § 3 Abs 2 (gemeinsame Anfechtung von Ausscheiden und Zuschlagsentscheidung).
* § 8 Abs 3 und weitere Regeln zur einstweiligen Verfügung; § 12 Abs 4 (Fortführung als Feststellungsverfahren nach Zuschlag, sechs
  Wochen, längstens sechs Monate; Zeiten vor VfGH und VwGH zählen nicht).
* § 16 Abs 1 bis 8 (Voraussetzungen und Folgen, Geldbuße), § 16a, § 22 und § 23 (Gebühren; § 23 Abs 3 nennt drei Wochen für die
  Entscheidung über den Gebührenersatz).

@nicht-modelliert p3/abs1: Interesse am Vertrag und Schaden werden nicht geprüft; in den Fristfunktionen steckt nur die zeitliche Grenze
@nicht-modelliert p3/abs2: gemeinsame Anfechtung, aufschiebende Wirkung und Verbindung der Verfahren
@nicht-modelliert p3/abs3: gemeinsame Anfechtung, aufschiebende Wirkung und Verbindung der Verfahren
@nicht-modelliert p6/abs1: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p6/abs2: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p6/abs4: Parteistellung ohne Frist für Einwendungen; keine Eingabe der Fristfunktionen
@nicht-modelliert p6/abs3/satz4: sinngemäße Geltung des § 42 Abs 3 AVG (Wiedererlangung der Parteistellung)
@nicht-modelliert p6/abs3/satz5-6: Anmerkung des RIS zur Kundmachung, kein Normtext
@nicht-modelliert p14/abs1: Inhalt des Feststellungsantrags, nicht Gegenstand der Fristfunktionen
@nicht-modelliert p14/abs2: Einbringung bei der in der Ausschreibung falsch oder nicht angegebenen Behörde
@nicht-modelliert p14/abs3: unrichtig oder nicht angegebener Auftraggeber
@nicht-modelliert p14/abs4/satz2-3: Anmerkung des RIS zur Kundmachung, kein Normtext
@nicht-modelliert p14/abs5: Vergebührung, nicht Gegenstand der Fristfunktionen
@nicht-modelliert p16/abs1: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p16/abs2: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p16/abs3: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p16/abs4: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p16/abs5: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p16/abs6: Voraussetzungen und Folgen für den Vertrag; modelliert ist nur die Frist, von der sie abhängen
@nicht-modelliert p16/abs7: Geldbuße mit Bemessung; nicht nachgebaut
@nicht-modelliert p16/abs8: Geldbuße mit Bemessung; nicht nachgebaut
@nicht-modelliert p21/t1/satz2: Bemessung nach § 19 VStG ist Ermessen
@nicht-modelliert p21a/abs1: Voraussetzungen und Einbringung des Verfahrenshilfeantrags; gerechnet wird nur die Wirkung auf die Feststellungsfrist
@nicht-modelliert p21a/abs3: Voraussetzungen und Einbringung des Verfahrenshilfeantrags; gerechnet wird nur die Wirkung auf die Feststellungsfrist
@nicht-modelliert p21a/abs4: Voraussetzungen und Einbringung des Verfahrenshilfeantrags; gerechnet wird nur die Wirkung auf die Feststellungsfrist

-/

-- Modultabelle: §§ 3, 4 Abs 1 und 2, 6 Abs 3, 13, 16 Abs 9 und 10, 20, 21, 21a Abs 2 OÖ Vergaberechtsschutzgesetz 2006: Antrags-, Einwendungs-, Feststellungs- und Entscheidungsfristen, Mutwillensstrafe | `oo_feststellung_sechs_monate`, `oo_abs9_bieter_beispiel`

namespace AustrianLawLean.OoeVergaberechtsschutz.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung (Zustellweg Ausgang antragsfristTage direktvergabeFristTage)
open AustrianLawLean.LandesVergabe.Fristkern (Ziffer Verfahrenshilfe Verfahrensart antragAusgang feststellungsFrist vertragsFrist
  vertragsRechtzeitig wahrt einwendungsFrist feststellungWahrt ausschreibungAusgang entschiedenInMonaten entschiedenInTagen imDeckel)

/-- Seit 5. Oktober 2018 (LGBl. Nr. 77/2018). -/
def inkraft2018 (stichtag : Datum) : Bool := Datum.le ⟨2018, 10, 5⟩ stichtag

/-- § 3 Abs 1 und § 4 Abs 1: Antrag auf Nachprüfung am `antragstag`, Frist ab Übermittlung oder Bekanntmachung (`beginn`), nur bis
zur Zuschlagserteilung oder Widerrufserklärung (`zuschlagOderWiderruf`, `none`: noch nicht). Elektronisch heißt
hier auch per Telefax. Für die Anfechtung der Ausschreibung gibt `ausschreibungEnde` die längere Frist.

@key p4/abs1
-/
def antragsEnde (beginn : Datum) (w : Zustellweg) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if !inkraft2018 beginn then none else antragAusgang beginn (antragsfristTage w) zuschlagOderWiderruf antragstag

/-- § 4 Abs 2: Direktvergabe, zehn Tage ab Kenntnis oder Kennenmüssen (`kenntnis`), mit derselben Grenze.

@key p4/abs2
-/
def direktEnde (kenntnis : Datum) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if !inkraft2018 kenntnis then none else antragAusgang kenntnis direktvergabeFristTage zuschlagOderWiderruf antragstag

/-- § 4 Abs 3: Anfechtung der Ausschreibung (auch der Frist für Wettbewerbsarbeiten und Teilnahmeanträge), rückwärts vom Ablauf der
Angebotsfrist gerechnet, ab der Bekanntmachung (`bekanntmachung`); bei Direktvergabe mit vorheriger Bekanntmachung
(`direktMitBek`) nicht verlängert. `elektronisch`: Unterlagen auf elektronischem Weg bereitgestellt.

@key p4/abs3
-/
def ausschreibungEnde (bekanntmachung angebotsfristEnde : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg)
    (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if !inkraft2018 bekanntmachung then none
  else ausschreibungAusgang bekanntmachung angebotsfristEnde direktMitBek elektronisch w zuschlagOderWiderruf antragstag

/-- § 6 Abs 3: zehn Tage für begründete Einwendungen. Für den in Aussicht genommenen Bieter (`zuschlagsbieter`) ab Zustellung der
Verständigung (`verstaendigung`), für andere Parteien ab Bekanntmachung der Verfahrenseinleitung (`bekanntmachung`); eine frühere
mündliche Verhandlung ist die späteste Gelegenheit.

@key p6/abs3/satz1-3
-/
def einwendungsEnde (zuschlagsbieter : Bool) (verstaendigung bekanntmachung : Datum) (verhandlung : Option Datum) :
    Option Fristende.Ende :=
  let beginn := if zuschlagsbieter then verstaendigung else bekanntmachung
  if !inkraft2018 beginn then none else einwendungsFrist beginn verhandlung true

/-- § 13 mit § 21a Abs 2: Feststellungsantrag nach § 12 Abs 1, sechs Monate ab dem Tag, an dem man vom Zuschlag oder Widerruf
wusste oder wissen konnte (`kenntnis`).

@key p13
@key p21a/abs2
-/
def feststellungsEnde (kenntnis : Datum) (vh : Verfahrenshilfe) : Option Fristende.Ende :=
  if !inkraft2018 kenntnis then none else feststellungsFrist kenntnis vh

/-- § 13 und § 14 Abs 4: Ist der Feststellungsantrag nach § 12 Abs 1 am `antragstag` weder verspätet noch wegen des Vorrangs der
Nachprüfung ausgeschlossen? `nachpruefungMoeglich`: Der Verstoß hätte in einem Nachprüfungsverfahren geltend gemacht werden
können. `ja` heißt nur, dass diese beiden nicht entgegenstehen.

@key p14/abs4
-/
def feststellungRechtzeitig (kenntnis : Datum) (vh : Verfahrenshilfe) (nachpruefungMoeglich : Wertung.Wertung)
    (antragstag : Datum) : Wertung.Wertung :=
  if !inkraft2018 kenntnis then .offen
  else feststellungWahrt (feststellungsEnde kenntnis vh) nachpruefungMoeglich antragstag

/-- § 16 Abs 9 und 10: Frist, bis zu der der Antrag nach § 12 Abs 1 Z 2 bis 4 (`z`) eingebracht sein muss, damit die Abs 2 bis 8
gelten. `bieter`: verbliebener Bieter; `ausnahme`: Abs 10 (nur Z 2): Die Auftraggeberin hat bei einem Vergabeverfahren ohne
vorherige Bekanntmachung zulässig die begründete Zuschlagsentscheidung bekannt gemacht und erst nach zehn Tagen zugeschlagen.

@key p16/abs9
@key p16/abs10
-/
def abs9Ende (z : Ziffer) (bieter : Bool) (ausnahme : Wertung.Wertung) (zuschlag : Datum)
    (mitteilung bekanntgabe : Option Datum) :
    Option Fristende.Ende :=
  if !inkraft2018 zuschlag then none else vertragsFrist z bieter ausnahme zuschlag mitteilung bekanntgabe

/-- Ob ein Antrag am `antragstag` die Frist des § 16 Abs 9 wahrt. `ja` heißt nur, dass die Frist nicht entgegensteht; `nein`, dass
die Abs 2 bis 8 nicht gelten („nur, wenn“). -/
def abs9Rechtzeitig (z : Ziffer) (bieter : Bool) (ausnahme : Wertung.Wertung)
    (zuschlag : Datum)
    (mitteilung bekanntgabe : Option Datum) (antragstag : Datum) : Wertung.Wertung :=
  if !inkraft2018 zuschlag then .offen
  else vertragsRechtzeitig z bieter ausnahme zuschlag mitteilung bekanntgabe antragstag

/-- § 20 Abs 1: Nichtigerklärung „spätestens aber zwei Monate nach Einlangen des Antrags“.

@key p20/abs1
-/
def entscheidungNichtigerklaerung (einlangen entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2018 einlangen then .offen else entschiedenInMonaten einlangen entscheidung 2

/-- § 20 Abs 2: einstweilige Verfügung binnen zehn Tagen, nach Zurückstellung zur Verbesserung (`verbessert`) binnen 15 Tagen.

@key p20/abs2
-/
def entscheidungEinstweilig (einlangen entscheidung : Datum) (verbessert : Bool) : Wertung.Wertung :=
  if !inkraft2018 einlangen then .offen
  else entschiedenInTagen einlangen entscheidung (if verbessert then 15 else 10)

/-- § 20 Abs 3: Feststellungsantrag nach § 12 Abs 1 und 2, zwei Monate nach Einlangen.

@key p20/abs3
-/
def entscheidungFeststellung (einlangen entscheidung : Datum) : Wertung.Wertung :=
  entscheidungNichtigerklaerung einlangen entscheidung

/-- § 21: Höchstgrenze der Mutwillensstrafe „im Nachprüfungsverfahren und im Verfahren zur Erlassung einer einstweiligen Verfügung“:
ein Prozent des geschätzten Auftragswertes, höchstens 20.000 Euro. `none` im Feststellungsverfahren: § 21 regelt es nicht.

@key p21/t1/satz1
-/
def mutwillenstrafeImRahmen (verfahren : Verfahrensart) (auftragswertCent strafeCent : Nat) : Option Bool :=
  match verfahren with
  | .feststellung => none
  | _ => some (imDeckel auftragswertCent strafeCent 2000000)

/-- § 21: Die Strafe ist im Rahmen nie höher als 20.000 Euro. (Ausgewiesen: folgt aus der Definition.) -/
theorem oo_mutwillen_deckel (v : Verfahrensart) (a s : Nat) (h : mutwillenstrafeImRahmen v a s = some true) : s ≤ 2000000 := by
  cases v
  · exact LandesVergabe.Fristkern.imDeckel_hoechstens a s _ (Option.some.inj h)
  · exact LandesVergabe.Fristkern.imDeckel_hoechstens a s _ (Option.some.inj h)
  · cases h

/-- § 21: ein Prozent und der Deckel; im Feststellungsverfahren keine Aussage. -/
example : mutwillenstrafeImRahmen .nachpruefung 300000000 2500000 = some false ∧
    mutwillenstrafeImRahmen .einstweiligeVerfuegung 300000000 2000000 = some true ∧
    mutwillenstrafeImRahmen .nachpruefung 100000000 1000001 = some false ∧
    mutwillenstrafeImRahmen .nachpruefung 100000000 1000000 = some true ∧
    mutwillenstrafeImRahmen .feststellung 300000000 2500000 = none := by
  decide

/-- § 4 Abs 1 und § 3 Abs 1: zehn Tage elektronisch, 15 Tage auf der Post, aber nicht mehr nach dem Zuschlag; Beginn in der COVID-Zeit
oder vor dem 5. Oktober 2018: keine Antwort. -/
example :
    antragsEnde ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung none ⟨2026, 6, 12⟩ = some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) ∧
    antragsEnde ⟨2026, 6, 2⟩ .postOderAnders none ⟨2026, 6, 17⟩ = some (.bis (.am (Datum.toTag ⟨2026, 6, 17⟩))) ∧
    antragsEnde ⟨2026, 6, 2⟩ .postOderAnders (some ⟨2026, 6, 8⟩) ⟨2026, 6, 9⟩ = some .nichtMehrZulaessig ∧
    antragsEnde ⟨2026, 6, 2⟩ .postOderAnders (some ⟨2026, 6, 8⟩) ⟨2026, 6, 8⟩ = some .amZuschlagstag ∧
    antragsEnde ⟨2020, 3, 25⟩ .elektronischOderBekanntmachung none ⟨2020, 4, 1⟩ = none ∧
    antragsEnde ⟨2020, 4, 6⟩ .elektronischOderBekanntmachung none ⟨2020, 4, 8⟩ =
      some (.bis (.am (Datum.toTag ⟨2020, 4, 16⟩))) ∧
    antragsEnde ⟨2018, 10, 4⟩ .elektronischOderBekanntmachung none ⟨2018, 10, 8⟩ = none := by
  decide

/-- § 4 Abs 2: Kenntnis am 2. Juni 2026, zehn Tage. -/
example : direktEnde ⟨2026, 6, 2⟩ none ⟨2026, 6, 12⟩ = some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) := by
  decide

/-- § 6 Abs 3: der in Aussicht genommene Bieter ab der Verständigung (2. März), andere ab der Bekanntmachung (4. März). -/
example : einwendungsEnde true ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ none = some (.am (Datum.toTag ⟨2026, 3, 12⟩)) ∧
    einwendungsEnde false ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ none = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) := by
  decide +kernel

/-- § 13 (Monatsende): Kenntnis am 31. August 2026, Ende am 28. Februar 2027 (Sonntag), daher 1. März. Mit am 1. März beantragter
Verfahrenshilfe und Zustellung am 3. Mai 2027 läuft die Frist bis 3. November 2027. -/
theorem oo_feststellung_sechs_monate :
    feststellungsEnde ⟨2026, 8, 31⟩ .nichtBeantragt = some (.am (Datum.toTag ⟨2027, 3, 1⟩)) ∧
    feststellungsEnde ⟨2026, 8, 31⟩ (.beantragt ⟨2027, 3, 1⟩ (some ⟨2027, 5, 3⟩)) = some (.am (Datum.toTag ⟨2027, 11, 3⟩)) := by
  decide +kernel

/-- § 13 in der COVID-Zeit: Kenntnis am 20. April 2020 liefert kein Ende. -/
example : feststellungsEnde ⟨2020, 4, 20⟩ .nichtBeantragt = none := by decide +kernel

/-- § 16 Abs 9 Satz 2 Z 1: Zuschlag und Mitteilung am 2. März 2026. Am 1. April ist der Antrag des verbliebenen Bieters rechtzeitig,
am 2. April nicht; wer nicht verblieben ist und Z 3 beantragt, hat am 2. April noch Zeit. -/
theorem oo_abs9_bieter_beispiel :
    abs9Rechtzeitig .z3 true .nein ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 1⟩ = .ja ∧
    abs9Rechtzeitig .z3 true .nein ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 2⟩ = .nein ∧
    abs9Rechtzeitig .z3 false .nein ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 2⟩ = .ja := by
  decide +kernel

/-- § 16 Abs 10 betrifft nur Z 2: Bei Z 2 gibt es bei offener Ausnahme keine Aussage, bei Z 4 schon. -/
example : abs9Rechtzeitig .z2 true .offen ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 3, 20⟩ = .offen ∧
    abs9Rechtzeitig .z4 true .offen ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 3, 20⟩ = .ja := by
  decide +kernel

/-- § 20 Abs 1: Einlangen am 4. März 2026, zwei Monate bis 4. Mai; § 20 Abs 2: zehn Tage, nach Verbesserung 15. -/
example : entscheidungNichtigerklaerung ⟨2026, 3, 4⟩ ⟨2026, 5, 4⟩ = .ja ∧
    entscheidungNichtigerklaerung ⟨2026, 3, 4⟩ ⟨2026, 5, 5⟩ = .nein ∧
    entscheidungFeststellung ⟨2026, 3, 4⟩ ⟨2026, 5, 5⟩ = .nein ∧
    entscheidungEinstweilig ⟨2026, 6, 2⟩ ⟨2026, 6, 12⟩ false = .ja ∧
    entscheidungEinstweilig ⟨2026, 6, 2⟩ ⟨2026, 6, 13⟩ false = .nein ∧
    entscheidungEinstweilig ⟨2026, 6, 2⟩ ⟨2026, 6, 17⟩ true = .ja := by
  decide +kernel

/-- § 4 Abs 3: Angebotsfrist 18 Tage nach Bekanntmachung am 2. März 2026: sicher bis 12. März, der 13. offen. Vor dem 5. Oktober 2018
keine Antwort. -/
example : ausschreibungEnde ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ =
      some (.bis (.offen (Datum.toTag ⟨2026, 3, 12⟩) (Datum.toTag ⟨2026, 3, 13⟩))) ∧
    ausschreibungEnde ⟨2018, 10, 4⟩ ⟨2018, 10, 30⟩ false true .elektronischOderBekanntmachung none ⟨2018, 10, 5⟩ = none ∧
    ausschreibungEnde ⟨2018, 10, 5⟩ ⟨2018, 10, 22⟩ false true .elektronischOderBekanntmachung none ⟨2018, 10, 5⟩ =
      some (.bis (.am (Datum.toTag ⟨2018, 10, 15⟩))) := by
  decide +kernel

/-- § 14 Abs 4: Steht fest, dass der Verstoß mit einer Nachprüfung geltend zu machen war, ist der Antrag unzulässig. -/
theorem oo_feststellung_vorrang :
    feststellungRechtzeitig ⟨2026, 3, 2⟩ .nichtBeantragt .ja ⟨2026, 3, 3⟩ = .nein ∧
    feststellungRechtzeitig ⟨2026, 3, 2⟩ .nichtBeantragt .nein ⟨2026, 9, 2⟩ = .ja ∧
    feststellungRechtzeitig ⟨2026, 3, 2⟩ .nichtBeantragt .nein ⟨2026, 9, 3⟩ = .nein ∧
    feststellungRechtzeitig ⟨2026, 3, 2⟩ .nichtBeantragt .offen ⟨2026, 9, 2⟩ = .offen ∧
    feststellungRechtzeitig ⟨2018, 10, 4⟩ .nichtBeantragt .ja ⟨2018, 10, 5⟩ = .offen := by
  decide +kernel

end AustrianLawLean.OoeVergaberechtsschutz.Fristen
