import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Veranstaltungsgesetz: Bewilligung im Umherziehen, Anzeige, Spielverbot, Strafrahmen (§§ 5, 9, 14)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000253, Dokumentnummer LVB40003472 (Kopf); Kurztitel
„Veranstaltungsgesetz“, Kundmachung „LGBl.Nr. 1/1989“, zuletzt geändert durch LGBl. Nr. 4/2022 (Kopf); Stand der
Paragraphen, gelesen am 23. Dezember 2026. Dokumentnummern der geltenden Fassung je Paragraph: § 5 LVB40032984 (Fassung
LGBl. Nr. 38/2002 und 78/2017), § 9 LVB40042238 (Fassung LGBl. Nr. 4/2022), § 14 LVB40032986 (Fassung LGBl. Nr. 78/2017),
§ 15 LVB40032987, § 16 LVB40042239. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 5 Abs 1: „Zirkusveranstaltungen, Lichtspielvorführungen, Schaustellungen, Darbietungen und Belustigungen bedürfen einer
Bewilligung der Bezirkshauptmannschaft, wenn sie im Umherziehen abgehalten werden und wenn dabei mit erheblichen
Gefährdungen von Besuchern oder Sachen durch technische Anlagen oder Betriebsmittel zu rechnen ist. Vortrags-,
Theater- und Musikveranstaltungen bedürfen keiner Bewilligung.“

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

## Geltungsbeginn

Das Gesetz (LGBl. Nr. 1/1989) ist in den am 23. Dezember 2026 geltenden Fassungen modelliert: §§ 5 und 14 in Kraft seit
1. Jänner 2018 (LGBl. Nr. 78/2017), § 9 seit 1. Juli 2022 (LGBl. Nr. 4/2022; § 16 ordnet das Inkrafttreten an). Die Funktionen geben für
frühere Tage `none` bzw. `offen`, weil der frühere Wortlaut nicht gelesen ist. § 15 Abs 1: „Nach bisherigen
Rechtsvorschriften erworbene Berechtigungen zur Abhaltung von Veranstaltungen werden durch dieses Gesetz nicht berührt.“ § 15 Abs 5:
Nach dem Lichtspielgesetz erteilte Bewilligungen für Lichtspielvorführungen im Umherziehen gelten als Bewilligungen nach diesem
Gesetz (beides nicht modelliert).

## Rechtsprechung

Gesucht am 23. Dezember 2026 im RIS (LVwG, Suchwort ‚Veranstaltungsgesetz‘, Vorarlberg: 3 Treffer, nach den Kurzangaben zum
Wettengesetz, zur Vergnügungssteuer und zum Betriebsanlagenrecht; Texte nicht gelesen). Gelesen ist der Rechtssatz VwGH 12. 9. 2017,
Ra 2016/02/0181, ECLI:AT:VWGH:2017:RA2016020181.L01 (eine auf die StVO gestützte Auflage ist nicht nach § 14 Abs 1 lit b des
Gesetzes strafbar): keine der hier modellierten Regeln. Weitere VwGH-Treffer sind nicht gelesen, beim VfGH ist nicht abgefragt.

## Annahmen und Lesarten

1. **Wertungen:** „erhebliche Gefährdungen“ (§ 5 Abs 1), „im Rahmen“ der fremden Bewilligung (§ 5 Abs 2), „ausschließlich oder überwiegend
   vom Zufall“, „geringe Beträge“ und die „typische“ Warenausspielung (§ 9) haben im Gesetz kein Maß. Der Aufrufer entscheidet sie
   (`Wertung`); bleibt eine offen, kann auch die Antwort offen sein.
2. **Rückwärtsfrist (§ 5 Abs 2):** „vier Wochen vorab“ sind 28 Tage vor dem Beginn. Die Anzeige geht an eine Verwaltungsbehörde. Fällt
   dieser Tag auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist zwischen ihm und dem letzten nicht freien Tag davor
   `offen` (`Grundlagen.Fristende.Fristfunktion.rueckwaertsBehoerde`): § 33 Abs 2 AVG verschiebt ein Fristende auf den nächsten Tag, und
   ob er auf eine zurückberechnete Frist spiegelbildlich anzuwenden ist, sagt der Text nicht. Gegenlesart: § 33 Abs 2 AVG gilt nur für
   verfahrensrechtliche Fristen (VwGH 95/18/0786); ist die Anzeigefrist materiellrechtlich, stünde etwa ein Samstag als letzter Tag fest.

## Befunde

Keine Befunde über den Wortlaut hinaus.

## Nicht modelliert

* § 1 (Geltungsbereich, Ausnahmen wie Glücksspielwesen), § 4 (Auskunft); §§ 3 und 4 gelten nach § 5 Abs 2 auch bei fremder
  Bewilligung.
* §§ 2, 3, 7, 10 Abs 4 und 5 und 14 Abs 1 lit i und Abs 4 stehen, soweit modelliert, in `VbgVAG.Pflichten`.
* § 15 (Übergang: frühere Berechtigungen, Lichtspielbewilligungen).
* § 5 Abs 3 bis 8 (Voraussetzungen, Auflagen, Befristung, Zuständigkeit), § 6 (Sicherheitsleistung).
* § 9 Abs 4 bis 6 (Verbot wegen strafbarer Vorgänge). Der Inhalt einer Verordnung nach § 9 Abs 3 ist eine Eingabe.
* §§ 11 bis 13 (Behörden, Mitwirkung, Zwangsgewalt); § 14 Abs 1 im Übrigen und Abs 3; Verjährung (§ 31 VStG) und Tilgung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 9, 14 Vorarlberger Veranstaltungsgesetz | `ersetzt_nur_mit_allem`, `anzeige_vier_wochen`, `spiel_verboten_beispiele`

namespace AustrianLawLean.VbgVAG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Ein Vorhaben mit den Tatsachen, nach denen § 5 Abs 1 fragt. -/
structure Vorhaben where
  /-- Im Umherziehen abgehalten. -/
  umherziehend : Bool
  /-- Mit erheblichen Gefährdungen durch technische Anlagen oder Betriebsmittel ist zu rechnen. -/
  erheblicheGefaehrdung : Wertung
  /-- Zirkusveranstaltung, Lichtspielvorführung, Schaustellung, Darbietung oder Belustigung. -/
  artAusListe : Bool
  /-- Vortrags-, Theater- oder Musikveranstaltung (§ 5 Abs 1 Satz 2). -/
  vortragTheaterMusik : Bool
  deriving Repr

/-- Inkrafttreten der modellierten Fassung der §§ 5 und 14 (LGBl. Nr. 78/2017). -/
def fassungBewilligung : Datum := { jahr := 2018, monat := 1, tag := 1 }

/-- Inkrafttreten der modellierten Fassung des § 9 (LGBl. Nr. 4/2022). -/
def fassungSpiele : Datum := { jahr := 2022, monat := 7, tag := 1 }

/-- § 5 Abs 1: Bewilligungspflicht am Tag der Veranstaltung. Vorausgesetzt ist, dass das Gesetz gilt (nicht bei den Veranstaltungen des
§ 1 Abs 3, etwa Glücksspiel und Spielapparate) und keine frühere Berechtigung wirkt (§ 15 Abs 1 und 5). -/
def bewilligungspflichtig (stichtag : Datum) (v : Vorhaben) : Option Wertung :=
  if Datum.le fassungBewilligung stichtag then
    some (if v.umherziehend && v.artAusListe && !v.vortragTheaterMusik then v.erheblicheGefaehrdung else .nein)
  else none

/-- § 5 Abs 2: Ist die Anzeige, die am Tag `eingelangt` bei der Bezirkshauptmannschaft ist, für den `beginn` rechtzeitig
(Annahme 2)? `offen` auch, wenn der rechnerische letzte Tag vor der modellierten Fassung liegt. -/
def anzeigeRechtzeitig (beginn eingelangt : Datum) : Wertung :=
  if decide (2000 ≤ beginn.jahr) && decide (2000 ≤ eingelangt.jahr) && Datum.le fassungBewilligung beginn
      && decide (fassungBewilligung.toTag ≤ beginn.toTag - 28) then
    (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - 28)).rechtzeitig eingelangt.toTag
  else .offen

/-- § 5 Abs 2: Braucht es wegen einer aufrechten Bewilligung eines anderen Bundeslandes keine Vorarlberger Bewilligung?
Voraussetzungen: diese Bewilligung, sie ist der Anzeige angeschlossen, die Anzeige ist rechtzeitig, die Durchführung bleibt im
Rahmen der Bewilligung. Vorausgesetzt ist eine Veranstaltung im Sinne des § 5 Abs 1. -/
def ersetztDurchFremde (fremdeBewilligung angeschlossen : Bool) (imRahmen : Wertung) (beginn eingelangt : Datum) : Wertung :=
  if !Datum.le fassungBewilligung beginn then .offen
  else if fremdeBewilligung && angeschlossen then Wertung.und imRahmen (anzeigeRechtzeitig beginn eingelangt) else .nein

/-- Die Tatsachen, nach denen § 9 Abs 1 bis 3 fragt. -/
structure Spiel where
  /-- Erwerbsmäßige Veranstaltung des Spiels. -/
  erwerbsmaessig : Bool
  /-- Vermögenswerte Gewinne werden ausgefolgt oder in Aussicht gestellt. -/
  vermoegenswerterGewinn : Bool
  /-- Gewinn oder Verlust hängen ausschließlich oder überwiegend vom Zufall ab. -/
  zufallUeberwiegend : Wertung
  nurGeringeBetraege : Wertung
  /-- § 9 Abs 2: typische Warenausspielung im Rahmen traditioneller Schaustellergeschäfte oder diesen ähnlicher Spiele. -/
  warenausspielung : Wertung
  /-- § 9 Abs 3: durch Verordnung der Landesregierung vom Verbot ausgenommen. -/
  durchVerordnungAusgenommen : Bool
  deriving Repr

/-- § 9 Abs 1 bis 3: verboten nach Abs 1. `nein` heißt nur: nicht nach Abs 1; für Glücksspiel und Spielapparate gilt anderes Recht
(§ 1 Abs 3). -/
def spielVerboten (stichtag : Datum) (s : Spiel) : Option Wertung :=
  if Datum.le fassungSpiele stichtag then
    some (if s.erwerbsmaessig && s.vermoegenswerterGewinn && !s.durchVerordnungAusgenommen then
      Wertung.nicht (Wertung.oder s.zufallUeberwiegend (Wertung.oder s.nurGeringeBetraege s.warenausspielung))
    else .nein)
  else none

/-- § 14 Abs 2: Höchststrafe in Cent am Tag der Tat. -/
def hoechststrafeCent (tattag : Datum) : Option Nat :=
  if Datum.le fassungBewilligung tattag then some 200000 else none

/-- § 5 Abs 1, ausgewiesen (entfaltet nur die Definition): ohne Umherziehen keine Bewilligungspflicht nach dieser Bestimmung. -/
theorem ortsfest_nie_bewilligungspflichtig (d : Datum) (v : Vorhaben) (hd : Datum.le fassungBewilligung d = true)
    (h : v.umherziehend = false) : bewilligungspflichtig d v = some .nein := by
  simp [bewilligungspflichtig, hd, h]

/-- Der Tag der Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 7, tag := 10 }

/-- Ein Fahrgeschäft im Umherziehen mit erheblicher Gefährdung. -/
def beispielSchaustellung : Vorhaben :=
  { umherziehend := true, erheblicheGefaehrdung := .ja, artAusListe := true, vortragTheaterMusik := false }

/-- Dasselbe Geschäft ortsfest: keine Bewilligung nach § 5 Abs 1. -/
example : bewilligungspflichtig beispielTag { beispielSchaustellung with umherziehend := false } = some .nein :=
  ortsfest_nie_bewilligungspflichtig _ _ (by decide) rfl

/-- § 5 Abs 1 an Beispielen: die Schaustellung, die Ausnahme für Theater und der Tag vor der Fassung. -/
theorem bewilligungspflichtig_beispiele :
    bewilligungspflichtig beispielTag beispielSchaustellung = some .ja ∧
    bewilligungspflichtig beispielTag { beispielSchaustellung with vortragTheaterMusik := true } = some .nein ∧
    bewilligungspflichtig beispielTag { beispielSchaustellung with artAusListe := false } = some .nein ∧
    bewilligungspflichtig beispielTag { beispielSchaustellung with erheblicheGefaehrdung := .nein } = some .nein ∧
    bewilligungspflichtig beispielTag { beispielSchaustellung with erheblicheGefaehrdung := .offen } = some .offen ∧
    bewilligungspflichtig { jahr := 2017, monat := 12, tag := 31 } beispielSchaustellung = none := by
  decide +kernel

/-- § 5 Abs 2: Vier Wochen vor dem 10. Juli 2027 ist der 12. Juni, ein Samstag: bis Freitag, 11. Juni, rechtzeitig, am Samstag offen.
Vor dem 11. Juli ist es der Sonntag, 13. Juni: auch er und der Samstag davor sind offen. -/
theorem anzeige_vier_wochen :
    anzeigeRechtzeitig beispielTag { jahr := 2027, monat := 6, tag := 11 } = .ja ∧
    anzeigeRechtzeitig beispielTag { jahr := 2027, monat := 6, tag := 12 } = .offen ∧
    anzeigeRechtzeitig beispielTag { jahr := 2027, monat := 6, tag := 13 } = .nein ∧
    anzeigeRechtzeitig { jahr := 2027, monat := 7, tag := 11 } { jahr := 2027, monat := 6, tag := 12 } = .offen ∧
    anzeigeRechtzeitig { jahr := 2027, monat := 7, tag := 11 } { jahr := 2027, monat := 6, tag := 13 } = .offen ∧
    anzeigeRechtzeitig { jahr := 2018, monat := 1, tag := 20 } { jahr := 2017, monat := 12, tag := 1 } = .offen := by
  decide +kernel

/-- § 5 Abs 2: Steht die Ersetzung fest, dann liegen eine fremde Bewilligung, ihr Anschluss, die Durchführung in ihrem Rahmen und
eine rechtzeitige Anzeige vor. -/
theorem ersetzt_nur_mit_allem (f a : Bool) (r : Wertung) (beginn eingelangt : Datum)
    (h : ersetztDurchFremde f a r beginn eingelangt = .ja) :
    f = true ∧ a = true ∧ r = .ja ∧ anzeigeRechtzeitig beginn eingelangt = .ja := by
  unfold ersetztDurchFremde at h
  split at h
  · cases h
  · split at h
    · rename_i hc
      simp only [Bool.and_eq_true] at hc
      cases r <;> cases hz : anzeigeRechtzeitig beginn eingelangt <;> simp_all [Wertung.und]
    · cases h

/-- Beispiele zu § 5 Abs 2. -/
theorem fremde_bewilligung_nur_mit_anzeige :
    ersetztDurchFremde true true .ja beispielTag { jahr := 2027, monat := 6, tag := 11 } = .ja ∧
    ersetztDurchFremde true true .ja beispielTag { jahr := 2027, monat := 6, tag := 12 } = .offen ∧
    ersetztDurchFremde true true .ja beispielTag { jahr := 2027, monat := 6, tag := 13 } = .nein ∧
    ersetztDurchFremde true false .ja beispielTag { jahr := 2027, monat := 6, tag := 11 } = .nein ∧
    ersetztDurchFremde false true .ja beispielTag { jahr := 2027, monat := 6, tag := 11 } = .nein ∧
    ersetztDurchFremde true true .nein beispielTag { jahr := 2027, monat := 6, tag := 11 } = .nein ∧
    ersetztDurchFremde true true .offen beispielTag { jahr := 2027, monat := 6, tag := 11 } = .offen ∧
    ersetztDurchFremde false true .ja { jahr := 2017, monat := 7, tag := 10 } { jahr := 2017, monat := 6, tag := 1 } = .offen := by
  decide +kernel

/-- Ein erwerbsmäßiges Geschicklichkeitsspiel um mehr als geringe Beträge. -/
def beispielSpiel : Spiel :=
  { erwerbsmaessig := true, vermoegenswerterGewinn := true, zufallUeberwiegend := .nein, nurGeringeBetraege := .nein,
    warenausspielung := .nein, durchVerordnungAusgenommen := false }

/-- § 9 an Beispielen: verboten; nicht nach Abs 1 verboten bei überwiegendem Zufall, geringen Beträgen, Warenausspielung oder
Verordnung; vor dem 1. Juli 2022 keine Antwort. -/
theorem spiel_verboten_beispiele :
    spielVerboten beispielTag beispielSpiel = some .ja ∧
    spielVerboten beispielTag { beispielSpiel with erwerbsmaessig := false } = some .nein ∧
    spielVerboten beispielTag { beispielSpiel with vermoegenswerterGewinn := false } = some .nein ∧
    spielVerboten beispielTag { beispielSpiel with zufallUeberwiegend := .ja } = some .nein ∧
    spielVerboten beispielTag { beispielSpiel with nurGeringeBetraege := .ja } = some .nein ∧
    spielVerboten beispielTag { beispielSpiel with nurGeringeBetraege := .offen } = some .offen ∧
    spielVerboten beispielTag { beispielSpiel with warenausspielung := .ja } = some .nein ∧
    spielVerboten beispielTag { beispielSpiel with durchVerordnungAusgenommen := true } = some .nein ∧
    spielVerboten { jahr := 2022, monat := 6, tag := 30 } beispielSpiel = none := by
  decide +kernel

/-- Die ersten Tage der modellierten Fassungen: Liegt der rechnerisch letzte Tag der Anzeige am 1. Jänner 2018, rechnet das Modell, einen
Tag früher nicht; § 9 gilt ab dem 1. Juli 2022, die §§ 5 und 14 ab dem 1. Jänner 2018. -/
theorem fassungsgrenzen :
    anzeigeRechtzeitig { jahr := 2018, monat := 1, tag := 29 } { jahr := 2017, monat := 12, tag := 1 } = .ja ∧
    anzeigeRechtzeitig { jahr := 2018, monat := 1, tag := 28 } { jahr := 2017, monat := 12, tag := 1 } = .offen ∧
    bewilligungspflichtig { jahr := 2018, monat := 1, tag := 1 } beispielSchaustellung = some .ja ∧
    spielVerboten { jahr := 2022, monat := 7, tag := 1 } beispielSpiel = some .ja ∧
    hoechststrafeCent { jahr := 2018, monat := 1, tag := 1 } = some 200000 := by
  decide +kernel

/-- § 14 Abs 2: 2.000 Euro, ab 1. Jänner 2018. -/
theorem strafe_hoechstens_2000 :
    hoechststrafeCent beispielTag = some 200000 ∧ hoechststrafeCent { jahr := 2017, monat := 12, tag := 31 } = none := by
  decide +kernel

end AustrianLawLean.VbgVAG.Bewilligung
