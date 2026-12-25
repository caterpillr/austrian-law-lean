import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Jagdgesetz 1986: Ersatz von Jagd- und Wildschäden (§§ 63, 64, 71, 72)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). Steiermärkisches Jagdgesetz 1986 (Gesetzesnummer 20000850):
§ 63 (`LST40032051`, ab 6. Februar 2024), § 64 (`LST40036284`, ab 7. Juli 2026), § 71 (`LST40034291`, ab 14. Mai 2025), § 72
(`LST40012146`, ab 3. April 1986). Frühere Fassungen: § 63 `LST40012137` (bis 5. Februar 2024: Einbinden mit Stroh statt
Stammschutzhüllen, Geflecht mit ‚Breite‘ von 1,50 m), § 64 `LST40018218` (ab 6. Februar 2015: statt ‚Jagdzeiten‘ stand
‚Schußzeiten‘), § 71 `LST40032052` (6. Februar 2024 bis 13. Mai 2025: Abs 1 Satz 1 lautet schon wie heute) und `LST40018223`
(davor: ohne die Untergrenze von 100 Euro; Meldung schriftlich gegen Empfangsbestätigung oder eingeschrieben durch die Post).

Zitate:
* **§ 64 Abs 3:** „Die/Der Jagdausübungsberechtigte haftet nur für Schäden, welche vom Wild, für das gemäß § 49 Jagdzeiten
  festgesetzt sind, verursacht wurden.“
* **§ 63 Abs 1 Satz 2:** „Als solche Vorkehrungen sind hinsichtlich der Bäume das Verwenden von Stammschutzhüllen bis zur Höhe
  von 120 cm sowie das Umkleiden der Stämme bis zur gleichen Höhe mit Baumkörben zu verstehen.“
* **§ 71 Abs 1 Satz 1:** „Ein Anspruch auf Schadenersatz besteht nur dann, wenn der Schaden 100 Euro übersteigt.“
* **§ 71 Abs 1 Satz 2:** „Der Geschädigte hat sofort, spätestens binnen 2 Wochen ab Kenntnis vom Eintritt des Schadens, diesen
  bei sonstigem Verlust des Anspruches beim Jagdausübungsberechtigten schriftlich gegen Empfangsbestätigung oder durch einen
  sonstigen Nachweis geltend zu machen.“
* **§ 72 Abs 1:** „Ansprüche auf Ersatz von Schäden in der Landwirtschaft sind nach 3 Jahren, nachdem dem Geschädigten der
  Schadenseintritt bekannt geworden ist, verjährt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 64 gilt in der modellierten Form ab 6. Februar 2015, § 71 ebenfalls ab 2015 (seit 6. Februar 2024 mit der Untergrenze von
100 Euro und dem sonstigen Nachweis; die Änderung vom 14. Mai 2025 betrifft Abs 1 Satz 2 und 3, nicht die Grenze), § 63 ab
6. Februar 2024. §§ 82 bis 85 (Übergang, Inkrafttreten) sind durchgesehen; eine Übergangsregel für Schäden
oder Meldefristen steht dort nicht. Vor dem jeweiligen Beginn: `none`.

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Stmk §64"`: 1 Treffer; `"JagdG Stmk §71"`: 0 Treffer), 25. Dezember 2026.
* OGH 9Ob9/11f vom 26. Mai 2011, RS0126981 (`ECLI:AT:OGH0002:2011:RS0126981`): »Die für Wildschäden geltenden
  Schadenersatzbestimmungen der §§ 64 stmk JagdG schließen eine Verschuldenshaftung nach den §§ 1293 ff ABGB nicht aus.«

## Befunde

* **100 Euro genügen nicht:** Seit dem 6. Februar 2024 muss der Schaden 100 Euro übersteigen; ein Schaden von genau 100 Euro
  wird nach § 71 nicht ersetzt, davor gab es keine Grenze.
* **Neuere Zäune zwischen 1 m und 1,50 m offen:** § 63 Abs 1 Satz 4 verlangt für den Anspruch 1 m hasendichte Einfriedung,
  Satz 6 für neu errichtete Einfriedungen ein Zaungeflecht „mit einer Breite von 1,50 m“, ohne eine Folge zu nennen. **Lesart:** nach Satz 4
  genügt 1 m; die Gegenlesart verlangt die 1,50 m des Satzes 6. `zaunGenuegt` gibt dort `offen`.
* **Kein Nein über das Jagdgesetz hinaus:** Wo § 64 nicht greift, sagt das Modell `nichtNachJagdgesetz`; die
  Verschuldenshaftung nach dem ABGB bleibt möglich (RS0126981).

## Nicht modelliert

* Wechselwild (§ 65), ausgebrochenes Schalenwild (§ 66: Abschusspflicht, keine Ersatzregel), Rückgriff (§ 67).
* § 63 Abs 1 Satz 5 (Ausschaufeln bei Schnee), letzter Satz (Verletzungsgefahr der Vorkehrungen) und Abs 2
  (ortsübliches Einfrieden intensiver Kulturen: keine genannte Rechtsfolge), Vorkehrungen gegen Wildschäden (§ 62), darunter der Ausschluss des
  Ersatzes nach § 62 Abs 4, wenn der Zweck angeordneter Vorkehrungen durch ein Verschulden der oder des Geschädigten vereitelt
  worden ist: `haftet` prüft das nicht.
* Schadensermittlung (§§ 68, 69), Schiedsrichter (§ 70), Besichtigung und ihre Fristen (§ 71 Abs 2 Satz 2 bis 5, Abs 3), Kosten
  (§ 71 Abs 4 letzte Sätze), einstweilige Verfügung (§ 73).
* `haftet` prüft die Vorkehrungen nach § 63 nicht („nur dann zu ersetzen“): `baumschutzGenuegt` und `zaunGenuegt` stehen für
  sich.
* Unterbrechung und Hemmung der Verjährung nach § 72; welche Fassung für einen Schaden gilt, ist nach dem Tag des Schadens
  gerechnet (**Lesart**, § 5 ABGB; eine Übergangsregel zu § 71 nennt § 84 nicht).
* Die Fristenunterbrechungen und -hemmungen des Jahres 2020 wegen COVID-19: nicht gelesen und nicht gerechnet.
* Schäden vor dem 6. Februar 2015 (§ 64), Meldungen zu Schäden vor dem 6. Februar 2015 (§ 71): `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63, 64, 71, 72 Steiermärkisches Jagdgesetz 1986 | `ausschluss_nach_jagdgesetz` (ausgewiesen)

namespace AustrianLawLean.StmkJagdG.Wildschaden

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion Ende)

/-- Beginn der ältesten modellierten Fassung (§§ 64 und 71). -/
def beginn2015 : Datum := ⟨2015, 2, 6⟩
/-- § 71 in der Fassung LGBl. Nr. 21/2024 (100 Euro, auch ein sonstiger Nachweis). -/
def beginn2024 : Datum := ⟨2024, 2, 6⟩

/-! ## Haftung (§ 64) -/

/-- Verursacher (§ 64 Abs 1 lit a und b). -/
inductive Verursacher where
  /-- lit a: bei der Ausübung der Jagd die oder der Jagdausübungsberechtigte, Jagdpersonal, Jagdgäste oder deren Jagdhunde. -/
  | jagdpersonen
  /-- lit b: Wild. -/
  | wild
  deriving DecidableEq, Repr

/-- Der Sachverhalt eines Schadens. -/
structure Schaden where
  /-- Wer ihn verursacht hat. -/
  verursacher : Verursacher
  /-- An Grund und Boden oder dessen noch nicht eingebrachten Erzeugnissen. -/
  anGrundOderErzeugnissen : Bool
  /-- Innerhalb des Jagdgebiets (lit b). -/
  imJagdgebiet : Bool
  /-- Auf einem Grundstück nach § 55 Abs 2 oder 3 während des Ruhens der Jagd (lit b). -/
  jagdRuht : Bool
  /-- Auf einem Golfplatz (lit b). -/
  golfplatz : Bool
  /-- Für das Wild sind nach § 49 Jagdzeiten (bis 6. Juli 2026: Schußzeiten) festgesetzt (Abs 3). -/
  wildMitJagdzeit : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 64. -/
inductive Haftung where
  /-- Nach § 64 zu ersetzen (mehrere zur ungeteilten Hand, Abs 2). -/
  | nachJagdgesetz
  /-- § 64 erfasst den Schaden nicht; über eine Verschuldenshaftung nach dem ABGB ist damit nichts gesagt (RS0126981). -/
  | nichtNachJagdgesetz
  deriving DecidableEq, Repr

/-- § 64 Abs 1 und 3: Haftung am Tag `tag` des Schadens; `none` vor dem 6. Februar 2015. Abs 3 spricht von Schäden, „welche vom
    Wild“ verursacht wurden, und trifft darum nur lit b. Die Vorkehrungen nach § 63 sind hier nicht geprüft. Nicht geprüft sind auch die Untergrenze von 100 Euro (§ 71 Abs 1, siehe `gewahrt`) und der Ausschluss nach § 62 Abs 4 (Vereitelung der Vorkehrungen durch Verschulden). -/
def haftet (tag : Datum) (s : Schaden) : Option Haftung :=
  if Datum.lt tag beginn2015 then none
  else some <|
    if s.anGrundOderErzeugnissen && (match s.verursacher with
        | .jagdpersonen => true
        | .wild => s.imJagdgebiet && !s.jagdRuht && !s.golfplatz && s.wildMitJagdzeit)
    then .nachJagdgesetz else .nichtNachJagdgesetz

/-! ## Gärten und Bäume (§ 63 Abs 1) -/

/-- § 63 Abs 1 Satz 1 und 2: Bäume sind mit Stammschutzhüllen oder Baumkörben bis 120 cm Höhe zu schützen, an die das Wild nicht
    durchkommt. `none` vor dem 6. Februar 2024 (frühere Fassung `LST40012137`: Einbinden mit Stroh). **Lesart:** ‚sowie‘ ist als Aufzählung zweier je für sich genügender Vorkehrungen gelesen; die Gegenlesart verlangt beide. -/
def baumschutzGenuegt (tag : Datum) (hoeheCm : Nat) (wildKommtAnDenStamm : Bool) : Option Bool :=
  if Datum.lt tag beginn2024 then none else some (decide (120 ≤ hoeheCm) && !wildKommtAnDenStamm)

/-- § 63 Abs 1 Satz 4 und 6: Baumschulen und Buschobst brauchen eine hasendichte Einfriedung von mindestens 1 m; wird sie „nach dem
    Inkrafttreten dieses Gesetzes“ errichtet, ist Zaungeflecht von 1,50 m Breite zu verwenden. `errichtetNachInkrafttreten` ist eine
    Wertung, weil der Satz nicht sagt, welches Inkrafttreten (Wiederverlautbarung 1986 oder das Stammgesetz) er meint. Satz 6
    nennt keine Folge: Ein neuerer Zaun ab 1 m und unter 1,50 m ist `offen` (**Lesart** mit Gegenlesart: nach Satz 4 genügt 1 m
    für den Anspruch; die andere verlangt von neuen Einfriedungen die 1,50 m des Satzes 6). `none` vor
    dem 6. Februar 2024 (frühere Fassung: ‚Breite‘ statt Höhe des Geflechts). -/
def zaunGenuegt (tag : Datum) (hasendicht : Bool) (hoeheCm : Nat) (errichtetNachInkrafttreten : Wertung) : Option Wertung :=
  if Datum.lt tag beginn2024 then none
  else some <|
    if !hasendicht || decide (hoeheCm < 100) then .nein
    else if 150 ≤ hoeheCm then .ja else errichtetNachInkrafttreten.nicht.oder .offen

/-! ## Geltendmachung (§ 71) -/

/-- Liegt `tag` noch in der Frist mit dem rechnerischen Ende `ende`? (Art 5 EuFrÜb als Vorgabe des Zivilrechts, **Lesart**.) -/
def bis (ende tag : Datum) : Wertung :=
  if ende.jahr < 2000 || tag.jahr < 2000 then .offen
  else (Fristfunktion.zivilrecht.ende argKalender ende.toTag).rechtzeitig tag.toTag

/-- Wie der Schaden gemeldet wurde. -/
inductive Form where
  /-- Schriftlich gegen Empfangsbestätigung. -/
  | empfangsbestaetigung
  /-- Eingeschrieben durch die Post. -/
  | einschreiben
  /-- Schriftlich mit einem sonstigen Nachweis (seit 6. Februar 2024). -/
  | sonstigerNachweis
  /-- Mündlich oder ohne Nachweis. -/
  | ohneNachweis
  deriving DecidableEq, Repr

/-- § 71 Abs 1: Genügt die Form am Tag des Schadens? **Lesart:** ‚schriftlich‘ gilt auch für den sonstigen Nachweis; die Gegenlesart ließe eine nachweisbare mündliche Meldung genügen. -/
def formGenuegt (tag : Datum) : Form → Bool
  | .empfangsbestaetigung => true
  | .einschreiben => true
  | .sonstigerNachweis => !Datum.lt tag beginn2024
  | .ohneNachweis => false

/-- § 71 Abs 1 Satz 1: Übersteigt der Schaden die Untergrenze? -/
def ueberUntergrenze (tag : Datum) (schadenCent : Nat) : Bool :=
  Datum.lt tag beginn2024 || decide (10000 < schadenCent)

/-- Die Meldung eines Schadens an die Jagdausübungsberechtigte oder den Jagdausübungsberechtigten. -/
structure Meldung where
  /-- Tag des Schadens (bestimmt die Fassung). -/
  schadenstag : Datum
  /-- Kenntnis vom Eintritt des Schadens. -/
  kenntnis : Datum
  /-- Tag der Geltendmachung. -/
  gemeldet : Datum
  /-- Form der Geltendmachung. -/
  form : Form
  /-- Höhe des Schadens in Cent. -/
  schadenCent : Nat
  deriving DecidableEq, Repr

/-- § 71 Abs 1: Ist der Anspruch mit dieser Meldung gewahrt? `none` vor dem 6. Februar 2015 und bei unmöglichen Daten (Kenntnis
    vor dem Schadenstag, Meldung vor der Kenntnis). „sofort, spätestens binnen 2 Wochen“:
    gerechnet ist die Höchstfrist (**Lesart**; „sofort“ hat keine eigene Rechtsfolge). -/
def gewahrt (m : Meldung) : Option Wertung :=
  if Datum.lt m.schadenstag beginn2015 || Datum.lt m.kenntnis m.schadenstag || Datum.lt m.gemeldet m.kenntnis then none
  else some <|
    if !ueberUntergrenze m.schadenstag m.schadenCent || !formGenuegt m.schadenstag m.form then .nein
    else bis (m.kenntnis.plusTage 14) m.gemeldet

/-- Höchst- und Verjährungsfrist: Ob ein Ende an einem freien Tag vorrückt, ist offen (**Lesart** mit Gegenlesart). `ja` bis zum
    rechnerischen Ende `ende`, `nein` nach dem verschobenen, dazwischen `offen`. -/
def bisHoechst (ende tag : Datum) : Wertung :=
  if ende.jahr < 2000 || tag.jahr < 2000 then .offen
  else (Ende.aus ende.toTag (Fristfunktion.zivilrecht.ende argKalender ende.toTag).spaet).rechtzeitig tag.toTag

/-- § 71 Abs 2 Satz 1: Ohne Einigung ist binnen 2 Wochen ab Geltendmachung ein Schiedsrichter zu verständigen. -/
def schiedsrichterRechtzeitig (geltendGemacht verstaendigt : Datum) : Wertung :=
  bis (geltendGemacht.plusTage 14) verstaendigt

/-- § 71 Abs 4 Satz 1: Haben beide Seiten die festgesetzte Höhe binnen 14 Tagen nach der Verständigung schriftlich anerkannt
    (`none`: nicht anerkannt), ist der Betrag zu bezahlen. Ab wann die ersten 14 Tage laufen, ist als Verständigung über die
    Festsetzung gelesen (**Lesart**). -/
def vergleich (verstaendigt : Datum) (jaegerAnerkannt geschaedigteAnerkannt : Option Datum) : Wertung :=
  match jaegerAnerkannt, geschaedigteAnerkannt with
  | some a, some b => (bis (verstaendigt.plusTage 14) a).und (bis (verstaendigt.plusTage 14) b)
  | _, _ => .nein

/-- § 71 Abs 5: Steht der ordentliche Rechtsweg für den Anspruch nach dem Jagdgesetz offen? (Ein Anspruch nach dem ABGB wegen
    Verschuldens ist hier nicht gemeint.) Weil eine Seite nicht binnen 14 Tagen anerkannt hat, oder weil der
    Schiedsrichter sechs Monate ab Zugehen der Verständigung untätig geblieben ist. -/
def rechtsweg (ablehnungOderFristUngenutzt : Bool) (verstaendigt heute : Datum) (schiedsrichterUntaetig : Bool) : Wertung :=
  if ablehnungOderFristUngenutzt then .ja
  else if !schiedsrichterUntaetig then .nein
  else (bisHoechst (verstaendigt.plusMonate 6) heute).nicht

/-- § 72: Ist der Anspruch am Tag `heute` verjährt (3 Jahre ab Kenntnis, Landwirtschaft wie Wald)? Ohne Unterbrechung oder
    Hemmung. -/
def verjaehrt (kenntnis heute : Datum) : Wertung := (bisHoechst (kenntnis.plusJahre 3) heute).nicht

/-! ## Sätze -/

/-- Ab dem 6. Februar 2024 wahrt auch die beste Meldung keinen Anspruch auf einen Schaden von höchstens 100 Euro (ausgewiesen:
    entfaltet die Definition). -/
theorem bagatellgrenze (m : Meldung) (h : Datum.lt m.schadenstag beginn2015 = false)
    (hk : Datum.lt m.kenntnis m.schadenstag = false) (hg : Datum.lt m.gemeldet m.kenntnis = false)
    (hu : Datum.lt m.schadenstag beginn2024 = false) (hs : m.schadenCent ≤ 10000) :
    gewahrt m = some .nein := by
  have : ueberUntergrenze m.schadenstag m.schadenCent = false := by
    simp [ueberUntergrenze, hu, Nat.not_lt.mpr hs]
  simp [gewahrt, h, hk, hg, this]

/-- Wer die zwei Wochen versäumt, verliert den Anspruch; eine Entschuldigung kennt § 71 nicht (ausgewiesen: entfaltet die
    Definition). -/
theorem ohne_meldung_in_zwei_wochen (m : Meldung) (h : Datum.lt m.schadenstag beginn2015 = false)
    (hk : Datum.lt m.kenntnis m.schadenstag = false) (hg : Datum.lt m.gemeldet m.kenntnis = false)
    (hs : bis (m.kenntnis.plusTage 14) m.gemeldet = .nein) : gewahrt m = some .nein := by
  unfold gewahrt
  simp only [h, hk, hg, hs, Bool.false_eq_true, ↓reduceIte, Bool.or_self, ite_self]

/-- Ein Schaden durch Wild ohne Jagdzeit, auf dem Golfplatz oder während des Ruhens der Jagd fällt nicht unter § 64; das ist
    Aussage nur über das Jagdgesetz, nicht über das ABGB. (ausgewiesen: entfaltet die Definition) -/
theorem ausschluss_nach_jagdgesetz (tag : Datum) (s : Schaden) (h : Datum.lt tag beginn2015 = false)
    (hw : s.verursacher = .wild) (ha : s.wildMitJagdzeit = false ∨ s.golfplatz = true ∨ s.jagdRuht = true) :
    haftet tag s = some .nichtNachJagdgesetz := by
  unfold haftet
  rcases ha with ha | ha | ha <;> simp [h, hw, ha]

/-! ## Beispiele -/

/-- Verbiss am Mais durch Rehwild. -/
def musterSchaden : Schaden :=
  { verursacher := .wild, anGrundOderErzeugnissen := true, imJagdgebiet := true, jagdRuht := false, golfplatz := false,
    wildMitJagdzeit := true }

example :
    haftet ⟨2026, 6, 1⟩ musterSchaden = some .nachJagdgesetz ∧
    haftet ⟨2015, 2, 6⟩ musterSchaden = some .nachJagdgesetz ∧
    haftet ⟨2015, 2, 5⟩ musterSchaden = none ∧
    haftet ⟨2026, 6, 1⟩ { musterSchaden with golfplatz := true } = some .nichtNachJagdgesetz ∧
    haftet ⟨2026, 6, 1⟩ { musterSchaden with imJagdgebiet := false } = some .nichtNachJagdgesetz ∧
    haftet ⟨2026, 6, 1⟩ { musterSchaden with anGrundOderErzeugnissen := false } = some .nichtNachJagdgesetz ∧
    haftet ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .jagdpersonen, golfplatz := true, wildMitJagdzeit := false } =
      some .nachJagdgesetz := by
  decide

/-- Anwendung des Satzes über die Ausschlüsse. -/
example : haftet ⟨2026, 6, 1⟩ { musterSchaden with wildMitJagdzeit := false } = some .nichtNachJagdgesetz :=
  ausschluss_nach_jagdgesetz _ _ (by decide) rfl (.inl rfl)

example :
    baumschutzGenuegt ⟨2026, 6, 1⟩ 120 false = some true ∧ baumschutzGenuegt ⟨2026, 6, 1⟩ 119 false = some false ∧
    baumschutzGenuegt ⟨2026, 6, 1⟩ 130 true = some false ∧ baumschutzGenuegt ⟨2024, 2, 5⟩ 130 false = none ∧
    zaunGenuegt ⟨2026, 6, 1⟩ true 150 .offen = some .ja ∧ zaunGenuegt ⟨2026, 6, 1⟩ true 149 .offen = some .offen ∧
    zaunGenuegt ⟨2026, 6, 1⟩ true 149 .ja = some .offen ∧ zaunGenuegt ⟨2026, 6, 1⟩ true 100 .ja = some .offen ∧ zaunGenuegt ⟨2026, 6, 1⟩ true 100 .nein = some .ja ∧
    zaunGenuegt ⟨2026, 6, 1⟩ true 99 .nein = some .nein ∧ zaunGenuegt ⟨2026, 6, 1⟩ false 200 .nein = some .nein ∧
    zaunGenuegt ⟨2024, 2, 5⟩ true 200 .nein = none := by
  decide

/-- Kenntnis am Montag, 1. Juni 2026: Die zwei Wochen enden am Montag, 15. Juni. -/
def musterMeldung : Meldung :=
  { schadenstag := ⟨2026, 6, 1⟩, kenntnis := ⟨2026, 6, 1⟩, gemeldet := ⟨2026, 6, 15⟩, form := .sonstigerNachweis,
    schadenCent := 10001 }

example :
    gewahrt musterMeldung = some .ja ∧
    gewahrt { musterMeldung with gemeldet := ⟨2026, 6, 16⟩ } = some .nein ∧
    gewahrt { musterMeldung with schadenCent := 10000 } = some .nein ∧
    gewahrt { musterMeldung with form := .ohneNachweis } = some .nein ∧
    gewahrt { musterMeldung with form := .einschreiben } = some .ja ∧
    gewahrt { musterMeldung with form := .empfangsbestaetigung } = some .ja ∧
    gewahrt { musterMeldung with gemeldet := ⟨2026, 6, 1⟩ } = some .ja ∧
    gewahrt { musterMeldung with gemeldet := ⟨2026, 5, 31⟩ } = none ∧
    gewahrt { musterMeldung with kenntnis := ⟨2026, 5, 31⟩ } = none := by
  decide +kernel

/-- Die Fassungen: Untergrenze und sonstiger Nachweis erst ab dem 6. Februar 2024. -/
def altMeldung (tag : Datum) (f : Form) (cent : Nat) : Meldung :=
  { schadenstag := tag, kenntnis := tag, gemeldet := tag, form := f, schadenCent := cent }

example :
    gewahrt (altMeldung ⟨2024, 2, 5⟩ .empfangsbestaetigung 5000) = some .ja ∧
    gewahrt (altMeldung ⟨2024, 2, 6⟩ .empfangsbestaetigung 5000) = some .nein ∧
    gewahrt (altMeldung ⟨2024, 2, 6⟩ .sonstigerNachweis 10001) = some .ja ∧
    gewahrt (altMeldung ⟨2024, 2, 5⟩ .sonstigerNachweis 5000) = some .nein ∧
    gewahrt (altMeldung ⟨2024, 2, 5⟩ .einschreiben 5000) = some .ja ∧
    gewahrt (altMeldung ⟨2015, 2, 5⟩ .einschreiben 5000) = none := by
  decide +kernel

/-- Anwendung der beiden Meldesätze. -/
example : gewahrt { musterMeldung with schadenCent := 10000 } = some .nein :=
  bagatellgrenze _ (by decide) (by decide) (by decide) (by decide) (by decide)
example : gewahrt { musterMeldung with gemeldet := ⟨2026, 6, 16⟩ } = some .nein :=
  ohne_meldung_in_zwei_wochen _ (by decide) (by decide) (by decide) (by decide +kernel)

/-- Schiedsrichter, Anerkennung und Rechtsweg. Sechs Monate nach dem 1. Juni 2026 enden am Dienstag, 1. Dezember. -/
example :
    schiedsrichterRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 29⟩ = .ja ∧ schiedsrichterRechtzeitig ⟨2026, 6, 15⟩ ⟨2026, 6, 30⟩ = .nein ∧
    vergleich ⟨2026, 6, 1⟩ (some ⟨2026, 6, 15⟩) (some ⟨2026, 6, 2⟩) = .ja ∧
    vergleich ⟨2026, 6, 1⟩ (some ⟨2026, 6, 16⟩) (some ⟨2026, 6, 2⟩) = .nein ∧
    vergleich ⟨2026, 6, 1⟩ (some ⟨2026, 6, 2⟩) none = .nein ∧
    rechtsweg true ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false = .ja ∧
    rechtsweg false ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ true = .nein ∧
    rechtsweg false ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ true = .ja ∧
    rechtsweg false ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ false = .nein := by
  decide +kernel

/-- § 72: Kenntnis am 1. Juni 2026, drei Jahre enden am Freitag, 1. Juni 2029; ab 2. Juni 2026 am Samstag, 2. Juni 2029 (ob
    auf Montag, 4. Juni, verschoben, ist offen). -/
example : verjaehrt ⟨2026, 6, 1⟩ ⟨2029, 6, 1⟩ = .nein ∧ verjaehrt ⟨2026, 6, 1⟩ ⟨2029, 6, 2⟩ = .ja ∧
    verjaehrt ⟨2026, 6, 2⟩ ⟨2029, 6, 2⟩ = .nein ∧ verjaehrt ⟨2026, 6, 2⟩ ⟨2029, 6, 4⟩ = .offen ∧
    verjaehrt ⟨2026, 6, 2⟩ ⟨2029, 6, 5⟩ = .ja := by
  decide +kernel

/-! Grenztage und Zweige. -/

example : zaunGenuegt beginn2024 true 150 .ja = some .ja := by decide +kernel

end AustrianLawLean.StmkJagdG.Wildschaden
