import AustrianLawLean.SbgVAG.Anmeldung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Veranstaltungsgesetz 2026: Untersagung, Überwachung, Spielapparate und Strafen (§§ 15, 16, 25 bis 27, 30)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20001596, gelesen am 25. Dezember 2026: § 15 (`LSB40030559`), § 16
(`LSB40030560`), § 25 (`LSB40030569`), § 26 (`LSB40030570`), § 27 (`LSB40030571`), § 30 (`LSB40030574`). CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 15 Abs 1: Die Abhaltung ist zu untersagen, wenn (lit a) „die Veranstaltung einer Bewilligung (§ 4 Abs 1) oder fristgerechten
Anmeldung samt Bescheinigung (§ 13) bedarf“; (lit b) „die Veranstaltung verboten ist (§ 22)“; (lit c) „Tatsachen vorliegen, die
die Annahme rechtfertigen, dass durch die Veranstaltung die öffentliche Ruhe, Ordnung und Sicherheit oder die öffentliche
Sittlichkeit gefährdet werden würde und dies auch durch die Vorschreibung von Auflagen gemäß § 14 Abs 3 nicht hintangehalten
werden kann“; (lit d) die Stätte nicht geeignet erscheint.

§ 15 Abs 3: „Die Erstaufführung eines Films, einer Revue oder eines Varietés darf nicht gemäß Abs 1 lit a oder c untersagt
werden.“

§ 26 Abs 1: „Stellt sich bei Beginn einer Veranstaltung heraus, dass sie ohne die erforderliche Bewilligung (§ 4 Abs 1 bzw § 6
Abs 5) oder Anmeldung (§ 13) abgehalten wird, kann die mit der Überwachung betraute Behörde die sofortige Beendigung der
Veranstaltung anordnen. Sie hat eine solche Beendigung anzuordnen, wenn eine Veranstaltung trotz ihrer Untersagung (§§ 15 und 16
oder eines Verbotes gemäß § 22 oder ohne die erforderliche Genehmigung der Veranstaltungsstätte (§ 17 Abs 1 bis 3) abgehalten
wird.“

§ 26 Abs 3 (Satz 2): „Die Gründe für die Beendigung bzw Untersagung sind der veranstaltenden Person binnen zwei Wochen
schriftlich mitzuteilen.“

§ 27 Abs 2 (Satz 2 und 3): „Die Kundmachung hat die Aufforderung an den Eigentümer bzw die Eigentümerin zu enthalten, sich
innerhalb eines Monats bei der Behörde zu melden und sein bzw ihr Eigentum an den entfernten Spielapparaten nachzuweisen. Meldet
sich der Eigentümer bzw die Eigentümerin innerhalb dieser Frist nicht, verfallen die Spielapparate samt ihrem Inhalt zugunsten
des Landes.“

§ 30 Abs 2: „Verwaltungsübertretungen nach Abs 1 lit a bis e, g bis i und k bis o sind mit Geldstrafe bis zu 3.700 €,
Übertretungen nach Abs 1 lit f und j mit Geldstrafe von 1.500 € bis 22.000 € zu bestrafen. In den Fällen des Abs 1 lit f und j
kann anstelle einer Geldstrafe auch eine Freiheitsstrafe bis zu sechs Wochen, bei erschwerenden Umständen Geld- und
Freiheitsstrafe auch nebeneinander verhängt werden.“

## Geltungsbeginn

Das Gesetz gilt seit 1. Mai 2026 (§ 33 Abs 1). Die Funktionen mit einem Tag als Eingabe geben für Tage davor `none`
(`strafbarNachC` hat keinen Tag und setzt die Geltung voraus).

## Rechtsprechung

Am 25. Dezember 2026 im RIS gesucht (VwGH, LVwG, VfGH; ‚Salzburger Veranstaltungsgesetz‘ mit ‚Spielapparate‘, ‚Veranstaltungsstätte‘
und ‚Zuverlässigkeit‘): keine Rechtssätze.

## Annahmen und Lesarten

1. **§ 15 Abs 1 lit a:** Der Wortlaut lautet nur „bedarf“, nicht ‚bedarf und nicht hat‘. Wörtlich wäre jede anmeldepflichtige
   Veranstaltung zu untersagen. Das Modell liest den Grund als Fehlen der erforderlichen Bewilligung oder Anmeldung samt
   Bescheinigung (**Lesart**, nach dem Zweck; so auch § 26 Abs 1: „ohne die erforderliche Bewilligung … oder Anmeldung“).
2. **Verbote (§ 26 Abs 1 Satz 2):** Ein Ausdruck „(§§ 15 und 16“ bleibt im RIS ohne schließende Klammer; das Modell liest die
   drei Gründe Untersagung, Verbot nach § 22 und fehlende Genehmigung der Stätte.
3. **§ 26 Abs 1:** Die Pflicht zur Beendigung geht der Befugnis vor, wenn beide Fälle vorliegen.
4. **Fristen:** Die zwei Wochen (§ 26 Abs 3) und der Monat (§ 27 Abs 2) enden nach § 33 Abs 2 AVG am nächsten Werktag, wenn sie
   auf einen freien Tag fallen (**Lesart**: Verfahrensfristen). Der Monat läuft ab dem Tag des Anschlags (**Lesart**).
5. **§ 27 Abs 2:** Die Aufforderung verlangt Meldung und Eigentumsnachweis, der Verfall knüpft an „meldet sich nicht“. Eine
   rechtzeitige Meldung ohne Nachweis ist daher `offen`.
6. **§ 30 Abs 1:** Die Frage, ob eine Tat den Tatbestand erfüllt, ist Sache des Aufrufers; das Modell ordnet jedem Buchstaben
   seinen Strafrahmen zu.

## Befunde

* Eine Veranstaltung, die wegen eines Verbots (§ 15 Abs 1 lit b) oder mangels Bewilligung oder Anmeldung (lit a) untersagt wurde,
  ist nicht nach § 30 Abs 1 lit c strafbar: Diese nennt nur die Untersagungen nach § 15 Abs 1 lit c oder d und nach § 16
  (`untersagt_abhalten`, ausgewiesen). Die Tat kann nach lit a, b, i, j oder k strafbar sein.

## Nicht modelliert

* § 15 Abs 2 (Verständigungen), § 16 Satz 1 bis 3 (Vorlage zur Vidierung, Auflagen); die Zuständigkeit für die Untersagung.
* § 25 Abs 1 und 3 bis 7 (Verantwortlichkeit, Zutritt, Überprüfung, Gebühren), § 26 Abs 2 und 4, § 27 Abs 1 (Verdacht) und Abs 3
  im Einzelnen, § 28 (Sitzplätze), § 29 (Bundespolizei).
* § 26 Abs 3 Satz 1 (sofortige Beendigung oder Untersagung zur Gefahrenabwehr); § 30 Abs 3 (Verfall der Spielapparate).
* Die Verjährung (§ 31 VStG), die Kumulation (§ 22 VStG), die Strafbemessung (§ 19 VStG), die außerordentliche Milderung
  (§ 20 VStG) und die Voraussetzungen der Freiheitsstrafe (§ 11 VStG): Die Funktion `rahmen` nennt nur den Rahmen dieses Gesetzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16, 25 bis 27 und 30 Salzburger Veranstaltungsgesetz 2026 | `erstauffuehrung_nur_lit_b_und_d`, `sbgvag_strafrahmen_faelle`

namespace AustrianLawLean.SbgVAG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.SbgVAG.Anmeldung (geltungsbeginn geldstrafeCent)

/-- Die Umstände einer beabsichtigten Veranstaltung nach § 15 Abs 1. -/
structure Vorhaben where
  /-- lit a: die erforderliche Bewilligung oder fristgerechte Anmeldung samt Bescheinigung fehlt. -/
  bewilligungOderAnmeldungFehlt : Wertung
  /-- lit b: verboten nach § 22. -/
  verboten : Wertung
  /-- lit c: Tatsachen rechtfertigen die Annahme einer Gefährdung. -/
  gefaehrdung : Wertung
  /-- lit c: durch Auflagen abwendbar. -/
  durchAuflagenAbwendbar : Wertung
  /-- lit d: Stätte nicht geeignet (fehlende Genehmigung oder Gefährdung im Freien). -/
  staetteUngeeignet : Wertung
  /-- Erstaufführung eines Films, einer Revue oder eines Varietés. -/
  erstauffuehrung : Bool
  deriving Repr

/-- § 15 Abs 1 und 3: Ist die Veranstaltung zu untersagen? `.nein` heißt nur: nicht nach § 15. -/
def untersagen (tag : Datum) (v : Vorhaben) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    some (
      let c := Wertung.und v.gefaehrdung (Wertung.nicht v.durchAuflagenAbwendbar)
      let aOderC := if v.erstauffuehrung then .nein else Wertung.oder v.bewilligungOderAnmeldungFehlt c
      Wertung.oder aOderC (Wertung.oder v.verboten v.staetteUngeeignet))
  else none

/-- § 16 Satz 4: Die Vidierung ist zu verweigern und die Veranstaltung im Umherziehen zu untersagen, wenn Tatsachen die Annahme
einer Gefährdung rechtfertigen, die auch durch Auflagen nicht hintangehalten werden kann. `.nein` heißt nur: nicht nach Satz 4;
nach § 17 Abs 6 Satz 2 kann bei der Vidierung auch untersagt werden, wenn der Veranstaltungsort gänzlich ungeeignet erscheint. -/
def vidierungVerweigern (tag : Datum) (gefaehrdung durchAuflagenAbwendbar : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginn tag then some (Wertung.und gefaehrdung (Wertung.nicht durchAuflagenAbwendbar)) else none

/-- Die Behörde der Überwachung (§ 25 Abs 2). -/
inductive Aufsicht where
  | buergermeister
  | bezirksverwaltungsbehoerde
  /-- Landespolizeidirektion, aber nicht für betriebstechnische, bau- und feuerpolizeiliche Belange. -/
  | landespolizeidirektion
  | offen
  deriving DecidableEq, Repr

/-- § 25 Abs 2: `klein` (anmeldepflichtige Kleinveranstaltung, auch im Umherziehen), `lpdGebiet` (Gebiet, in dem die
Landespolizeidirektion Sicherheitsbehörde erster Instanz ist), `technisch` (betriebstechnischer, bau- oder feuerpolizeilicher Belang).
Bei einer Kleinveranstaltung im Gebiet der Landespolizeidirektion nennen lit a und lit c beide eine Behörde, ohne einen
Vorrang anzuordnen: `offen`. Bei betriebstechnischen, bau- und feuerpolizeilichen Belangen scheidet lit c aus. -/
def aufsicht (tag : Datum) (klein lpdGebiet technisch : Bool) : Option Aufsicht :=
  if Datum.le geltungsbeginn tag then
    some (if klein && lpdGebiet && !technisch then .offen
      else if klein then .buergermeister
      else if lpdGebiet && !technisch then .landespolizeidirektion else .bezirksverwaltungsbehoerde)
  else none

/-- Anordnung der Beendigung nach § 26 Abs 1. -/
inductive Beendigung where
  | muss
  | kann
  /-- § 26 Abs 1 ordnet nichts an (nicht: die Veranstaltung ist erlaubt). -/
  | nichtNachAbs1
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 1: `ohneBewilligungOderAnmeldung` (Satz 1), `trotzUntersagungOderVerbot` und `ohneStaettengenehmigung` (Satz 2). -/
def beendigung (tag : Datum) (ohneBewilligungOderAnmeldung trotzUntersagungOderVerbot ohneStaettengenehmigung : Wertung) :
    Option Beendigung :=
  if Datum.le geltungsbeginn tag then
    some (match Wertung.oder trotzUntersagungOderVerbot ohneStaettengenehmigung with
      | .ja => .muss
      | .offen => .offen
      | .nein => match ohneBewilligungOderAnmeldung with
        | .ja => .kann
        | .offen => .offen
        | .nein => .nichtNachAbs1)
  else none

/-- § 26 Abs 3 Satz 2: letzter Tag für die schriftliche Mitteilung der Gründe. Die Frist gilt für die sofortige Beendigung oder
Untersagung zur Gefahrenabwehr nach Abs 3 Satz 1, nicht für die Beendigung nach § 26 Abs 1. -/
def gruendeBis (beendet : Datum) : Option Datum :=
  if Datum.le geltungsbeginn beendet then some (fristendeAvg33 (Datum.plusTage beendet 14)) else none

/-- § 27 Abs 2: letzter Tag, an dem sich die Eigentümerin oder der Eigentümer melden kann. -/
def meldefristBis (anschlag : Datum) : Option Datum :=
  if Datum.le geltungsbeginn anschlag then some (fristendeAvg33 (Datum.plusMonate anschlag 1)) else none

/-- Schicksal entfernter Spielapparate nach § 27 Abs 2 und 3. -/
inductive Schicksal where
  /-- Verfall zugunsten des Landes. -/
  | verfall
  /-- Die Behörde hat die Beschlagnahme anzuordnen, wenn das für Verfall oder gegen Wiederholung erforderlich ist. -/
  | beschlagnahmeWennErforderlich
  /-- Die Frist läuft noch, oder die Eigentümerin ist unbekannt und noch nicht säumig. -/
  | warten
  /-- Rechtzeitige Meldung ohne Eigentumsnachweis: Der Text entscheidet nicht (Annahme 5). -/
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 2 und 3: `bekannt` (der Behörde bekannt), `meldung` der Tag der Meldung, `nachweis` (mit Nachweis des Eigentums),
`heute` der Tag der Beurteilung. Eine rechtzeitige Meldung ohne Nachweis ist offen. Wer sich vor dem Anschlag gemeldet hat, ist
der Behörde bekannt: eine solche Meldung bei `bekannt = false` ist eine widersprüchliche Eingabe (`none`). -/
def schicksal (anschlag heute : Datum) (bekannt : Bool) (meldung : Option Datum) (nachweis : Bool) : Option Schicksal :=
  if !bekannt && meldung.any (fun m => Datum.lt m anschlag) then none
  else (meldefristBis anschlag).map fun ende =>
    if bekannt then .beschlagnahmeWennErforderlich
    else match meldung with
      | some m => if Datum.le m ende then (if nachweis then .beschlagnahmeWennErforderlich else .offen) else .verfall
      | none => if Datum.lt ende heute then .verfall else .warten

/-- Die Buchstaben des § 30 Abs 1. -/
inductive Buchstabe where
  | a | b | c | d | e | f | g | h | i | j | k | l | m | n | o
  deriving DecidableEq, Repr

/-- § 30 Abs 2: lit f und j tragen den höheren Rahmen. -/
def Buchstabe.schwer : Buchstabe → Bool
  | .f | .j => true
  | _ => false

/-- Strafrahmen: Geldstrafe (Untergrenze, Höchstbetrag in Cent) und Freiheitsstrafe bis zu so vielen Wochen. -/
structure Rahmen where
  geld : Option Nat × Nat
  wochen : Nat
  deriving DecidableEq, Repr

/-- § 30 Abs 2: Strafrahmen nach Buchstaben. -/
def rahmen (tattag : Datum) (buchstabe : Buchstabe) : Option Rahmen :=
  (geldstrafeCent tattag buchstabe.schwer).map fun g => ⟨g, if buchstabe.schwer then 6 else 0⟩

/-- § 30 Abs 1 lit c: Das Abhalten einer untersagten Veranstaltung ist nach lit c nur strafbar, wenn die Untersagung auf § 15 Abs 1
lit c oder d oder auf § 16 beruht. -/
inductive Untersagungsgrund where
  | a | b | c | d | paragraf16
  deriving DecidableEq, Repr

/-- § 30 Abs 1 lit c. `false` heißt nur: nicht nach lit c. -/
def strafbarNachC : Untersagungsgrund → Bool
  | .c | .d | .paragraf16 => true
  | .a | .b => false

/-! ## Beispiele und Sätze -/

/-- Der Tag der Beispiele. -/
def heute : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- Eine Veranstaltung ohne Mangel. -/
def beispielVorhaben : Vorhaben :=
  { bewilligungOderAnmeldungFehlt := .nein, verboten := .nein, gefaehrdung := .nein, durchAuflagenAbwendbar := .nein,
    staetteUngeeignet := .nein, erstauffuehrung := false }

/-- § 15: jeder Grund allein; eine abwendbare Gefährdung genügt nicht. -/
theorem sbgvag_untersagung_faelle :
    untersagen heute beispielVorhaben = some .nein ∧
    untersagen heute { beispielVorhaben with bewilligungOderAnmeldungFehlt := .ja } = some .ja ∧
    untersagen heute { beispielVorhaben with verboten := .ja } = some .ja ∧
    untersagen heute { beispielVorhaben with gefaehrdung := .ja } = some .ja ∧
    untersagen heute { beispielVorhaben with gefaehrdung := .ja, durchAuflagenAbwendbar := .ja } = some .nein ∧
    untersagen heute { beispielVorhaben with staetteUngeeignet := .ja } = some .ja ∧
    untersagen heute { beispielVorhaben with gefaehrdung := .offen } = some .offen ∧
    untersagen ⟨2026, 4, 30⟩ beispielVorhaben = none := by
  decide +kernel

/-- § 15 Abs 3: Bei der Erstaufführung ändern lit a und c nichts; lit b und d gelten. -/
theorem erstauffuehrung_nur_lit_b_und_d (tag : Datum) (v : Vorhaben) (x y z : Wertung) (h : v.erstauffuehrung = true) :
    untersagen tag v = untersagen tag
      { v with bewilligungOderAnmeldungFehlt := x, gefaehrdung := y, durchAuflagenAbwendbar := z } := by
  simp [untersagen, h]

example : untersagen heute { beispielVorhaben with erstauffuehrung := true, gefaehrdung := .ja } = some .nein := by
  decide +kernel

example : untersagen heute { beispielVorhaben with erstauffuehrung := true, verboten := .ja } = some .ja := by
  decide +kernel

/-- § 16 Satz 4. -/
theorem vidierung_faelle :
    vidierungVerweigern heute .ja .nein = some .ja ∧ vidierungVerweigern heute .ja .ja = some .nein ∧
    vidierungVerweigern heute .nein .nein = some .nein ∧ vidierungVerweigern heute .offen .nein = some .offen := by
  decide +kernel

/-- § 25 Abs 2: die drei Behörden und der Überschneidungsfall. -/
theorem aufsicht_faelle :
    aufsicht heute true false false = some .buergermeister ∧
    aufsicht heute false false false = some .bezirksverwaltungsbehoerde ∧
    aufsicht heute false true false = some .landespolizeidirektion ∧
    aufsicht heute false true true = some .bezirksverwaltungsbehoerde ∧
    aufsicht heute true true true = some .buergermeister ∧
    aufsicht heute true true false = some .offen := by
  decide +kernel

/-- § 26 Abs 1: Muss geht vor Kann; `nichtNachAbs1` sagt nicht, dass erlaubt ist. -/
theorem beendigung_faelle :
    beendigung heute .ja .nein .nein = some .kann ∧ beendigung heute .ja .ja .nein = some .muss ∧
    beendigung heute .nein .nein .ja = some .muss ∧ beendigung heute .nein .nein .nein = some .nichtNachAbs1 ∧
    beendigung heute .offen .nein .nein = some .offen ∧ beendigung heute .ja .offen .nein = some .offen := by
  decide +kernel

/-- § 26 Abs 3 und § 27 Abs 2: 14 Tage ab 15. Juni 2027 enden am 29. Juni (Dienstag); ein Monat ab 15. Juni am 15. Juli
(Donnerstag); ein rechnerisches Ende am Sonntag, dem 11. Juli 2027, rückt auf den Montag. -/
theorem sbgvag_fristen_faelle :
    gruendeBis heute = some ⟨2027, 6, 29⟩ ∧ meldefristBis heute = some ⟨2027, 7, 15⟩ ∧
    meldefristBis ⟨2027, 6, 11⟩ = some ⟨2027, 7, 12⟩ ∧ gruendeBis ⟨2027, 6, 27⟩ = some ⟨2027, 7, 12⟩ ∧
    gruendeBis ⟨2026, 4, 30⟩ = none := by
  decide +kernel

/-- § 27 Abs 2 und 3: unbekannte Eigentümerin bis zum Fristende warten, danach Verfall; rechtzeitige Meldung oder Bekanntheit führt
zur Beschlagnahmeprüfung. -/
theorem schicksal_faelle :
    schicksal heute ⟨2027, 7, 15⟩ false none false = some .warten ∧
    schicksal heute ⟨2027, 7, 16⟩ false none false = some .verfall ∧
    schicksal heute ⟨2027, 8, 1⟩ false (some ⟨2027, 7, 15⟩) true = some .beschlagnahmeWennErforderlich ∧
    schicksal heute ⟨2027, 8, 1⟩ false (some ⟨2027, 7, 15⟩) false = some .offen ∧
    schicksal heute ⟨2027, 8, 1⟩ false (some ⟨2027, 7, 16⟩) true = some .verfall ∧
    schicksal heute ⟨2027, 8, 1⟩ true none false = some .beschlagnahmeWennErforderlich ∧
    schicksal heute ⟨2027, 8, 1⟩ false (some ⟨2027, 6, 14⟩) true = none ∧
    schicksal heute ⟨2027, 8, 1⟩ false (some heute) true = some .beschlagnahmeWennErforderlich := by
  decide +kernel

/-- § 30 Abs 2: genau lit f und j tragen die Freiheitsstrafe und das Mindestmaß. -/
theorem sbgvag_strafrahmen_faelle (x : Buchstabe) :
    rahmen heute x = some (if x.schwer then ⟨(some 150000, 2200000), 6⟩ else ⟨(none, 370000), 0⟩) := by
  have h : Datum.le geltungsbeginn heute = true := by decide
  cases x <;> simp [rahmen, geldstrafeCent, Buchstabe.schwer, h]

example : rahmen heute .j = some ⟨(some 150000, 2200000), 6⟩ := by rw [sbgvag_strafrahmen_faelle]; rfl

example : rahmen heute .o = some ⟨(none, 370000), 0⟩ := by rw [sbgvag_strafrahmen_faelle]; rfl

example : rahmen ⟨2026, 4, 30⟩ .a = none := by decide +kernel

/-- § 30 Abs 1 lit c gegen § 15 Abs 1: die beiden ersten Gründe stehen nicht in lit c (ausgewiesen). -/
theorem untersagt_abhalten :
    strafbarNachC .a = false ∧ strafbarNachC .b = false ∧ strafbarNachC .c = true ∧ strafbarNachC .d = true ∧
    strafbarNachC .paragraf16 = true := by
  decide

end AustrianLawLean.SbgVAG.Strafen
