import AustrianLawLean.SbgSSchG.Betrieb
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Salzburger Schischulgesetz: Genehmigungsfiktion, Stellvertretung und Erlöschen (§§ 9, 11, 15)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10001085. Dokumentnummern: § 9
`LSB40021501`, § 11 `LSB40021503`, § 15 `LSB40021504` (alle ab 1. 12. 2018); mitgerechnet bzw. verwiesen: § 7
`LSB40019482` (ab 1. 7. 2017), § 15a `LSB40021505` und § 26 `LSB40021509` (ab 1. 12. 2018).

* **§ 9 Abs 2a SSchG:** „Die Schischulbewilligung gilt als erteilt, wenn die Schischulbehörde nicht binnen einer Entscheidungsfrist von drei Monaten den Bescheid erlässt.“
* **§ 11 Abs 3a SSchG:** Die Stellvertretung wegen einer Berufung in Angelegenheiten des Schisports kann bewilligt werden, wenn sie „nicht länger als zwei Monate dauert“; bei öffentlichem Interesse „jedoch nicht länger als eine Wintersaison“.
* **§ 15 Abs 2 SSchG:** Der Fortbetrieb ist „nur bis zum Ablauf der auf den Tod des Bewilligungsinhabers zweitfolgenden vollen Wintersaison zulässig“; die Behörde kann ihn „um höchstens zwei weitere Wintersaisonen verlängern“.
* **§ 15 Abs 3 lit b SSchG:** Die Bewilligung ist zu entziehen, wenn der Inhaber „die Schischulleitern vorgeschriebenen Fortbildungskurse zweimal nicht besucht hat“.
* **§ 15 Abs 4 SSchG:** „Bewilligungsinhaber, die das 65. Lebensjahr vollendet haben, haben der Schischulbehörde jährlich ein amtsärztliches Zeugnis zum Nachweis ihrer gesundheitlichen Eignung vorzulegen.“

## Geltungsbeginn

Die Funktionen geben für einen Tag vor dem 1. Dezember 2018 `none` aus (§ 37 Abs 9); die früheren Fassungen sind nicht
gelesen. Am 1. Dezember 2018 anhängige Verfahren sind nach dem früheren Recht zu Ende zu führen und hier nicht geregelt.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 (Normsuche ‚SchischulG Slbg‘ bei Vwgh, Lvwg und Justiz): zu § 15 Abs 3 nur VwGH 19. 2.
2014, AW 2013/10/0063 (ECLI:AT:VWGH:2014:AW2013100063.A01), über die aufschiebende Wirkung; in der Sache entscheidet er nichts
über die Gründe. Sonst keine Entscheidung zu den hier modellierten Bestimmungen in der geltenden Fassung.

## Befunde

* **Die Fiktion beginnt nach drei Monaten, ihr Tag ist am freien Tag offen (`sbg_fiktion_grenze`):** Endet die Frist an einem
  freien Tag, ist am rechnerischen Tag noch nichts bewilligt und danach bis zum nächsten Werktag `offen`.
* **Der Fortbetrieb nach dem Tod läuft in Saisonen (`sbg_fortbetrieb_grenze`):** Zwei volle Wintersaisonen ohne Weiteres, mit
  Verlängerung höchstens vier; danach nie. Was eine Wintersaison ist, sagt das Gesetz nicht: Die Zahl der abgelaufenen
  ist eine Eingabe.
* **Zwei versäumte Fortbildungskurse genügen (`sbg_entzug_grenze`):** ein versäumter nicht.

## Nicht modelliert

* § 9 Abs 1, 2 (Antrag, Stellungnahmen, Auflagen; Unterlagenalter nicht modelliert), Abs 3
  (Verzeichnis), Abs 2a Satz 3 und 4 (Zustellung ins Ausland).
* § 11 Abs 1 (Grundsatz), Abs 2 (Anforderungen an den Stellvertreter: nur als Eingabe), Abs 4 (Antrag; Fiktion wie § 9 Abs 2a).
* § 15 Abs 2: die sinngemäß anzuwendenden Fortbetriebsregeln der §§ 41 ff der Gewerbeordnung 1994.
* § 15 Abs 3: die Wertungen ‚längerer Zeitraum‘, ‚grob geschädigt‘, ‚wiederholt‘ sind Eingaben; Abs 5 (Stellungnahmen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 11, 15 Salzburger Schischulgesetz (Genehmigungsfiktion, Stellvertretung, Fortbetrieb, Entziehung, ärztliches Zeugnis) | `sbg_fiktion_grenze`, `sbg_fortbetrieb_grenze`, `sbg_entzug_grenze`

namespace AustrianLawLean.SbgSSchG.Erloeschen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.SbgSSchG.Betrieb (bisEndeOffen beruehrtCovid2020)

/-- Beginn der modellierten Fassungen der §§ 9, 11, 15. -/
def inkraft : Datum := ⟨2018, 12, 1⟩

/-- § 9 Abs 2a (ebenso § 10 Abs 5, § 11 Abs 4, § 15a Abs 3): Gilt die Bewilligung am `tag` als erteilt? Nur wenn binnen drei
    Monaten ab `eingang` kein Bescheid erging (`bescheidFehlt`). Bis zum Ende der Frist `nein`, danach `ja`, dazwischen
    am freien Tag `offen`. `none` vor dem 1. 12. 2018 und wenn die Frist den Zeitraum vom 22. März bis 30. April 2020
    berührt (`SbgSSchG.Betrieb.beruehrtCovid2020`). -/
def giltAlsErteilt (eingang tag : Datum) (bescheidFehlt : Bool) : Option Wertung :=
  if Datum.lt eingang inkraft || beruehrtCovid2020 eingang (eingang.plusMonate 3) then none
  else some (und (ofBool bescheidFehlt) (nicht (bisEndeOffen (eingang.plusMonate 3) tag)))

/-- Der Grund, aus dem ein Stellvertreter die Schule führen soll (§ 11 Abs 3, 3a). -/
inductive Grund where
  /-- lit a: weiterer Standort. -/
  | weitererStandort
  /-- lit b: vorübergehende Erkrankung. -/
  | krankheit
  /-- lit c: Stellvertreter nach § 15 Abs 2 (Fortbetrieb). -/
  | fortbetrieb
  /-- Abs 3a: Berufung in Angelegenheiten des Schisports, Dauer in angefangenen Monaten (zwei Monate und ein Tag sind 3); `oeffentlichesInteresse` erlaubt länger. -/
  | berufung (monate : Nat) (oeffentlichesInteresse : Wertung) (laengerAlsSaison : Bool)
  /-- Ein anderer Grund. -/
  | sonstig
  deriving DecidableEq, Repr

/-- Wie die Behörde über die Stellvertretung zu befinden hat. -/
inductive Stellvertretung where
  /-- Sie hat zu bewilligen (§ 11 Abs 3). -/
  | pflicht
  /-- Sie kann bewilligen (Abs 3a). -/
  | ermessen
  /-- Keine Bewilligung nach Abs 3 oder 3a. -/
  | keine
  /-- Offen, ob das öffentliche Interesse besteht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 2, 3, 3a: `geeignet`: Schilehrer mit den Voraussetzungen des § 7 Abs 1, bereit und in der Lage, leitend mitzuwirken.
    `none` vor dem 1. 12. 2018. -/
def stellvertretung (tag : Datum) (geeignet : Bool) (g : Grund) : Option Stellvertretung :=
  if Datum.lt tag inkraft then none
  else some <|
    if !geeignet then .keine
    else match g with
    | .weitererStandort | .krankheit | .fortbetrieb => .pflicht
    | .sonstig => .keine
    | .berufung monate interesse laenger =>
        if laenger then .keine
        else if monate ≤ 2 then .ermessen
        else match interesse with
          | .ja => .ermessen
          | .nein => .keine
          | .offen => .offen

/-- § 15 Abs 2: Ist der Fortbetrieb nach dem Tod zulässig? `volleSaisonen`: seit dem Tod abgelaufene volle Wintersaisonen.
    `erbeBefugt`: Verlassenschaft, Ehegatte oder eingetragener Partner, Kinder, Wahlkinder oder Kinder der Wahlkinder führen weiter.
    `verlaengert`: bewilligte weitere Saisonen (höchstens zwei). `stellvertreter`: Er ist bestellt und erfüllt § 7 Abs 1; fehlt er, ist offen, ob die Bewilligung
    dadurch erlischt (der Text verlangt ihn, nennt aber keine Folge).
    `none` vor dem 1. 12. 2018. -/
def fortbetriebZulaessig (tag : Datum) (erbeBefugt stellvertreter : Bool) (volleSaisonen verlaengert : Nat) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some <|
    und (ofBool (erbeBefugt && decide (volleSaisonen < 2 + min verlaengert 2))) (if stellvertreter then ja else offen)

/-- § 15 Abs 2 letzter Satz: Darf die Behörde verlängern? Bei ordnungsgemäßer Führung, wenn keiner der Berechtigten die
    persönlichen Voraussetzungen trotz zeitgerechten Bemühens erlangen kann (Ermessen, `kann`). -/
def verlaengerungZulaessig (tag : Datum) (ordnungsgemaess unerreichbarTrotzBemuehens : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft then none else some (und ordnungsgemaess unerreichbarTrotzBemuehens)

/-- Die Gründe des § 15 Abs 3 als Tatsachen und Wertungen. -/
structure Verhalten where
  /-- lit a: eine persönliche (§ 7 Abs 1) oder sachliche Voraussetzung (§ 8 Abs 1) ist weggefallen. -/
  voraussetzungFehlt : Wertung
  /-- lit b: Zahl der versäumten Fortbildungskurse für Schulleiter. -/
  versaeumteKurse : Nat
  /-- lit c: längere Zeit nicht persönlich geleitet, ohne Bewilligung vertreten oder Stellvertreter untätig. -/
  nichtPersoenlich : Wertung
  /-- lit d: während einer Wintersaison nicht ausgeübt. -/
  saisonNichtAusgeuebt : Bool
  /-- lit e: festgestellte Mängel nicht fristgerecht behoben. -/
  maengelNichtBehoben : Bool
  /-- lit f: Interessen des Tourismus, Sicherheit oder Schisport grob geschädigt. -/
  grobGeschaedigt : Wertung
  /-- lit g: wiederholter Verstoß gegen das Gesetz. -/
  wiederholterVerstoss : Wertung

/-- § 15 Abs 3: Ist die Bewilligung zu entziehen? `none` vor dem 1. 12. 2018. -/
def entziehen (tag : Datum) (v : Verhalten) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some <|
    oder v.voraussetzungFehlt (oder (ofBool (decide (2 ≤ v.versaeumteKurse))) (oder v.nichtPersoenlich
      (oder (ofBool v.saisonNichtAusgeuebt) (oder (ofBool v.maengelNichtBehoben) (oder v.grobGeschaedigt v.wiederholterVerstoss)))))

/-- § 15 Abs 1 und 2: Erlischt die Bewilligung? Verzicht, Entziehung, oder Tod ohne zulässigen Fortbetrieb. -/
def erlischt (tag : Datum) (verzicht entzogen tod : Bool) (fortbetrieb : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (oder (ofBool (verzicht || entzogen)) (und (ofBool tod) (nicht fortbetrieb)))

/-- § 15 Abs 4 (ebenso § 26 Abs 3): Muss das jährliche ärztliche Zeugnis vorgelegt werden? Ab dem vollendeten 65. Lebensjahr.
    `none` vor dem 1. 12. 2018. -/
def zeugnisPflicht (geburt tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (Datum.vollendetAmAnfang geburt tag 65)

/-! ## Sätze und Beispiele -/

/-- Antrag am 12. Jänner 2026: Die Frist endet am Sonntag, 12. April. Bis dahin ist nichts bewilligt, am Montag `offen`, am
    Dienstag gilt die Bewilligung als erteilt; mit Bescheid nie. -/
theorem sbg_fiktion_grenze :
    giltAlsErteilt ⟨2026, 1, 12⟩ ⟨2026, 4, 12⟩ true = some nein ∧
    giltAlsErteilt ⟨2026, 1, 12⟩ ⟨2026, 4, 13⟩ true = some offen ∧
    giltAlsErteilt ⟨2026, 1, 12⟩ ⟨2026, 4, 14⟩ true = some ja ∧
    giltAlsErteilt ⟨2026, 1, 12⟩ ⟨2026, 4, 14⟩ false = some nein ∧
    giltAlsErteilt ⟨2018, 11, 30⟩ ⟨2019, 4, 1⟩ true = none ∧
    giltAlsErteilt ⟨2019, 12, 22⟩ ⟨2020, 6, 1⟩ true = none ∧ giltAlsErteilt ⟨2020, 5, 1⟩ ⟨2020, 8, 3⟩ true = some offen ∧ giltAlsErteilt ⟨2020, 5, 1⟩ ⟨2020, 8, 4⟩ true = some ja := by
  decide +kernel

/-- Fortbetrieb: ein oder zwei Saisonen sind noch erfasst (0 und 1 abgelaufen), die dritte nur mit Verlängerung; mehr als zwei
    weitere gibt es nicht; ohne Stellvertreter offen. -/
theorem sbg_fortbetrieb_grenze :
    fortbetriebZulaessig ⟨2026, 1, 1⟩ true true 1 0 = some ja ∧
    fortbetriebZulaessig ⟨2026, 1, 1⟩ true true 2 0 = some nein ∧
    fortbetriebZulaessig ⟨2026, 1, 1⟩ true true 2 1 = some ja ∧
    fortbetriebZulaessig ⟨2026, 1, 1⟩ true true 3 2 = some ja ∧
    fortbetriebZulaessig ⟨2026, 1, 1⟩ true true 4 2 = some nein ∧
    fortbetriebZulaessig ⟨2026, 1, 1⟩ true true 4 5 = some nein ∧
    fortbetriebZulaessig ⟨2026, 1, 1⟩ true false 0 0 = some offen ∧
    fortbetriebZulaessig ⟨2026, 1, 1⟩ false true 0 0 = some nein := by
  decide

/-- Ein versäumter Kurs entzieht nicht, zwei schon; ein offenes ‚wiederholt‘ lässt das Ergebnis offen. -/
theorem sbg_entzug_grenze :
    let v : Verhalten := ⟨nein, 1, nein, false, false, nein, nein⟩
    entziehen ⟨2026, 1, 1⟩ v = some nein ∧
    entziehen ⟨2026, 1, 1⟩ { v with versaeumteKurse := 2 } = some ja ∧
    entziehen ⟨2026, 1, 1⟩ { v with wiederholterVerstoss := offen } = some offen ∧
    entziehen ⟨2026, 1, 1⟩ { v with saisonNichtAusgeuebt := true, wiederholterVerstoss := offen } = some ja ∧
    entziehen ⟨2026, 1, 1⟩ { v with maengelNichtBehoben := true } = some ja ∧
    entziehen ⟨2026, 1, 1⟩ { v with voraussetzungFehlt := ja } = some ja := by
  decide

/-- Zeugnispflicht ab dem 65. Geburtstag. -/
theorem sbg_zeugnis_grenze :
    zeugnisPflicht ⟨1961, 5, 4⟩ ⟨2026, 5, 3⟩ = some false ∧ zeugnisPflicht ⟨1961, 5, 4⟩ ⟨2026, 5, 4⟩ = some true := by
  decide +kernel

/-- Stellvertretung: Krankheit verpflichtet, eine Berufung bis zwei Monate liegt im Ermessen, länger nur mit öffentlichem
    Interesse und höchstens eine Saison. -/
theorem sbg_stellvertretung_beispiele :
    stellvertretung ⟨2026, 1, 1⟩ true .krankheit = some .pflicht ∧
    stellvertretung ⟨2026, 1, 1⟩ false .krankheit = some .keine ∧
    stellvertretung ⟨2026, 1, 1⟩ true (.berufung 2 nein false) = some .ermessen ∧
    stellvertretung ⟨2026, 1, 1⟩ true (.berufung 3 nein false) = some .keine ∧
    stellvertretung ⟨2026, 1, 1⟩ true (.berufung 3 ja false) = some .ermessen ∧
    stellvertretung ⟨2026, 1, 1⟩ true (.berufung 3 offen false) = some .offen ∧
    stellvertretung ⟨2026, 1, 1⟩ true (.berufung 1 ja true) = some .keine ∧
    stellvertretung ⟨2026, 1, 1⟩ true .sonstig = some .keine := by
  decide

/-- § 15 Abs 1: Verzicht und Entziehung lassen erlöschen; der Tod nur ohne Fortbetrieb. -/
example :
    erlischt ⟨2026, 1, 1⟩ true false false nein = some ja ∧ erlischt ⟨2026, 1, 1⟩ false true false ja = some ja ∧
    erlischt ⟨2026, 1, 1⟩ false false true nein = some ja ∧ erlischt ⟨2026, 1, 1⟩ false false true ja = some nein ∧
    erlischt ⟨2026, 1, 1⟩ false false false nein = some nein ∧ erlischt ⟨2018, 11, 30⟩ true false false nein = none := by
  decide

/-- § 15 Abs 2: Verlängerung nur bei ordnungsgemäßer Führung und vergeblichem Bemühen. -/
example :
    verlaengerungZulaessig ⟨2026, 1, 1⟩ ja ja = some ja ∧ verlaengerungZulaessig ⟨2026, 1, 1⟩ nein offen = some nein ∧
    verlaengerungZulaessig ⟨2026, 1, 1⟩ ja offen = some offen ∧ verlaengerungZulaessig ⟨2018, 11, 30⟩ ja ja = none := by
  decide

end AustrianLawLean.SbgSSchG.Erloeschen
