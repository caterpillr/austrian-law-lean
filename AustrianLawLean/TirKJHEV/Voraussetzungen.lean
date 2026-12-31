import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tirol: Verordnung über die Voraussetzungen für den Betrieb privater Kinder- und Jugendhilfeeinrichtungen, Gesetzesnummer 20000867

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung in Kraft am 31. Dezember 2026. Dokumentnummern der geprüften Fassung:
§ 3 `LTI40045700`, § 4 `LTI40045701`, § 6 `LTI40049741` (Fassung ab 8. Dezember 2023; frühere Fassung
vom 19. März 2021 bis 7. Dezember 2023 nicht geprüft), § 10 `LTI40045707`, § 11 `LTI40045708`, § 12 `LTI40045709`,
§ 13 `LTI40045710`. Die übrigen Paragraphen sind unverändert seit 19. März 2021.
Gesetzesnummer 20000867. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Rechtsprechung: die Titelsuche im RIS (Vwgh, Lvwg, Vfgh) ergab in der Abfrage vom 30. Dezember 2026 keinen Rechtssatz.
Nach §§, Kurztiteln und dem früheren Gesetz (TKJHG) ist nicht gesucht; das ist offen.

## Geltungsbeginn

Die Verordnung gilt in der Fassung seit 19. März 2021 (§ 13 Abs 1: Inkrafttreten mit dem Ablauf des Tages der Kundmachung);
die Fassung des § 6 seit 8. Dezember 2023. Die Funktionen rechnen nur für Stichtage ab dem jeweiligen Tag; davor antworten
sie `none` oder `offen`, weil frühere Fassungen hier nicht ausgewertet sind.

Frühjahr 2020 (COVID-19-Gesetze, 22. März bis 30. April 2020): Die Fristen des Moduls beginnen erst mit der jeweiligen
Fassung, also nach diesem Zeitraum; eine Hemmung ist deshalb nicht zu rechnen.

## Lesarten (ausdrücklich)

* **§ 3 Abs 3 („bis zum vollendeten 14. Lebensjahr“):** Pflicht, solange das Lebensalter am Stichtag unter 14 ist (`ja`).
  Am Geburtstag selbst (Vollendung des 14. Lebensjahres) ist das Ergebnis `offen`, weil die Rechtsprechung zum
  Vollendungszeitpunkt uneinheitlich ist; danach `nein`. Lebensjahre rechnet `Datum.lebensalter` (§ 903 ABGB).
* **§ 4 Abs 4 („soziale Dienste mit stationären Angeboten“):** Die Platzzahl gilt nur für stationäre Angebote; für ein
  nicht stationäres Angebot antwortet `platzzahlZulaessig` `none`, ebenso für eine Einrichtung, die kein sozialer Dienst
  (§ 20 TKJHG) ist.
* **§ 6 Abs 5 (Einsatz von Personen in Ausbildung):** Die Dienstart ist Eingabe (Bezugsbetreuung, Hauptdienst,
  Nachtdienst, übrige Leistungen). Zwei Drittel der Ausbildung verlangt der Text für Haupt- und Nachtdienst, für Nachtdienst
  zusätzlich eine Rufbereitschaft; „mehr als drei“ ist nur mit einem eigenen Nachtdienstteam mit ständiger Rufbereitschaft
  erlaubt (Lesart: hebt nur die Zahl auf). Für die übrigen Fachleistungsstunden der Krisen- und Übergangseinrichtung gelten
  die Höchstzahl drei und die 20 v. H. (Abs 5 erster Satz). Abs 7 (Leistungen nach § 5 Abs 2 lit b) ist davon getrennt
  (`litBEinsatz`): zwei Drittel der Ausbildung und die Voraussetzungen des Abs 2, ohne Höchstzahl und ohne Anteilsgrenze.
  Die sonstigen Voraussetzungen des Abs 2 einschließlich der ‚ordnungsgemäße Besorgung der Aufgaben‘ sind in `absatz2`
  als Wertung einzugeben.
* **§ 12 Abs 2 („sechs Monate vorher anzuzeigen“):** Rückwärts gerechnet: die Einstellung ist rechtzeitig, wenn sie frühestens
  an dem Tag liegt, an dem sechs Monate seit der Anzeige vergangen sind (`Datum.plusMonate`). Das Monatsende beim
  Rückrechnen ist nicht eindeutig: Liegt die Einstellung am letzten Tag eines Monats und die Anzeige nach dem Tag mit
  derselben Tageszahl sechs Monate davor (etwa Anzeige 30. August, Einstellung 28. Februar), ist das Ergebnis `offen`.
* **§ 6 Abs 4 Schlussteil (18 Monate):** Das Ende ist der Kalendertag (`plusMonate`, Klemmregel); eine Verschiebung auf einen
  Werktag regelt der Text nicht.
* **§ 11 Abs 1 (31. März, 30. September):** Feste Kalendertage; eine Verschiebung ist im Text nicht geregelt und wird nicht
  gerechnet.

## Inhalt

Modelliert: § 3 Abs 3 (Grünfläche bis zum 14. Lebensjahr), § 4 Abs 4 (höchstens 14 Betreuungsplätze), § 6 Abs 4 Schlussteil
(18 Monate), § 6 Abs 5 bis 7 (Einsatz von Personen in Ausbildung, zwei Drittel), § 6 Abs 6 (100 Stunden), § 11 Abs 1
(Rechnungslegung), § 12 Abs 2 (sechs Monate Anzeige vor Betriebseinstellung).

## Nicht modelliert

* § 1 Abs 1 (sozialpädagogische Einrichtungen nach § 22 TKJHG sind ausgenommen: Voraussetzung aller Funktionen, nicht
  geprüft), § 1 Abs 2, § 2 (Bewilligungspflicht bei Niederlassung in Tirol: Voraussetzung der Anwendung, keine Frist), § 3 Abs 1, 2 und 4 bis 8
  (Lage, Bautechnik, Ausstattung; die Pflichten haben keine Zahl), § 4 Abs 1 bis 3 (Konzept und Inhalt, ohne Frist),
  § 5 (Leistungsarten), § 6 Abs 1 bis 4 ohne die 18-Monats-Frist (Personalkonzept, Qualifikationslisten), § 6 Abs 2 (Strafregisterbescheinigung
  höchstens drei Monate alt, alle drei Jahre im Abstand, Vertrauenswürdigkeit: Nachweisfrist nicht gerechnet), § 6 Abs 8 und 9,
  § 7 (Qualitätssicherung), § 8 (Finanzierungsplan; die Deckung der Ausgaben durch die Einnahmen nach Satz 2 wäre rechenbar), § 9 (Leistungsvertrag, Entgelte nach SWÖ-KV), § 10 Abs 1 bis 2 mit lit g
  (Antragsunterlagen; Strafregisterbescheinigung höchstens drei Monate alt bei Antragstellung: Nachweis, nicht gerechnet),
  § 11 Abs 2 (Auslastungszahlen) und § 13 (Außerkrafttreten der Verordnung LGBl. Nr. 168/2014).
* § 6 Abs 5 dritter Satz, zweiter Halbsatz (Rufbereitschaft durch eine fachlich qualifizierte Person bei Nachtdiensten ohne eigenes Team) ist über
  die Eingabe `rufbereitschaft` erfasst, nicht als eigene Prüfung.

Keine Rechtsauskunft. Die Funktionen rechnen nach Eingaben, die der Benutzer angibt; wo der Text nichts sagt oder die
Eingaben fehlen, antworten sie `none` oder `offen`, nie `nein`.
-/

namespace AustrianLawLean.TirKJHEV

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verordnung gilt seit 19. März 2021 (§ 13 Abs 1; siehe Geltungsbeginn im Kopf). -/
def fassung2021Ab (stichtag : Datum) : Bool := Datum.le ⟨2021, 3, 19⟩ stichtag

/-- Die Fassung des § 6 gilt seit 8. Dezember 2023. -/
def fassung2023Ab (stichtag : Datum) : Bool := Datum.le ⟨2023, 12, 8⟩ stichtag

/-- Frühjahr 2020: ein Zeitraum von `a` bis `b`, der den 22. März bis 30. April 2020 berührt, wird nicht gerechnet. -/
def fruehjahr2020Beruehrt (a b : Datum) : Bool :=
  Datum.le a ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ b

/-- § 4 Abs 4: für soziale Dienste mit stationären Angeboten sind je Einrichtung höchstens 14 Betreuungsplätze zu
    bewilligen. `some true` heißt nur: an der Platzzahl scheitert die Bewilligung nicht. `none` für ein nicht stationäres
    Angebot, für eine Einrichtung, die kein sozialer Dienst ist, und vor dem 19. März 2021. -/
def platzzahlZulaessig (stationaer sozialerDienst : Bool) (stichtag : Datum) (n : Nat) : Option Bool :=
  if stationaer = false || sozialerDienst = false || fassung2021Ab stichtag = false then none
  else some (decide (n ≤ 14))

/-- § 3 Abs 3: bei stationären und teilstationären Angeboten für Minderjährige bis zum vollendeten 14. Lebensjahr muss eine
    Grünfläche oder ein Spielplatz in der Nähe zur Verfügung stehen. `ja`, solange das Lebensalter am Stichtag unter 14 ist;
    am Geburtstag selbst `offen` (Lesart im Kopf); danach `nein`. Ein Angebot ohne stationären oder teilstationären
    Charakter fällt nicht unter die Vorschrift (`nein`). Vor dem 19. März 2021 `offen`. -/
def gruenflaecheNoetig (angebot : Bool) (geburt stichtag : Datum) : Wertung :=
  if angebot = false then .nein
  else if fassung2021Ab stichtag = false then .offen
  else if Datum.lebensalter geburt stichtag < 14 then .ja
  else if Datum.geburtstag geburt 14 = stichtag then .offen
  else .nein

/-- § 6 Abs 4 (Schlussteil): die Zusatzqualifikation nach Abs 6 muss innerhalb von 18 Monaten nach Aufnahme der Tätigkeit
    erfolgreich abgeschlossen sein. Das Ende ist der Kalendertag (`plusMonate`, Klemmregel). `none` vor dem 8. Dezember 2023
    und in der Frühjahr-2020-Hemmung. -/
def zusatzqualifikationFristEnde (aufnahme : Datum) : Option Datum :=
  let e := Datum.plusMonate aufnahme 18
  if fassung2023Ab aufnahme = false || fruehjahr2020Beruehrt aufnahme e then none else some e

/-- § 6 Abs 6: die Ausbildung zur Vermittlung der Zusatzqualifikation hat mindestens 100 Ausbildungsstunden.
    `none` vor dem 8. Dezember 2023. -/
def zusatzqualifikationUmfangOk (stichtag : Datum) (stunden : Nat) : Option Bool :=
  if fassung2023Ab stichtag = false then none
  else some (decide (100 ≤ stunden))

/-- § 6 Abs 5 dritter Satz und Abs 7: zwei Drittel einer Ausbildung sind abgeschlossen (Schwelle, Anteil der Eingabe).
    `none` vor dem 8. Dezember 2023. -/
def zweiDrittelErreicht (stichtag : Datum) (abgeschlossen : Rat) : Option Bool :=
  if fassung2023Ab stichtag = false then none
  else some (decide (2 / 3 ≤ abgeschlossen))

/-- Dienstart einer Person in Ausbildung (§ 6 Abs 5 und 7). `bezugsbetreuung`: fallführende Bezugsbetreuung (unzulässig);
    `hauptdienst`, `nachtdienst`: nur mit zwei Dritteln der Ausbildung; `sonst`: übrige Fachleistungsstunden der Krisen- und
    Übergangseinrichtung (§ 6 Abs 5 erster Satz). -/
inductive Einsatzart where
  | bezugsbetreuung
  | hauptdienst
  | nachtdienst
  | sonst
  deriving DecidableEq, Repr

/-- § 6 Abs 5, nur für stationäre Krisen- und Übergangseinrichtungen, mit den Tatsachen zuerst: der Einsatz in der fallführenden Bezugsbetreuung ist unzulässig; höchstens
    20 v. H. der Fachleistungsstunden (`anteil`); Haupt- und Nachtdienst nur mit zwei Dritteln der Ausbildung; Nachtdienst
    zusätzlich mit Rufbereitschaft; mehr als drei Personen nur für den Nachtdienst mit eigenem Nachtdienstteam.
    `absatz2` fasst die sonstigen Voraussetzungen des Abs 2 (einschließlich ordnungsgemäßer Besorgung) als Wertung zusammen.
    Vor dem 8. Dezember 2023 `offen`. -/
def ausbildungsEinsatz (stichtag : Datum) (anzahl : Nat) (anteil : Rat) (art : Einsatzart)
    (zweiDrittel rufbereitschaft nachtdienstTeam : Bool) (absatz2 : Wertung) : Wertung :=
  if fassung2023Ab stichtag = false then .offen
  else if art = .bezugsbetreuung then .nein
  else if anteil > 1 / 5 then .nein
  else if (art = .hauptdienst || art = .nachtdienst) && zweiDrittel = false then .nein
  else if art = .nachtdienst && rufbereitschaft = false then .nein
  else if decide (anzahl ≤ 3) || (art = .nachtdienst && nachtdienstTeam) then absatz2
  else .nein

/-- § 6 Abs 7: Personen mit zwei Dritteln der Ausbildung können zu Leistungen nach § 5 Abs 2 lit b herangezogen werden,
    wenn die Voraussetzungen des Abs 2 und die ordnungsgemäße Besorgung vorliegen (`absatz2`). Keine Höchstzahl und keine
    Anteilsgrenze. Vor dem 8. Dezember 2023 `offen`. -/
def litBEinsatz (stichtag : Datum) (zweiDrittel : Bool) (absatz2 : Wertung) : Wertung :=
  if fassung2023Ab stichtag = false then .offen
  else if zweiDrittel = false then .nein
  else absatz2

/-- § 11 Abs 1 erster Satz: der Gewinn- oder Verlustausweis und die Mitarbeiterliste des Vorjahres bis zum 31. März des
    Folgejahres. Fester Kalendertag. `none` vor dem 19. März 2021 (Berichtsjahr 2019 und früher). -/
def aufstellungFrist (jahr : Nat) : Option Datum :=
  let e : Datum := ⟨jahr + 1, 3, 31⟩
  if fassung2021Ab e = false then none else some e

/-- § 11 Abs 1 zweiter Satz: Jahresabschluss, Bilanz und Gewinn- und Verlustrechnung bis zum 30. September des folgenden
    Jahres. -/
def jahresabschlussFrist (jahr : Nat) : Option Datum :=
  let e : Datum := ⟨jahr + 1, 9, 30⟩
  if fassung2021Ab e = false then none else some e

/-- § 12 Abs 2: die gänzliche oder teilweise Einstellung ist sechs Monate vorher anzuzeigen. Die Einrichtung ist bis dahin
    weiter zu betreiben, außer die Landesregierung stimmt einer früheren Einstellung zu. Ergebnis: `ja`, wenn die Einstellung
    vor Ablauf der Sechsmonatsfrist liegt und die Zustimmung fehlt (Betrieb bis zum Ende der Frist); `nein`, wenn die Frist
    abgelaufen ist oder die Zustimmung vorliegt; `offen`, wenn die Zustimmung offen ist. Vor dem 19. März 2021 `offen`. -/
def weiterbetriebPflicht (anzeige einstellung : Datum) (zustimmung : Wertung) : Wertung :=
  if fassung2021Ab anzeige = false then .offen
  else if Datum.le (Datum.plusMonate anzeige 6) einstellung
      && !((Datum.plusTage einstellung 1).tag = 1 && decide (einstellung.tag < anzeige.tag)) then .nein
  else match zustimmung with
    | .ja => .nein
    | z =>
      -- Monatsende beim Rückrechnen: Liegt die Anzeige nach dem Tag mit der Tageszahl der Einstellung, ist offen, ob
      -- sechs Monate gewahrt sind.
      if Datum.le (Datum.plusMonate anzeige 6) einstellung then .offen
      else if z = .nein then .ja else .offen

/-! ## Beispiele und Sätze -/

-- § 4 Abs 4: 14 Plätze sind zulässig, 15 nicht; ein nicht stationäres Angebot ist nicht geregelt.
example : platzzahlZulaessig true true ⟨2026, 1, 1⟩ 14 = some true := by decide
example : platzzahlZulaessig true true ⟨2026, 1, 1⟩ 15 = some false := by decide
example : platzzahlZulaessig false true ⟨2026, 1, 1⟩ 15 = none := by decide
example : platzzahlZulaessig true false ⟨2026, 1, 1⟩ 15 = none := by decide

-- § 6 Abs 7: ohne zwei Drittel nicht, mit zwei Dritteln nach Abs 2.
example : litBEinsatz ⟨2026, 1, 1⟩ true .ja = .ja := by decide +kernel
example : litBEinsatz ⟨2026, 1, 1⟩ false .ja = .nein := by decide +kernel
example : litBEinsatz ⟨2023, 12, 7⟩ true .ja = .offen := by decide +kernel

-- § 12 Abs 2 am Monatsende: Anzeige 30. August, Einstellung 28. Februar ist offen, Anzeige 28. August genügt.
example : weiterbetriebPflicht ⟨2026, 8, 30⟩ ⟨2027, 2, 28⟩ .nein = .offen := by decide +kernel
example : weiterbetriebPflicht ⟨2026, 8, 28⟩ ⟨2027, 2, 28⟩ .nein = .nein := by decide +kernel

-- § 3 Abs 3: am Tag vor dem 14. Geburtstag gilt die Pflicht, am Geburtstag selbst offen, danach nicht mehr.
example : gruenflaecheNoetig true ⟨2012, 6, 1⟩ ⟨2026, 5, 31⟩ = .ja := by decide +kernel
example : gruenflaecheNoetig true ⟨2012, 6, 1⟩ ⟨2026, 6, 1⟩ = .offen := by decide +kernel
example : gruenflaecheNoetig true ⟨2012, 6, 1⟩ ⟨2026, 6, 2⟩ = .nein := by decide +kernel
example : gruenflaecheNoetig false ⟨2012, 6, 1⟩ ⟨2026, 5, 31⟩ = .nein := by decide +kernel

-- § 6 Abs 4: 18 Monate ab 31. Jänner 2027 enden am 31. Juli 2028.
example : zusatzqualifikationFristEnde ⟨2027, 1, 31⟩ = some ⟨2028, 7, 31⟩ := by decide +kernel

-- § 6 Abs 6: 99 Stunden reichen nicht, 100 genügen.
example : zusatzqualifikationUmfangOk ⟨2026, 1, 1⟩ 99 = some false := by decide +kernel
example : zusatzqualifikationUmfangOk ⟨2026, 1, 1⟩ 100 = some true := by decide +kernel

-- § 6 Abs 5: Dienstarten mit ihren Grenzen.
example : ausbildungsEinsatz ⟨2026, 1, 1⟩ 3 (1 / 5) .sonst false false false .ja = .ja := by decide +kernel
example : ausbildungsEinsatz ⟨2026, 1, 1⟩ 4 (1 / 5) .sonst false false false .ja = .nein := by decide +kernel
example : ausbildungsEinsatz ⟨2026, 1, 1⟩ 3 (21 / 100) .sonst false false false .ja = .nein := by decide +kernel
example : ausbildungsEinsatz ⟨2026, 1, 1⟩ 2 (1 / 5) .bezugsbetreuung true true true .ja = .nein := by decide +kernel
example : ausbildungsEinsatz ⟨2026, 1, 1⟩ 2 (1 / 5) .hauptdienst false false false .ja = .nein := by decide +kernel
example : ausbildungsEinsatz ⟨2026, 1, 1⟩ 2 (1 / 5) .hauptdienst true false false .ja = .ja := by decide +kernel
example : ausbildungsEinsatz ⟨2026, 1, 1⟩ 6 (1 / 5) .nachtdienst true true true .ja = .ja := by decide +kernel
example : ausbildungsEinsatz ⟨2026, 1, 1⟩ 6 (1 / 5) .nachtdienst true false true .ja = .nein := by decide +kernel
example : ausbildungsEinsatz ⟨2023, 12, 7⟩ 2 (1 / 5) .sonst false false false .ja = .offen := by decide +kernel

-- § 6 Abs 5 und 7: zwei Drittel sind die Schwelle.
example : zweiDrittelErreicht ⟨2026, 1, 1⟩ (2 / 3) = some true := by decide +kernel
example : zweiDrittelErreicht ⟨2026, 1, 1⟩ (3 / 5) = some false := by decide +kernel

-- § 11 Abs 1: Fristen für das Berichtsjahr 2026, und für 2019 nicht (vor der Fassung).
example : aufstellungFrist 2026 = some ⟨2027, 3, 31⟩ := by decide
example : jahresabschlussFrist 2026 = some ⟨2027, 9, 30⟩ := by decide
example : aufstellungFrist 2019 = none := by decide

-- § 12 Abs 2: Anzeige am 31. Jänner 2026 erlaubt eine Einstellung am 31. Juli 2026; früher wirkt die Pflicht.
example : weiterbetriebPflicht ⟨2026, 1, 31⟩ ⟨2026, 7, 31⟩ .offen = .nein := by decide +kernel
example : weiterbetriebPflicht ⟨2026, 1, 31⟩ ⟨2026, 7, 30⟩ .nein = .ja := by decide +kernel
example : weiterbetriebPflicht ⟨2026, 1, 31⟩ ⟨2026, 7, 30⟩ .ja = .nein := by decide +kernel
example : weiterbetriebPflicht ⟨2026, 1, 31⟩ ⟨2026, 7, 30⟩ .offen = .offen := by decide +kernel

end AustrianLawLean.TirKJHEV
