import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ARG.Feiertage

/-!
# Vorarlberger Veranstaltungsgesetz: Bewilligung im Umherziehen, Anzeige, Spielverbot, Strafrahmen (§§ 5, 9, 14)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000253, Dokumentnummer LVB40003472 (Kopf); Kurztitel
„Veranstaltungsgesetz“, Kundmachung „LGBl.Nr. 1/1989“, zuletzt geändert durch LGBl. Nr. 4/2022 (Kopf); Stand der
Paragraphen, gelesen am 23. Dezember 2026. Dokumentnummern der geltenden Fassung je Paragraph: § 5 LVB40032984 (Fassung
LGBl. Nr. 38/2002 und 78/2017), § 9 LVB40042238 (Fassung LGBl. Nr. 4/2022), § 14 LVB40032986 (Fassung LGBl. Nr. 78/2017),
§ 15 LVB40032987 CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 5 Abs 1: „Zirkusveranstaltungen, Lichtspielvorführungen, Schaustellungen, Darbietungen und Belustigungen bedürfen einer
Bewilligung der Bezirkshauptmannschaft, wenn sie im Umherziehen abgehalten werden und wenn dabei mit erheblichen
Gefährdungen von Besuchern oder Sachen durch technische Anlagen oder Betriebsmittel zu rechnen ist. Vortrags-, Theater-
und Musikveranstaltungen bedürfen keiner Bewilligung.“

§ 5 Abs 2 (Satz 1, gekürzt): Veranstaltungen, „für die eine aufrechte veranstaltungsrechtliche Bewilligung einer
zuständigen Behörde eines anderen Bundeslandes besteht, bedürfen keiner Bewilligung, wenn die beabsichtigte
Veranstaltung unter Anschluss der aufrechten Bewilligung nach fremdem Recht der Bezirkshauptmannschaft vier Wochen
vorab mit Anzeige zur Kenntnis gebracht wird und die Durchführung der Veranstaltung im Rahmen der sinngemäß anzuwendenden
Bewilligung nach fremdem Recht erfolgt“.

§ 9 Abs 1: „Die erwerbsmäßige Veranstaltung von Spielen ist verboten, wenn vermögenswerte Gewinne ausgefolgt oder in
Aussicht gestellt werden und Gewinn oder Verlust nicht ausschließlich oder überwiegend vom Zufall abhängen, sofern nicht
nur um geringe Beträge gespielt wird.“

§ 9 Abs 2: „Nicht unter das Verbot nach Abs. 1 fallen typische Warenausspielungen im Rahmen von traditionellen
Schaustellergeschäften oder diesen ähnlichen Spielen.“

§ 14 Abs 1: Eine Übertretung begeht unter anderem, wer „eine Veranstaltung entgegen dem Verbot gemäß § 9 Abs. 1 oder 4
abhält“ oder „eine bewilligungspflichtige Veranstaltung (§ 5 Abs. 1) ohne Bewilligung abhält“.

§ 14 Abs 2: „Übertretungen gemäß Abs. 1 sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 2.000 Euro zu
bestrafen.“

Rechtsprechung: nicht abgefragt in dieser Sitzung; die Abfrage des Leseberichts ist noch ausstehend. Keine
Rechtsauskunft. Siehe README.
## Geltungsbeginn

Das Gesetz (Kopf) trat am 25. Jänner 1989 in Kraft (LGBl. Nr. 1/1989). Die §§ 1, 2, 5 und 14 haben in der geltenden Fassung
das Inkrafttreten 1. Jänner 2018 (LGBl. Nr. 78/2017, Art. III; § 15 Abs 4); § 9 in der Fassung LGBl. Nr. 4/2022 (Inkrafttreten
dieser Änderung nicht gelesen, § 16 offen). § 15 Abs 2: die §§ 9, 10 und 14 in der Fassung LGBl. Nr. 3/2007 traten am 1. September
2007 in Kraft. § 15 Abs 1: nach früherem Recht erworbene Berechtigungen bleiben unberührt. Das Modell gilt deshalb nur für
Anmeldungen und Veranstaltungen ab dem 1. Jänner 2018 (`gilt`); für früher begonnene Fälle ist die Ausgabe `offen`, weil wir den
früheren Wortlaut nicht geprüft haben.

-/

-- Modultabelle: §§ 5, 9, 14 Vorarlberger Veranstaltungsgesetz | `bewilligungspflichtig_umherziehend`, `anzeige_vier_wochen`, `spiel_verboten_beispiele`, `strafe_hoechstens_2000`

namespace AustrianLawLean.VbgVAG.Bewilligung

open AustrianLawLean.Grundlagen

/-- Ein Vorhaben nach § 5 Abs 1 (Eingaben; die Tatfragen sind nicht aus den Paragraphen ableitbar). -/
structure Vorhaben where
  /-- Die Veranstaltung wird im Umherziehen abgehalten (Tatfrage). -/
  umherziehend : Bool
  /-- Mit erheblichen Gefährdungen durch technische Anlagen oder Betriebsmittel ist zu rechnen (Tatfrage). -/
  erheblicheGefaehrdung : Bool
  /-- Eine der Arten „Zirkusveranstaltungen, Lichtspielvorführungen, Schaustellungen, Darbietungen, Belustigungen“
  (Tatfrage, Eingabe). -/
  artAusListe : Bool
  /-- Vortrags-, Theater- oder Musikveranstaltung (§ 5 Abs 1 Satz 2; Tatfrage). -/
  vortragTheaterMusik : Bool
  deriving Repr

/-- § 5 Abs 1: Bewilligungspflicht der Bezirkshauptmannschaft. Die Ausnahme für Vortrags-, Theater- und
Musikveranstaltungen geht vor. Eine Veranstaltung „im Umherziehen“ ohne Gefährdung ist nicht bewilligungspflichtig. -/
def bewilligungspflichtig (v : Vorhaben) : Bool :=
  v.umherziehend && v.erheblicheGefaehrdung && v.artAusListe && !v.vortragTheaterMusik

/-- Geltung des Gesetzes in der Fassung LGBl. Nr. 78/2017: ab 1. Jänner 2018 (§ 15 Abs 4 nach dem Kopf). -/
def geltungsbeginn : Datum := { jahr := 2018, monat := 1, tag := 1 }

/-- Gilt das Modell für einen Stichtag? -/
def gilt (d : Datum) : Bool :=
  Datum.le geltungsbeginn d

/-- Der Tag `n` Tage vor `d` (kalendarisch rückwärts gezählt). -/
def rueckwaerts (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => Datum.vortag (rueckwaerts d n)

/-- Ein Tag, auf den eine Frist nach § 33 Abs 2 AVG verschoben werden kann: Samstag, Sonntag, Feiertag nach § 7 Abs 2
ARG, Karfreitag oder 24. Dezember. Für Daten ab dem Jahr 2000 gerechnet. -/
def fristendeNichtWerktag (d : Datum) : Bool :=
  d.jahr < 2000 || Datum.wochentag d == 5 || AustrianLawLean.ARG.Feiertage.istSonntag d
    || AustrianLawLean.ARG.Feiertage.istFeiertag d || (d.monat == 12 && d.tag == 24)
    || Datum.toTag d + 2 == AustrianLawLean.ARG.Feiertage.osterTag d.jahr

/-- Der erste Werktag ab `d` (höchstens `n` Schritte nach vorn). -/
def naechsterWerktag (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => if fristendeNichtWerktag d then naechsterWerktag (Datum.folgetag d) n else d

/-- Anzeige nach § 5 Abs 2: Die Anzeige muss vier Wochen (28 Tage) vor dem Beginn eingehen. `ja`, wenn sie spätestens am
rechnerischen Tag eingeht; `nein`, wenn der rechnerische Tag ein Werktag ist und die Anzeige später kommt; sonst `offen`
(Verschiebung bis zum nächsten Werktag nach § 33 Abs 2 AVG offen, Annahme 4). Vor dem Jahr 2018 `offen`. -/
def anzeigeRechtzeitig (beginn anzeige : Datum) : Grundlagen.Wertung.Wertung :=
  if !gilt beginn then .offen
  else
    let rechnerisch := rueckwaerts beginn 28
    if Datum.le anzeige rechnerisch then .ja
    else if fristendeNichtWerktag rechnerisch && Datum.le anzeige (naechsterWerktag rechnerisch 14) then .offen
    else .nein

/-- § 5 Abs 2: Eine aufrechte Bewilligung eines anderen Bundeslandes ersetzt die Bewilligung, wenn die Anzeige rechtzeitig
eingeht und die Durchführung im Rahmen dieser Bewilligung bleibt. Ohne den Rahmen ist die Antwort `nein`. Eingaben:
`fremdeBewilligung`, `imRahmen`; die Anzeige kommt aus `anzeigeRechtzeitig`. -/
def ersetztDurchFremde (fremdeBewilligung imRahmen : Bool) (anzeige : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung :=
  if fremdeBewilligung && imRahmen then anzeige else .nein

/-- § 9 Abs 1 (Spielverbot). Eingaben: erwerbsmäßig, Gewinne in Aussicht gestellt, Gewinn oder Verlust überwiegend vom
Zufall abhängig (Tatfrage; „ausschließlich oder überwiegend“ ist hier als ein Merkmal geführt), nur geringe Beträge. -/
structure Spiel where
  erwerbsmaessig : Bool
  gewinnInAussicht : Bool
  zufallUeberwiegend : Bool
  nurGeringeBetraege : Bool
  /-- § 9 Abs 2: typische Warenausspielung im Rahmen von traditionellen Schaustellergeschäften (Tatfrage). -/
  warenausspielungSchaustell : Bool
  deriving Repr

/-- § 9 Abs 1 und Abs 2: verboten, wenn alle Merkmale des Abs 1 erfüllt sind und keine Ausnahme des Abs 2 vorliegt. -/
def spielVerboten (s : Spiel) : Bool :=
  s.erwerbsmaessig && s.gewinnInAussicht && s.zufallUeberwiegend == false && !s.nurGeringeBetraege
    && !s.warenausspielungSchaustell

/-- Strafrahmen nach § 14 Abs 2 in Cent (2.000 Euro). -/
def strafeHoechstensCent : Nat := 200000

/-! ## Annahmen und Lesarten

1. **Wording „ausschließlich oder überwiegend“:** Das Gesetz nennt kein Maß. Das Modell führt den Umstand als eine
   Tatfrage (`zufallUeberwiegend`), ohne eine Schwelle festzulegen.
2. **Wording „nur um geringe Beträge“:** Keine Betragsgrenze im Gesetz; eine Tatfrage (`nurGeringeBetraege`).
3. **Wochen zu sieben Tagen:** Für die Anzeige gilt die Frist von vier Wochen als 28 Tage (`anzeigeRechtzeitig`).
4. **Verschiebung offen:** Die Anzeigefrist wird rückwärts vom Beginn gezählt (`rueckwaerts`). Fällt der rechnerische Tag auf
   einen Nichtwerktag, kann eine Verschiebung bis zum nächsten Werktag nach § 33 Abs 2 AVG gelten; ob das hier gilt, ist offen.
5. **Bezirkshauptmannschaft als Behörde:** Zuständigkeit nach § 11 und § 3 Abs 3 (mehrere Gemeinden) ist nicht modelliert.

## Befunde

* **Umherziehen allein macht keine Bewilligungspflicht:** Eine Schaustellung im Umherziehen braucht die Bewilligung nur,
  wenn zusätzlich mit erheblichen Gefährdungen durch technische Anlagen oder Betriebsmittel zu rechnen ist
  (`bewilligungspflichtig_umherziehend`).
* **Die Vier-Wochen-Anzeige ersetzt die Vorarlberger Bewilligung nur zusammen mit einer fremden Bewilligung:** Ohne eine
  aufrechte Bewilligung eines anderen Bundeslandes, oder wenn die Durchführung nicht im Rahmen dieser Bewilligung bleibt,
  bleibt es bei `nein` (`ersetztDurchFremde`).
* **Das Spielverbot hat Ausnahmen, die das Modell als Eingaben führt (geringe Beträge, Warenausspielung):** Die Ausnahme für geringe Beträge und die für
  typische Warenausspielungen im Schaustellergewerbe (`spiel_verboten`).

## Nicht modelliert

* § 1 Abs 3 (Ausnahme für Bundesrecht, Glücksspiel), § 2 (Veranstalter, Verpflichtungen, Ordnerdienst), § 3 (bewilligungsfreie Veranstaltungen, Untersagung), § 4 (Auskunft).
* § 5 Abs 3 bis 7 (Bewilligungsvoraussetzungen, Auflagen, Befristung, Sicherheitsleistung nach § 6).
* § 7 (Widerruf), § 9 Abs 3 bis 6 (Verordnung über weitere Spiele, die nicht erfasst sind: eine dritte Ausnahme, die das Modell
  nicht führt; Verbot wegen strafbarer Vorgänge nach §§ 188, 218 Abs 2, 281, 282 StGB). Die Ausnahme nach § 9 Abs 3 durch Verordnung ist eine dritte Ausnahme, die das Modell nicht führt.
* § 10 (Überwachung), § 11 (Gemeinde und Bezirkshauptmannschaft), § 12 (Bundespolizei), § 13 (Zwang).
* § 14 Abs 1 im Einzelnen (lit a bis h, weitere Verstöße): nur die Strafhöhe des Abs 2 ist festgehalten.
* § 15 (Übergangsrecht, Lichtspielgesetz): Berechtigungen nach früherem Recht bleiben unberührt; das Modell gilt für die
  Fassungen nach 2017, §§ 9, 10 und 14 Fassung 2007 traten am 1. September 2007 in Kraft.

Keine Rechtsauskunft. Siehe README.
-/

/-- § 5 Abs 2: vier Wochen vor dem 10. Juli 2027 ist der 12. Juni 2027 (ein Samstag): am 12. Juni rechtzeitig; am 13. Juni
(Sonntag) ist die Verschiebung nach § 33 Abs 2 AVG offen. Vor einem Mittwoch, 14. Juli 2027, ist der rechnerische Tag der
16. Juni (Mittwoch, Werktag): eine Anzeige am 17. Juni ist `nein`. -/
theorem anzeige_vier_wochen :
    anzeigeRechtzeitig { jahr := 2027, monat := 7, tag := 10 } { jahr := 2027, monat := 6, tag := 12 } = .ja ∧
    anzeigeRechtzeitig { jahr := 2027, monat := 7, tag := 10 } { jahr := 2027, monat := 6, tag := 13 } = .offen ∧
    anzeigeRechtzeitig { jahr := 2027, monat := 7, tag := 10 } { jahr := 2027, monat := 6, tag := 15 } = .nein ∧
    anzeigeRechtzeitig { jahr := 2027, monat := 7, tag := 14 } { jahr := 2027, monat := 6, tag := 17 } = .nein := by
  decide +kernel

/-- Die fremde Bewilligung ersetzt die Bewilligung nur mit rechtzeitiger Anzeige: eine verspätete Anzeige (17. Juni für
den 14. Juli) hilft nicht, eine rechtzeitige (12. Juni für den 10. Juli) schon; ohne fremde Bewilligung nie. -/
theorem fremde_bewilligung_nur_mit_anzeige :
    ersetztDurchFremde true true (anzeigeRechtzeitig { jahr := 2027, monat := 7, tag := 14 } { jahr := 2027, monat := 6, tag := 17 }) = .nein ∧
    ersetztDurchFremde true true (anzeigeRechtzeitig { jahr := 2027, monat := 7, tag := 10 } { jahr := 2027, monat := 6, tag := 12 }) = .ja ∧
    ersetztDurchFremde false true (anzeigeRechtzeitig { jahr := 2027, monat := 7, tag := 10 } { jahr := 2027, monat := 6, tag := 12 }) = .nein := by
  decide +kernel

/-- Umherziehende Schaustellung mit erheblicher Gefährdung ist bewilligungspflichtig; dieselbe Veranstaltung als
Theatervorführung nicht. -/
theorem bewilligungspflichtig_umherziehend :
    bewilligungspflichtig { umherziehend := true, erheblicheGefaehrdung := true, artAusListe := true, vortragTheaterMusik := false } = true ∧
    bewilligungspflichtig { umherziehend := true, erheblicheGefaehrdung := true, artAusListe := true, vortragTheaterMusik := true } = false := by
  decide +kernel

/-- Ohne Umherziehen (ortsfeste Veranstaltung) oder ohne erhebliche Gefährdung entfällt die Bewilligungspflicht; das
gilt für beide Merkmale einzeln (je ein Gegenbeispiel). -/
theorem bewilligung_braucht_beide :
    bewilligungspflichtig { umherziehend := false, erheblicheGefaehrdung := true, artAusListe := true, vortragTheaterMusik := false } = false ∧
    bewilligungspflichtig { umherziehend := true, erheblicheGefaehrdung := false, artAusListe := true, vortragTheaterMusik := false } = false := by
  decide +kernel

/-- Spielverbot nach § 9 Abs 1: Ein erwerbsmäßiges Glücksspiel mit ausgesetztem Gewinn, bei dem der Zufall nicht überwiegt,
ist verboten; eine typische Warenausspielung im Schaustellergeschäft nicht (§ 9 Abs 2). -/
theorem spiel_verboten_beispiele :
    spielVerboten { erwerbsmaessig := true, gewinnInAussicht := true, zufallUeberwiegend := false, nurGeringeBetraege := false, warenausspielungSchaustell := false } = true ∧
    spielVerboten { erwerbsmaessig := true, gewinnInAussicht := true, zufallUeberwiegend := false, nurGeringeBetraege := false, warenausspielungSchaustell := true } = false := by
  decide +kernel

/-- Das Spielverbot greift nicht, wenn der Zufall überwiegt (Gegenbeispiel), und auch nicht bei nur geringen Beträgen. -/
theorem spiel_erlaubt_bei_geringen_betraegen :
    spielVerboten { erwerbsmaessig := true, gewinnInAussicht := true, zufallUeberwiegend := false, nurGeringeBetraege := true, warenausspielungSchaustell := false } = false ∧
    spielVerboten { erwerbsmaessig := true, gewinnInAussicht := true, zufallUeberwiegend := true, nurGeringeBetraege := false, warenausspielungSchaustell := false } = false := by
  decide +kernel

/-- Der Strafrahmen nach § 14 Abs 2 liegt bei 2.000 Euro. -/
theorem strafe_hoechstens_2000 : strafeHoechstensCent = 200000 := by
  decide +kernel

end AustrianLawLean.VbgVAG.Bewilligung
