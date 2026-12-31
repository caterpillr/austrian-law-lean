import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberg: Geldspielapparate und das Verbot (§ 1 Abs 2 bis 5 und § 4 Spielapparategesetz)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000256 (Spielapparategesetz), Fassung in Kraft am 31. Dezember 2026.
Dokumentnummern: § 1 `LVB40042240` (seit 1. Juli 2022), § 3 `LVB40003518` (seit 10. April 1981), § 4 `LVB40003519` (seit 10. April 1981).

Zitate (wörtlich, gekürzt mit …):
* **§ 1 Abs 2** (LVB40042240): „Spielapparate im Sinne dieses Gesetzes sind Vorrichtungen, die zur Durchführung von Spielen bestimmt sind und gegen Entgelt betrieben werden.“
* **§ 1 Abs 3** (LVB40042240): „Geldspielapparate im Sinne dieses Gesetzes sind Spielapparate, mit denen um vermögenswerte Gewinne oder Verluste gespielt wird. Ob die Entscheidung über Gewinn oder Verlust ausschließlich oder überwiegend vom Zufall oder von der Geschicklichkeit des Spielers abhängt oder ob der Gewinn vom Geldspielapparat selbst oder auf andere Weise ausgefolgt wird, ist unerheblich. Spielapparate, die nach ihrer Art und Beschaffenheit eine Verwendung als Geldspielapparate erwarten lassen, gelten selbst dann als solche, wenn in Hinweisen und Ankündigungen die Erzielung eines Gewinnes ausgeschlossen wird.“
* **§ 1 Abs 4** (LVB40042240): „Die Landesregierung kann durch Verordnung feststellen, ob Spielapparate einer bestimmten Bauart als Geldspielapparate im Sinne des Abs. 3 letzter Satz zu gelten haben oder nicht.“
* **§ 1 Abs 5** (LVB40042240): „Dieses Gesetz gilt für Ausspielungen, die auf Grund von Bundesgesetzen auf dem Gebiet des Monopolwesens dem Bund vorbehalten sind, insoweit nicht, als die erwähnten Bundesgesetze eine landesgesetzliche Regelung ausschließen. Es gilt nicht für Kegelbahnen und Billardspiele, soweit sie im Rahmen eines Gewerbes gehalten werden und für Warenausspielungen im Sinne des § 4 Abs. 3 des Glücksspielgesetzes.“
* **§ 3** (LVB40003518): „… sind von den Bestimmungen des § 2 ausgenommen.“ (Musikautomaten, Schießanlagen für sportliche Zwecke, Spielapparate für die Unterhaltung von Kindern)
* **§ 4** (LVB40003519): „Die Aufstellung oder der Betrieb von Geldspielapparaten sowie von Spielapparaten, die eine verrohende Wirkung ausüben oder das sittliche Empfinden verletzen, sind verboten.“

## Geltungsbeginn

Beantwortet wird die Fassung vom 31. Dezember 2026. Abs 3 und § 4 sind seit 7. Mai 1986 gleich geblieben (verglichen: 1986, 1994,
1996, 2002, 2007, 2026). Für Stichtage davor sagt `verbotenAm` `offen`; die Stammfassung von 1981 ist nicht geprüft. Abs 5 unterscheidet sich in den Vorfassungen nur im Verweis für Warenausspielungen (‚Art. III der Glücksspielgesetznovelle 1976‘
bis 31. Juli 1996, seither § 4 Abs 3 Glücksspielgesetz); die Eingabe `warenausspielung` meint den Begriff der jeweiligen Fassung. Die
Funktion `geldspielapparat` nimmt kein Datum an: wer sie für einen Stichtag braucht, nimmt `verbotenAm`.

## Lesarten

* **Verordnung nach Abs 4** betrifft nur den Bauart-Satz (letzter Satz des Abs 3). Ob um vermögenswerte Gewinne oder Verluste gespielt wird
  (Satz 1), bleibt davon unberührt. Das ist eine Lesart: Der Wortlaut bindet die Verordnung an „im Sinne des Abs. 3 letzter Satz“.
* **Geltungsbereich** (Abs 5): Kegelbahnen und Billard ‚soweit sie im Rahmen eines Gewerbes gehalten werden‘ und Warenausspielungen sind Tatsachen
  (Eingaben). Bei einer dem Bund vorbehaltenen Ausspielung gilt das Gesetz, soweit das Bundesrecht die landesgesetzliche Regelung nicht
  ausschließt; diese Frage ist eine Wertung (`bundesrechtSchliesstAus`), die das Modell nicht entscheidet.
* **§ 3 und § 4**: § 3 nimmt Musikautomaten, Kinder- und Sportgeräte vom § 2 aus, nicht vom § 4. Das Modell nimmt deshalb auch ein
  Kindergerät mit Geldgewinn vom Verbot nicht aus. Das ist eine Lesart nach dem Wortlaut von § 3 („von den Bestimmungen des § 2 ausgenommen“).

## Rechtsprechung

Abgefragt am 31. Dezember 2026.
* VwGH 2008/02/0359 (20. März 2009): Apparate mit Multigame-Platine, bei denen die Entscheidung im Apparat selbst fällt und um
  vermögenswerte Gewinne und Verluste gespielt wird, sind Geldspielapparate nach § 1 Abs 3; Aufstellung und Betrieb sind nach § 4
  verboten. Die Ausführungen zum Bundesmonopol betreffen § 1 Abs 5.
* VwGH 2011/02/0127 (19. Juli 2011): Wird das Spielergebnis zentralseitig auf einem ausgelagerten Server herbeigeführt, liegt kein
  Glücksspielapparat oder -automat nach dem Glücksspielgesetz vor und wegen § 1 Abs 5 auch kein Spielapparat oder Geldspielapparat
  nach dem Vorarlberger Gesetz; eine Bestrafung war unzulässig.
* Beide Entscheidungen ergingen zum Glücksspielgesetz vor der Novelle BGBl. I Nr. 73/2010. VwGH 2011/02/0224 (27. April 2012,
  ECLI:AT:VWGH:2012:2011020224.X00, zum Kärntner Veranstaltungsgesetz, **Analogie** für Vorarlberg) führt dieselbe Linie unter
  § 2 Abs 3 GSpG in der Fassung dieser Novelle fort: Entscheidend bleibt, ob die Entscheidung im Gerät selbst oder zentralseitig
  fällt. Das Modell liest keinen Standort der Entscheidung; die Abgrenzung zum Bundesrecht ist
  über die Eingaben `bundesVorbehalt` und `bundesrechtSchliesstAus` zu erfassen.

## Befunde

* Ein Geldspielapparat im Geltungsbereich (§ 1 Abs 5) ist nach § 4 verboten, gleich welche Wirkung das Spiel hat (`geld_verboten`);
  § 4 nennt keinen Vorbehalt.
* Ein Kegelspiel oder Billard im Rahmen eines Gewerbes fällt aus dem Gesetz heraus, auch aus dem Verbot (`kegel_nicht_verboten`).

## Nicht modelliert

* § 2 (Bewilligung): eigenes Modul `VbgSpielG/Bewilligung.lean`.
* Vorfassungen vor dem 7. Mai 1986 (Stammfassung 1981 und ihre Änderungen bis 1986): nicht geprüft; `verbotenAm` sagt dort `offen`.
* § 1 Abs 6 (Bodensee): Geltung über Hoheitsrechte auf dem See, keine Rechtsfolge am Gerät.
* Die Verordnungen nach § 1 Abs 4 selbst sind nicht im Modul; der Stand ist eine Eingabe (zur Suche siehe `VbgSpielG/Ausnahmen.lean`).
-/
-- Modultabelle: § 1 Abs 2 bis 5, § 3 und § 4 Vlbg SpielapparateG | `geld_verboten`, `kein_spielapparat_kein_geld`, `verbotenAm_vor_1986`

namespace AustrianLawLean.VbgSpielG.Geldspielapparat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Verordnung der Landesregierung nach § 1 Abs 4 zu einer Bauart. -/
inductive Verordnungsstand where
  /-- Keine Verordnung zu dieser Bauart: es gilt der letzte Satz des Abs 3. -/
  | keine
  /-- Die Verordnung stellt fest, dass die Bauart als Geldspielapparat gilt. -/
  | alsGeld
  /-- Die Verordnung stellt fest, dass die Bauart nicht als Geldspielapparat gilt. -/
  | nichtAlsGeld
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen über ein Gerät. Alle Felder sind Pflichtfelder, ohne Voreinstellung. -/
structure Geraet where
  /-- Die Vorrichtung ist zur Durchführung von Spielen bestimmt (§ 1 Abs 2). Tatsache. -/
  zumSpielBestimmt : Bool
  /-- Das Gerät wird gegen Entgelt betrieben (§ 1 Abs 2). Tatsache. -/
  gegenEntgelt : Bool
  /-- Es wird um vermögenswerte Gewinne oder Verluste gespielt (§ 1 Abs 3 Satz 1). Tatsache. -/
  vermoegenswert : Bool
  /-- Nach Art und Beschaffenheit ist eine Verwendung als Geldspielapparat zu erwarten (§ 1 Abs 3 letzter Satz). Wertung. -/
  bauartGeld : Wertung
  /-- Verordnung nach § 1 Abs 4 zu dieser Bauart. Tatsache. -/
  verordnung : Verordnungsstand
  /-- Kegelbahn oder Billardspiel im Rahmen eines Gewerbes (§ 1 Abs 5 Satz 2). Tatsache. -/
  kegelOderBillard : Bool
  /-- Warenausspielung im Sinn der in § 1 Abs 5 Satz 2 jeweils verwiesenen Bestimmung (heute § 4 Abs 3 Glücksspielgesetz). Tatsache. -/
  warenausspielung : Bool
  /-- Die Ausspielung ist dem Bund vorbehalten (§ 1 Abs 5 Satz 1). Tatsache. -/
  bundesVorbehalt : Bool
  /-- Das Bundesrecht schließt die landesgesetzliche Regelung aus (§ 1 Abs 5 Satz 1, „insoweit“). Wertung. -/
  bundesrechtSchliesstAus : Wertung
  /-- Hinweise oder Ankündigungen schließen einen Gewinn aus (§ 1 Abs 3 letzter Satz, „selbst dann“). Unerheblich: das Ergebnis liest es nicht. -/
  hinweisGewinnAusgeschlossen : Bool

/-- Wirkung des Geräts auf den Spieler (§ 4). Wertungen, ohne Voreinstellung. -/
structure Wirkung where
  /-- Eine verrohende Wirkung (§ 4). -/
  verrohend : Wertung
  /-- Das sittliche Empfinden wird verletzt (§ 4). -/
  sittenVerletzend : Wertung

/-- Spielapparat nach § 1 Abs 2: zum Spielen bestimmt und gegen Entgelt betrieben. -/
def spielapparat (g : Geraet) : Wertung :=
  ofBool (g.zumSpielBestimmt && g.gegenEntgelt)

/-- Geltungsbereich nach § 1 Abs 5. Kegelbahn, Billard im Gewerbe und Warenausspielung fallen heraus; bei einer
dem Bund vorbehaltenen Ausspielung gilt das Gesetz, soweit das Bundesrecht es nicht ausschließt. -/
def geltung (g : Geraet) : Wertung :=
  if g.kegelOderBillard || g.warenausspielung then nein
  else if g.bundesVorbehalt then nicht g.bundesrechtSchliesstAus
  else ja

/-- Die Bauart-Wertung: ohne Verordnung der letzte Satz des Abs 3, mit Verordnung deren Feststellung (Lesart, siehe Dateikopf). -/
def bauartErgebnis (g : Geraet) : Wertung :=
  match g.verordnung with
  | .keine => g.bauartGeld
  | .alsGeld => ja
  | .nichtAlsGeld => nein

/-- Geldspielapparat nach § 1 Abs 3: ein Spielapparat, mit dem um vermögenswerte Gewinne oder Verluste gespielt wird (Satz 1),
oder dessen Bauart eine Verwendung als Geldspielapparat erwarten lässt (letzter Satz). Zufall, Geschicklichkeit und
Gewinnweg sind unerheblich und deshalb keine Eingaben. Feststehend schlägt offen: ein Gerät, das kein Spielapparat ist, ist nein. -/
def geldspielapparat (g : Geraet) : Wertung :=
  und (spielapparat g) (oder (ofBool g.vermoegenswert) (bauartErgebnis g))

/-- Verboten nach § 4 innerhalb des Geltungsbereichs (§ 1 Abs 5): die Aufstellung oder der Betrieb von Geldspielapparaten
sowie von Spielapparaten mit verrohender Wirkung oder mit Verletzung des sittlichen Empfindens. -/
def verboten (g : Geraet) (w : Wirkung) : Wertung :=
  und (geltung g) (oder (geldspielapparat g) (und (spielapparat g) (oder w.verrohend w.sittenVerletzend)))

/-- Die Fassung seit 7. Mai 1986. § 1 Abs 3 und § 4 sind in den Fassungen 1986, 1994, 1996, 2002, 2007 und 2026 gleich
(verglichen im Wortlaut; die Fassung 2026 hat in Abs 4 nur die Kundmachungspflicht gestrichen). Abs 5 hat bis 31. Juli 1996
einen anderen Verweis für Warenausspielungen (siehe Dateikopf). -/
def fassungAb1986 : Datum := ⟨1986, 5, 7⟩

/-- Verboten am Stichtag. Vor dem 7. Mai 1986 gilt eine nicht geprüfte Vorfassung: dort ist es `offen`. -/
def verbotenAm (stichtag : Datum) (g : Geraet) (w : Wirkung) : Wertung :=
  if Datum.le fassungAb1986 stichtag then verboten g w else offen

/-! ## Beispielgerät

Ein Spielautomat gegen Entgelt, ohne Verordnung, ohne Ausnahme, ohne Gewinn um Geld. Die Tatsachen sind Annahmen dieses Beispiels. -/

/-- Beispiel: ein Spielautomat gegen Entgelt, ohne Geldgewinn, Bauart nicht als Geld zu erwarten. -/
def beispielGeraet : Geraet :=
  { zumSpielBestimmt := true, gegenEntgelt := true, vermoegenswert := false, bauartGeld := nein,
    verordnung := .keine, kegelOderBillard := false, warenausspielung := false, bundesVorbehalt := false,
    bundesrechtSchliesstAus := offen, hinweisGewinnAusgeschlossen := false }

/-! ## Sätze -/

/-- Der Hinweis auf einen ausgeschlossenen Gewinn ändert das Ergebnis nicht (§ 1 Abs 3 letzter Satz, „selbst dann“). Ausgewiesen: folgt aus der Definition. -/
theorem hinweis_unerheblich (g : Geraet) :
    geldspielapparat { g with hinweisGewinnAusgeschlossen := true } =
      geldspielapparat { g with hinweisGewinnAusgeschlossen := false } := rfl

/-- Eine Bauart, die als Geldspielapparat zu erwarten ist, bleibt es trotz eines Hinweises auf Gewinnausschluss. Ausgewiesen: folgt aus der Definition. -/
theorem bauart_trotz_hinweis :
    geldspielapparat { beispielGeraet with bauartGeld := ja, hinweisGewinnAusgeschlossen := true } = ja := rfl

/-- Eine Verordnung, die eine Bauart als nicht geldspielend feststellt, nimmt ihr nicht den Geldgewinn nach Satz 1. Ausgewiesen: folgt aus der Definition. -/
theorem verordnung_nichtAlsGeld_satz1_bleibt :
    geldspielapparat { beispielGeraet with vermoegenswert := true, bauartGeld := ja, verordnung := .nichtAlsGeld } = ja := rfl

/-- Gegenbeispiel zum Satz davor: ohne Geldgewinn hebt die Verordnung die Bauart auf. Ausgewiesen: folgt aus der Definition. -/
theorem verordnung_nichtAlsGeld_nein :
    geldspielapparat { beispielGeraet with bauartGeld := ja, verordnung := .nichtAlsGeld } = nein := rfl

/-- Eine Verordnung, die eine Bauart als Geldspielapparat feststellt, macht sie zum Geldspielapparat. Ausgewiesen: folgt aus der Definition. -/
theorem verordnung_alsGeld :
    geldspielapparat { beispielGeraet with bauartGeld := nein, verordnung := .alsGeld } = ja := rfl

/-- Ein Gerät, das nicht zum Spielen bestimmt ist, ist kein Geldspielapparat, auch wenn um Geld gespielt wird. -/
theorem kein_spielapparat_kein_geld (g : Geraet) (h : g.zumSpielBestimmt = false) :
    geldspielapparat g = nein := by
  simp [geldspielapparat, spielapparat, h, ofBool, und]

/-- Ein Geldspielapparat im Geltungsbereich ist nach § 4 verboten, gleich welche Wirkung das Spiel hat. -/
theorem geld_verboten (g : Geraet) (w : Wirkung) (hg : geltung g = ja) (hgeld : geldspielapparat g = ja) :
    verboten g w = ja := by
  simp [verboten, hg, hgeld, oder, und]

/-- Vor dem 7. Mai 1986 ist das Verbot am Stichtag `offen` (Vorfassung nicht geprüft); danach gilt die Antwort des Moduls. -/
theorem verbotenAm_vor_1986 : verbotenAm ⟨1986, 5, 6⟩ beispielGeraet ⟨nein, nein⟩ = offen := by decide

/-- Ab dem 7. Mai 1986 gilt die Antwort des Moduls: ein Spielapparat ohne Geldgewinn ist nicht verboten. -/
theorem verbotenAm_ab_1986 : verbotenAm ⟨1986, 5, 7⟩ beispielGeraet ⟨nein, nein⟩ = nein := by decide

/-- Ein Kegelspiel im Gewerbe fällt aus dem Gesetz heraus (§ 1 Abs 5); § 4 gilt dort nicht. -/
theorem kegel_nicht_verboten (g : Geraet) (w : Wirkung) (h : g.kegelOderBillard = true) :
    verboten g w = nein := by
  simp [verboten, geltung, h, und]

/-- Ein Spielapparat ohne Geldgewinn und ohne verrohende Wirkung ist nicht verboten. Beispiel. -/
example : verboten beispielGeraet ⟨nein, nein⟩ = nein := rfl

/-- Eine verrohende Wirkung allein macht einen Spielapparat im Geltungsbereich verboten. Beispiel. -/
example : verboten beispielGeraet ⟨ja, nein⟩ = ja := rfl

/-- Ist die Bauart offen, bleibt das Verbot offen; es wird nicht auf „erlaubt“ gerundet. Beispiel. -/
example : verboten { beispielGeraet with bauartGeld := offen } ⟨nein, nein⟩ = offen := rfl

/-- Bei einer dem Bund vorbehaltenen Ausspielung entscheidet, ob das Bundesrecht die Landesregelung ausschließt. Beispiel. -/
example :
    geltung { beispielGeraet with bundesVorbehalt := true, bundesrechtSchliesstAus := ja } = nein ∧
      geltung { beispielGeraet with bundesVorbehalt := true, bundesrechtSchliesstAus := nein } = ja ∧
      geltung { beispielGeraet with bundesVorbehalt := true } = offen := by decide

/-- Verletzung des sittlichen Empfindens allein genügt; ohne Entgelt liegt kein Spielapparat vor. Beispiel. -/
example : verboten beispielGeraet ⟨nein, ja⟩ = ja ∧ verboten { beispielGeraet with gegenEntgelt := false } ⟨ja, ja⟩ = nein := by
  decide

/-- Die Ausnahme des § 1 Abs 5 für Warenausspielungen nimmt das Gerät aus dem Gesetz. Beispiel. -/
example : verboten { beispielGeraet with bauartGeld := ja, warenausspielung := true } ⟨nein, nein⟩ = nein := rfl

end AustrianLawLean.VbgSpielG.Geldspielapparat
