import AustrianLawLean.BDG.Teilzeit
import AustrianLawLean.BDG.Dienstzeit
import AustrianLawLean.VBG.Entlohnung

/-!
# Vertragsbedienstete des Bundes: Herabsetzung der Wochendienstzeit, Sabbatical, Wiedereingliederungs- und Teilpensionsteilzeit (§§ 20 bis 20d VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 20 (`NOR40212490`), § 20a (`NOR40230190`), § 20b (`NOR40133906`), § 20c (`NOR40206088`), § 20d (`NOR40274576`). Personenkreis:
Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und Gemeindebedienstete). Die §§ 47a bis 50e BDG gelten sinngemäß; die Rechnungen
stehen in `BDG.Teilzeit` und `BDG.Dienstzeit`.

Zitate:
* **§ 20 Abs 1 VBG:** „Auf die Dienstzeit des Vertragsbediensteten sind die §§ 47a bis 50e BDG 1979 mit der Maßgabe anzuwenden, daß“ „die Herabsetzung der regelmäßigen Wochendienstzeit nach den §§ 50a, 50b oder 50e BDG 1979 einschließlich deren Beginn, Dauer, Lage und Ausmaß mit dem Vertragsbediensteten bei Vorliegen der gesetzlichen Voraussetzungen zu vereinbaren ist und“ „die Dauer einer Herabsetzung der regelmäßigen Wochendienstzeit nach § 50a BDG 1979 insgesamt fünf Jahre nicht überschreiten darf.“
* **§ 20 Abs 2 VBG:** „Durch die Anwendung des § 50a BDG 1979 darf 50% des für die Vollbeschäftigung vorgesehenen Beschäftigungsausmaßes nicht unterschritten werden.“ „Die §§ 50a, 50b und 50e BDG 1979 sind auf nicht vollbeschäftigte Vertragsbedienstete nur anzuwenden, wenn dadurch ein bestehendes oder für die Zukunft vereinbartes Beschäftigungsausmaß nicht erhöht wird.“
* **§ 20a Abs 1 VBG:** „Mit einem Vertragsbediensteten kann eine Dienstfreistellung in der Dauer von mindestens sechs und höchstens zwölf Monaten gegen anteilige Kürzung der Bezüge innerhalb einer Rahmenzeit von zwei bis fünf vollen Jahren vereinbart werden, wenn“ „keine wichtigen dienstlichen Gründe entgegenstehen und“ „der Vertragsbedienstete seit mindestens fünf Jahren im Bundesdienst steht.“
* **§ 20a Abs 3 Satz 1 VBG:** „Die Freistellung darf im Falle einer zwei- oder dreijährigen Rahmenzeit erst nach Zurücklegung einer einjährigen und im Falle einer vier- oder fünfjährigen Rahmenzeit erst nach Zurücklegung einer zweijährigen Dienstleistungszeit angetreten werden.“
* **§ 20b Abs 1 VBG:** „Für die Dauer der Rahmenzeit nach § 20a gebührt dem Vertragsbediensteten das Monatsentgelt in dem Ausmaß, das“ „seiner besoldungsrechtlichen Stellung und“ „dem Anteil der Dienstleistungszeit an der gesamten Rahmenzeit entspricht.“
* **§ 20c Abs 1 Satz 1 VBG:** „Eine Vertragsbedienstete oder ein Vertragsbediensteter kann nach einer mindestens sechswöchigen ununterbrochenen Dienstverhinderung wegen Unfall oder Krankheit (Anlassfall) mit dem Dienstgeber schriftlich eine Herabsetzung ihrer oder seiner regelmäßigen Wochendienstzeit um mindestens ein Viertel und höchstens die Hälfte (Wiedereingliederungsteilzeit) für die Dauer von mindestens einem Monat bis zu sechs Monaten vereinbaren, wenn das Dienstverhältnis ununterbrochen drei Monate gedauert hat.“
* **§ 20d Abs 1 VBG:** „Eine Vertragsbedienstete oder ein Vertragsbediensteter kann mit dem Dienstgeber schriftlich eine Herabsetzung ihrer oder seiner regelmäßigen Wochendienstzeit auf 25%, 50% oder 75% des für eine Vollbeschäftigung vorgesehenen Ausmaßes zur Erlangung einer Teilpension nach § 4a des Allgemeinen Pensionsgesetzes (APG), BGBl. I Nr. 142/2004, vereinbaren, wenn“ „sie oder er die Anspruchsvoraussetzungen nach § 4a Abs. 1 Z 1 APG erfüllt und“ „an dieser Herabsetzung ein dienstliches Interesse besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: `ris.py judikatur "VBG §20"` (8 Treffer, gelesen), `"VBG §20c"` (1, gelesen), `"VBG §20a"`, `"VBG §20b"`, `"VBG §20d"` (je 0
Treffer in den Rechtssätzen), Gericht Justiz. VwGH und VfGH nicht abgefragt.
* **OGH RS0135332 (9 ObA 13/24p), zu § 20c:** »Der Abschluss einer Vereinbarung über Wiedereingliederungsteilzeit nach § 20c VBG 1948 stellt keine Vereinbarung nach § 24 Abs 9 1. Satz VBG 1948 und damit keinen Verzicht des Dienstgebers auf die Geltendmachung der Beendigung des Dienstverhältnisses aufgrund einer ein Jahr dauernden Dienstverhinderung im Fall neuerlicher Krankenstände dar.« Siehe `VBG.Beendigung`.
* **OGH RS0132710 (9 ObA 7/19y), zu § 20:** Abfertigung bei Selbstkündigung während Teilzeit nach § 20 mit § 50b BDG, Analogie; betrifft § 84, nicht dieses Modul.
* **OGH RS0051280 (4 Ob 48/67, 9 ObA 96/04i), zu § 20:** Mehrarbeit Teilzeitbeschäftigter ist keine gesetzlich geregelte Überstunde; nicht modelliert.

## Spannungen

### § 20 Abs 1 Z 1 VBG: „kann“ im BDG, „zu vereinbaren“ im VBG
**Art:** Wortlaut
**Wortlaut:** § 50a BDG gewährt die Herabsetzung als Möglichkeit, § 20 Abs 1 Z 1 VBG verlangt, sie „bei Vorliegen der gesetzlichen Voraussetzungen“ zu vereinbaren.
**Rechtsprechung:** keine gefunden.
**Modell:** Liegen die Voraussetzungen vor (keine entgegenstehenden Interessen), ist die Vereinbarung Pflicht; ist das Vorliegen offen, das Ergebnis offen.

## Annahmen

Dauern in ganzen Monaten, Wochendienstzeit in ganzen Stunden (Vollzeit 40). Wiedereingliederungsteilzeit: die Bandbreite ‚ein Viertel bis die Hälfte‘ bezieht sich auf
die ursprüngliche regelmäßige Wochendienstzeit; „zwölf Stunden“ gilt für die vereinbarte Zeit. Die Geringfügigkeitsgrenze nach § 5 Abs 2 ASVG ist ein Betrag
je Aufruf (`ASVG.Pflichtversicherung` führt die Werte bis 2026). Die Anspruchsvoraussetzungen nach § 4a Abs 1 Z 1 APG sind Eingabe. Die Abrechnung bei vorzeitigem Ende
des Sabbaticals rechnet das Entgelt für die geleisteten Monate voll und für die Freistellung nichts (**Lesart** zu Abs 3 Satz 2 und Abs 4 Satz 1).

## Nicht modelliert

@nicht-modelliert p20/abs3: lässt Teilbeschäftigung außerhalb der §§ 50a, 50b und 50e BDG durch Dienstvertrag zu, ohne Grenze oder eigene Rechtsfolge
@nicht-modelliert p20/abs4/z2: ordnet statt Dienstfreistellungen des BDG jene nach §§ 29g, 29i, 29j VBG zu; die Dienstfreistellungen sind nicht formalisiert
@nicht-modelliert p20a/abs2/satz1: Schriftform von Beginn und Dauer der Rahmenzeit und Freistellung; wird als Eingabe nicht geführt
@nicht-modelliert p20a/abs4: Dienstleistung in der übrigen Rahmenzeit im sonst geltenden Ausmaß, ohne eigene Rechtsfolge
@nicht-modelliert p20a/abs3/satz2: die Freistellung ist ungeteilt zu verbrauchen; eine Teilung ist keine Eingabe
@nicht-modelliert p20a/abs3/satz3: Verbot der Heranziehung zum Dienst während der Freistellung, ohne Rechnung
@nicht-modelliert p20b/abs5/satz2: Weiterführung nach Beamtenrecht, dessen Sabbatical dort geregelt ist
@nicht-modelliert p20b/abs4/satz2: Hereinbringung durch Abzug von den Bezügen, „sofern möglich“, ohne Betrag oder Rate
@nicht-modelliert p20d/abs1/s1: Verweis auf § 50c BDG (Mehrdienst und Dienstzeit während der Herabsetzung), gerechnet in `BDG.Teilzeit.mehrdienstZulaessig` für Beamte, nicht für diese Fälle eingesetzt
@nicht-modelliert p20d/abs3/satz1: Mit Beginn enden andere Herabsetzungen und Teilzeiten, Folge ohne eigene Rechnung
@nicht-modelliert p20d/abs3/satz2: Das Ausmaß ist nicht änderbar; eine Änderung ist keine Eingabe
@nicht-modelliert p20c/abs1/s1/satz1: Wiedereingliederungsplan ist bei der Gestaltung zu berücksichtigen, ohne Rechtsfolge
@nicht-modelliert p20c/abs1/s1/satz2: Beiziehung der Arbeitsmedizin zum Plan als Soll-Regel
@nicht-modelliert p20c/abs2/satz1: Inhalt der Vereinbarung (Beginn, Dauer, Ausmaß, Lage) und Abwägung der Interessen
@nicht-modelliert p20c/abs2/satz5: keine Auswirkungen auf die Aufgaben des Arbeitsplatzes, ohne Rechnung
@nicht-modelliert p20c/abs7: Bemessung des Ersatzanspruchs nach § 17 Abs 3 und § 30 Abs 4 mit vollem Entgelt; `VBG.Bezuege.austrittEntgelt` nimmt das volle Monatsentgelt als Eingabe

Mutation: Die übrigen Überlebenden liegen an Beispieldaten der Muster und an der Vollzeitgrenze von 40 Stunden für Werte über 40 Stunden,
die es nicht gibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 20a, 20b, 20c, 20d VBG (Herabsetzung nach BDG, Sabbatical, Wiedereingliederungs- und Teilpensionsteilzeit), OGH RS0135332 | `vbg_herabsetzung_hoechstens_fuenf_jahre`, `vbg_sabbatical_ohne_fuenf_jahre_bundesdienst_nie`, `vbg_wiedereingliederung_unter_zwoelf_stunden_nie`

namespace AustrianLawLean.VBG.Dienstzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.Teilzeit (Antragsfolge)

/-! ## Herabsetzung nach BDG (§ 20) -/

/-- Welche BDG-Bestimmung angewandt wird. -/
inductive Herabsetzungsgrund where
  /-- § 50a (ohne besonderen Grund). -/
  | p50a
  /-- § 50b (Kinderbetreuung). -/
  | p50b
  /-- § 50e (Pflege). -/
  | p50e
  deriving DecidableEq, Repr

/-- Angaben zur Herabsetzung eines Vertragsbediensteten. -/
structure Herabsetzung where
  /-- Bestimmung des BDG. -/
  grund : Herabsetzungsgrund
  /-- Ergebnis der BDG-Prüfung (`BDG.Teilzeit.herabsetzungAufAntrag`, `kinderherabsetzung`, `pflegeteilzeit`). -/
  bdg : Antragsfolge
  /-- Bisher nach § 50a herabgesetzte Monate, auch aus früheren Dienstverhältnissen. -/
  bisherigeMonate50a : Nat
  /-- Beantragte Monate. -/
  monate : Nat
  /-- Beantragte Wochendienstzeit in Stunden. -/
  stunden : Nat
  /-- Bisher vereinbarte oder für die Zukunft vereinbarte Wochenstunden (40 bei Vollzeit). -/
  vereinbarteStunden : Nat

/-- § 20 Abs 1 und 2 VBG: Ist die Herabsetzung zu vereinbaren? Ein „kann“ des BDG wird bei Vorliegen der Voraussetzungen zur Pflicht. § 50a: insgesamt
    höchstens fünf Jahre, auch aus früheren Dienstverhältnissen, nicht unter 50 Prozent der Vollbeschäftigung; für Teilbeschäftigte nur, wenn das
    vereinbarte Ausmaß nicht steigt. @key p20/abs1/satz1 @key p20/abs1/z1 @key p20/abs1/z2 @key p20/abs1/s1 @key p20/abs2/satz1
    @key p20/abs2/satz2 -/
def zuVereinbaren (h : Herabsetzung) : Antragsfolge :=
  if h.grund = .p50a && (60 < h.bisherigeMonate50a + h.monate || h.stunden < 20) then .ausgeschlossen
  else if decide (h.vereinbarteStunden < 40) && decide (h.vereinbarteStunden < h.stunden) then .ausgeschlossen
  else match h.bdg with
    | .anspruch | .moeglich => .anspruch
    | w => w

/-- Muster: § 50a, BDG-Prüfung „möglich“, zwölf Monate, 30 Stunden, vollbeschäftigt. -/
def herabsetzungMuster : Herabsetzung :=
  { grund := .p50a, bdg := .moeglich, bisherigeMonate50a := 0, monate := 12, stunden := 30, vereinbarteStunden := 40 }

/-- Befund: Nach § 50a geht nie eine Herabsetzung, mit der die fünf Jahre insgesamt überschritten werden. -/
theorem vbg_herabsetzung_hoechstens_fuenf_jahre (h : Herabsetzung) (g : h.grund = .p50a) (d : 60 < h.bisherigeMonate50a + h.monate) :
    zuVereinbaren h = .ausgeschlossen := by
  simp [zuVereinbaren, g, d]

/-- Beispiele (Grenzen beidseitig): genau 60 Monate gehen, 61 nicht; 20 Stunden gehen, 19 nicht; Fünf-Jahres-Grenze nicht bei § 50b; Teilbeschäftigte mit 24
    Stunden dürfen auf 24, nicht auf 25; ausgeschlossen und offen bleiben. -/
example : zuVereinbaren herabsetzungMuster = .anspruch ∧ zuVereinbaren { herabsetzungMuster with bisherigeMonate50a := 48 } = .anspruch ∧
    zuVereinbaren { herabsetzungMuster with bisherigeMonate50a := 49 } = .ausgeschlossen ∧
    zuVereinbaren { herabsetzungMuster with stunden := 20 } = .anspruch ∧ zuVereinbaren { herabsetzungMuster with stunden := 19 } = .ausgeschlossen ∧
    zuVereinbaren { herabsetzungMuster with grund := .p50b, bisherigeMonate50a := 49 } = .anspruch ∧
    zuVereinbaren { herabsetzungMuster with grund := .p50e, stunden := 19 } = .anspruch ∧
    zuVereinbaren { herabsetzungMuster with stunden := 24, vereinbarteStunden := 24 } = .anspruch ∧
    zuVereinbaren { herabsetzungMuster with stunden := 25, vereinbarteStunden := 24 } = .ausgeschlossen ∧
    zuVereinbaren { herabsetzungMuster with bdg := .ausgeschlossen } = .ausgeschlossen ∧
    zuVereinbaren { herabsetzungMuster with bdg := .offen } = .offen ∧
    zuVereinbaren { herabsetzungMuster with stunden := 40, vereinbarteStunden := 39 } = .ausgeschlossen ∧ zuVereinbaren { herabsetzungMuster with bdg := .anspruch } = .anspruch := by
  decide

/-- § 20 Abs 2 Satz 2: Während der Herabsetzung tritt sie an die Stelle einer anderen Teilbeschäftigung; die maßgeblichen Wochenstunden.
    @key p20/abs2/satz2 -/
def massgeblicheStunden (andereTeilbeschaeftigung : Nat) (herabgesetzt : Option Nat) : Nat := herabgesetzt.getD andereTeilbeschaeftigung

example : massgeblicheStunden 24 none = 24 ∧ massgeblicheStunden 40 (some 30) = 30 := by decide

/-- § 20 Abs 4 Z 1 VBG mit § 48 Abs 3a, 3b BDG: Übertragbares Gleitzeitguthaben bei abgegoltenen Mehrleistungen; die Stunden sinken bei jeder Art von
    Teilbeschäftigung (`wochenstunden`). @key p20/abs4/satz1 @key p20/abs4/z1 -/
def uebertragbar (art : AustrianLawLean.BDG.Dienstzeit.Mehrleistungsabgeltung) (guthabenSekunden wochenstunden : Nat) : Nat :=
  AustrianLawLean.BDG.Dienstzeit.uebertragbarSekunden art guthabenSekunden wochenstunden

example : uebertragbar .zulage 54000 20 = 34200 ∧ uebertragbar .fixgehalt 54000 40 = 0 := by decide

/-! ## Sabbatical (§ 20a) -/

/-- Angaben zum Sabbatical. -/
structure Sabbatical where
  /-- Dauer der Freistellung in Monaten. -/
  freistellungMonate : Nat
  /-- Rahmenzeit in vollen Jahren. -/
  rahmenJahre : Nat
  /-- Dienstleistungszeit vor dem Antritt in Monaten. -/
  monateVorAntritt : Nat
  /-- Monate im Bundesdienst. -/
  bundesdienstMonate : Nat
  /-- Wichtige dienstliche Gründe stehen entgegen. -/
  gruendeEntgegen : Wertung
  /-- Für die Freistellung wird voraussichtlich eine Vertretung erforderlich. -/
  vertretungErforderlich : Bool
  /-- Gewährleistet ist eine Vertretung durch vorhandene oder befristet aufzunehmende Bundesbedienstete. -/
  vertretungGesichert : Bool

/-- Nötige Dienstleistungszeit in Monaten vor dem Antritt. @key p20a/abs3/satz1 -/
def mindestVorlauf (rahmenJahre : Nat) : Nat := if rahmenJahre ≤ 3 then 12 else 24

/-- § 20a Abs 1 bis 3 VBG: Kann das Sabbatical vereinbart werden? `moeglich`: ja, mit Vereinbarung. @key p20a/abs1/satz1 @key p20a/abs1/z1
    @key p20a/abs1/z2 @key p20a/abs2/satz2 -/
def sabbatical (s : Sabbatical) : Antragsfolge :=
  if s.freistellungMonate < 6 || 12 < s.freistellungMonate || s.rahmenJahre < 2 || 5 < s.rahmenJahre then .ausgeschlossen
  else if s.bundesdienstMonate < 60 || s.monateVorAntritt < mindestVorlauf s.rahmenJahre then .ausgeschlossen
  -- Die Freistellung liegt innerhalb der Rahmenzeit (Abs 1).
  else if 12 * s.rahmenJahre < s.monateVorAntritt + s.freistellungMonate then .ausgeschlossen
  else if s.vertretungErforderlich && !s.vertretungGesichert then .ausgeschlossen
  else match s.gruendeEntgegen with
    | .ja => .ausgeschlossen
    | .nein => .moeglich
    | .offen => .offen

/-- Muster: zwölf Monate in drei Jahren, Antritt nach zwölf Monaten, sechs Jahre Bundesdienst. -/
def sabbaticalMuster : Sabbatical :=
  { freistellungMonate := 12, rahmenJahre := 3, monateVorAntritt := 12, bundesdienstMonate := 72, gruendeEntgegen := .nein,
    vertretungErforderlich := false, vertretungGesichert := false }

/-- Befund: Ohne fünf Jahre im Bundesdienst ist kein Sabbatical möglich. -/
theorem vbg_sabbatical_ohne_fuenf_jahre_bundesdienst_nie (s : Sabbatical) (h : s.bundesdienstMonate < 60) : sabbatical s = .ausgeschlossen := by
  unfold sabbatical
  split
  · rfl
  · simp [h]

/-- Beispiele (Grenzen beidseitig). -/
example : sabbatical sabbaticalMuster = .moeglich ∧ sabbatical { sabbaticalMuster with freistellungMonate := 5 } = .ausgeschlossen ∧
    sabbatical { sabbaticalMuster with freistellungMonate := 6 } = .moeglich ∧ sabbatical { sabbaticalMuster with freistellungMonate := 13 } = .ausgeschlossen ∧
    sabbatical { sabbaticalMuster with rahmenJahre := 1 } = .ausgeschlossen ∧ sabbatical { sabbaticalMuster with rahmenJahre := 2 } = .moeglich ∧
    sabbatical { sabbaticalMuster with rahmenJahre := 5, monateVorAntritt := 24 } = .moeglich ∧
    sabbatical { sabbaticalMuster with rahmenJahre := 6, monateVorAntritt := 24 } = .ausgeschlossen ∧
    sabbatical { sabbaticalMuster with rahmenJahre := 4, monateVorAntritt := 23 } = .ausgeschlossen ∧
    sabbatical { sabbaticalMuster with monateVorAntritt := 11 } = .ausgeschlossen ∧
    sabbatical { sabbaticalMuster with monateVorAntritt := 24 } = .moeglich ∧ sabbatical { sabbaticalMuster with monateVorAntritt := 25 } = .ausgeschlossen ∧
    sabbatical { sabbaticalMuster with bundesdienstMonate := 60 } = .moeglich ∧ sabbatical { sabbaticalMuster with bundesdienstMonate := 59 } = .ausgeschlossen ∧
    sabbatical { sabbaticalMuster with vertretungErforderlich := true } = .ausgeschlossen ∧
    sabbatical { sabbaticalMuster with vertretungErforderlich := true, vertretungGesichert := true } = .moeglich ∧
    sabbatical { sabbaticalMuster with gruendeEntgegen := .ja } = .ausgeschlossen ∧
    sabbatical { sabbaticalMuster with gruendeEntgegen := .offen } = .offen := by decide

/-- § 20a Abs 5 VBG: Vorzeitige Beendigung auf Ansuchen. @key p20a/abs5 -/
def sabbaticalBeendigungAufAnsuchen (ansuchen : Bool) (interessenEntgegen : Wertung) : Antragsfolge :=
  if !ansuchen then .ausgeschlossen
  else match interessenEntgegen with
    | .ja => .ausgeschlossen
    | .nein => .moeglich
    | .offen => .offen

example : sabbaticalBeendigungAufAnsuchen false .nein = .ausgeschlossen ∧ sabbaticalBeendigungAufAnsuchen true .nein = .moeglich ∧
    sabbaticalBeendigungAufAnsuchen true .ja = .ausgeschlossen ∧ sabbaticalBeendigungAufAnsuchen true .offen = .offen := by decide

/-- Anlass, mit dem das Sabbatical endet (§ 20a Abs 6). -/
inductive Anlass where
  | karenzurlaubOderKarenz
  | fruehkarenzurlaub
  | gaenzlicheDienstfreistellung
  | praesenzAusbildungsZivildienst
  | suspendierung
  | unentschuldigteAbwesenheit
  | beschaeftigungsverbotMschg
  | sonstiges
  deriving DecidableEq, Repr

/-- § 20a Abs 6 VBG: Endet das Sabbatical? Nur bei den genannten Anlässen und sobald feststeht, dass er länger als einen Monat dauert.
    @key p20a/abs6/satz1 @key p20a/abs6/z1 @key p20a/abs6/z2 @key p20a/abs6/z3 @key p20a/abs6/z4 @key p20a/abs6/z5 @key p20a/abs6/z6
    @key p20a/abs6/s1 -/
def sabbaticalEndet (a : Anlass) (laengerAlsEinMonatSteht : Bool) : Bool :=
  laengerAlsEinMonatSteht && a != .fruehkarenzurlaub && a != .sonstiges

example : sabbaticalEndet .karenzurlaubOderKarenz true = true ∧ sabbaticalEndet .fruehkarenzurlaub true = false ∧
    sabbaticalEndet .gaenzlicheDienstfreistellung true = true ∧ sabbaticalEndet .praesenzAusbildungsZivildienst true = true ∧
    sabbaticalEndet .suspendierung true = true ∧ sabbaticalEndet .unentschuldigteAbwesenheit true = true ∧
    sabbaticalEndet .beschaeftigungsverbotMschg true = true ∧ sabbaticalEndet .sonstiges true = false ∧
    sabbaticalEndet .karenzurlaubOderKarenz false = false := by decide

/-! ## Bezüge während des Sabbaticals (§ 20b) -/

/-- § 20b Abs 1 VBG: Monatsentgelt in der Rahmenzeit: Anteil der Dienstleistungszeit (`rahmenMonate - freistellungMonate`), kaufmännisch gerundet.
    @key p20b/abs1/satz1 @key p20b/abs1/z1 @key p20b/abs1/z2 -/
def sabbaticalEntgelt (monatsentgelt rahmenMonate freistellungMonate : Nat) : Nat :=
  AustrianLawLean.VBG.Entlohnung.teilentgelt monatsentgelt (rahmenMonate - freistellungMonate) rahmenMonate

example : sabbaticalEntgelt 300000 36 12 = 200000 ∧ sabbaticalEntgelt 300000 60 12 = 240000 := by decide

/-- § 20b Abs 2 VBG: Nebengebühren, Vergütungen und Abgeltungen: in der Dienstleistungszeit wie ohne Sabbatical, während der Freistellung keine
    (Kinderzuschuss und Jubiläumszuwendung bleiben, `kinderzuschussOderJubilaeum`). @key p20b/abs2/satz1 @key p20b/abs2/satz2 -/
def nebengebuehrWaehrend (freistellung kinderzuschussOderJubilaeum : Bool) (ohneSabbatical : Nat) : Nat :=
  if freistellung && !kinderzuschussOderJubilaeum then 0 else ohneSabbatical

example : nebengebuehrWaehrend false false 500 = 500 ∧ nebengebuehrWaehrend true false 500 = 0 ∧ nebengebuehrWaehrend true true 500 = 500 := by decide

/-- § 20b Abs 3 Satz 1: Höchstens gebührt das Entgelt nach dem Beschäftigungsausmaß; das Rahmenzeitentgelt bei möglichst gleichmäßiger Aufteilung
    (die Verteilung selbst ist Eingabe `aufgeteilt`). @key p20b/abs3/satz1 -/
def entgeltBeiWechselndemAusmass (aufgeteilt nachAusmass : Nat) : Nat := min aufgeteilt nachAusmass

example : entgeltBeiWechselndemAusmass 200000 150000 = 150000 ∧ entgeltBeiWechselndemAusmass 100000 150000 = 100000 := by decide

/-- § 20b Abs 3 Satz 2 und 3, Abs 4 und 5 VBG: Abrechnung bei vorzeitigem Ende: Forderung des Bundes in Cent (das Ausgezahlte abzüglich der für die
    tatsächlich erbrachte Dienstleistung gebührenden Bezüge, **Lesart**). Keine Forderung bei nahtlosem Übertritt in ein öffentlich-rechtliches
    Dienstverhältnis. Gutgläubiger Verbrauch ist nie ein Einwand. @key p20b/abs3/satz2 @key p20b/abs3/satz3 @key p20b/abs4/satz1
    @key p20b/abs4/satz3 @key p20b/abs5/satz1 -/
def bundesforderung (monatsentgelt ausgezahltJeMonat abgelaufenMonate dienstleistungsMonate : Nat) (nahtlosBeamtin : Bool) : Nat :=
  if nahtlosBeamtin then 0 else ausgezahltJeMonat * abgelaufenMonate - monatsentgelt * dienstleistungsMonate

/-- Beispiele: Zwölf Monate gedient bei 2 000 statt 3 000 Euro, dann Ende: nichts zurückzufordern (der Bund schuldet nach). Nach 24 Monaten Dienst
    und sechs Monaten Freistellung bei 2 000 Euro: 60 000 ausgezahlt, 72 000 verdient, keine Forderung; nach zwölf Dienst- und zwölf Freimonaten: 12 000 Euro. -/
example : bundesforderung 300000 200000 12 12 false = 0 ∧ bundesforderung 300000 200000 30 24 false = 0 ∧
    bundesforderung 300000 200000 24 12 false = 1200000 ∧ bundesforderung 300000 200000 24 12 true = 0 := by decide

/-- § 20b Abs 4 Satz 4: Stundung bei Karenz ohne Bezüge auf Antrag, bis zum Wiederantritt des Dienstes. @key p20b/abs4/satz4 -/
def stundungBisWiederantritt (karenzOhneBezuege antrag : Bool) : Bool := karenzOhneBezuege && antrag

example : stundungBisWiederantritt true true = true ∧ stundungBisWiederantritt true false = false ∧ stundungBisWiederantritt false true = false := by decide

/-! ## Wiedereingliederungsteilzeit (§ 20c) -/

/-- Angaben zur Vereinbarung einer Wiedereingliederungsteilzeit. -/
structure Wiedereingliederung where
  /-- Ununterbrochene Dienstverhinderung wegen Unfall oder Krankheit in Tagen. -/
  verhinderungTage : Nat
  /-- Dauer des Dienstverhältnisses in Monaten (ununterbrochen). -/
  dienstMonate : Nat
  /-- Schriftliche Vereinbarung. -/
  schriftlich : Bool
  /-- Ursprüngliche regelmäßige Wochendienstzeit in Stunden. -/
  urspruenglich : Nat
  /-- Vereinbarte Wochendienstzeit in Stunden. -/
  vereinbart : Nat
  /-- Dauer in Monaten. -/
  monate : Nat
  /-- Tag des Endes der Dienstverhinderung. -/
  endeVerhinderung : Datum
  /-- Tag des Antritts. -/
  antritt : Datum
  /-- Bestätigung der Dienstfähigkeit ab Beginn. -/
  dienstfaehig : Bool
  /-- Beratung beider Seiten im Case Management. -/
  beratung : Bool
  /-- Alle drei (Bedienstete, Dienstgeber, Arbeitsmedizin) stimmen nachweislich zu (Beratung darf dann entfallen). -/
  alleStimmenZu : Bool
  /-- Während der Teilzeit im Kalendermonat gebührendes Monatsentgelt in Cent. -/
  monatsentgelt : Nat
  /-- Geringfügigkeitsgrenze nach § 5 Abs 2 ASVG in Cent. -/
  geringfuegigkeit : Nat
  /-- Zustellung der Bewilligung des Wiedereingliederungsgeldes (§ 143d ASVG). -/
  bewilligungZugestellt : Datum

/-- § 20c Abs 1 VBG: Ob die Wiedereingliederungsteilzeit vereinbart werden kann: Verhinderung mindestens sechs Wochen, Dienstverhältnis drei Monate,
    Herabsetzung um ein Viertel bis zur Hälfte, ein bis sechs Monate, Antritt binnen einem Monat und erst am Tag nach Zustellung der Bewilligung, mindestens
    12 Stunden, Entgelt über der Geringfügigkeitsgrenze, Bestätigung und Beratung oder Zustimmung aller. @key p20c/abs1/satz1 @key p20c/abs1/satz2
    @key p20c/abs1/satz4 @key p20c/abs1/satz5 @key p20c/abs1/z1 @key p20c/abs1/z2/satz1 @key p20c/abs1/z2/satz2 @key p20c/abs1/s1/satz3 -/
def wiedereingliederung (w : Wiedereingliederung) : Bool :=
  decide (42 ≤ w.verhinderungTage) && decide (3 ≤ w.dienstMonate) && w.schriftlich &&
  decide (4 * w.vereinbart ≤ 3 * w.urspruenglich) && decide (w.urspruenglich ≤ 2 * w.vereinbart) &&
  decide (1 ≤ w.monate) && decide (w.monate ≤ 6) && w.antritt.le (w.endeVerhinderung.plusMonate 1) && decide (12 ≤ w.vereinbart) &&
  decide (w.geringfuegigkeit < w.monatsentgelt) && w.dienstfaehig && (w.beratung || w.alleStimmenZu) && w.bewilligungZugestellt.lt w.antritt

/-- Muster: 42 Tage verhindert, drei Monate im Dienst, 40 auf 30 Stunden für sechs Monate. -/
def wiedereingliederungMuster : Wiedereingliederung :=
  { verhinderungTage := 42, dienstMonate := 3, schriftlich := true, urspruenglich := 40, vereinbart := 30, monate := 6,
    endeVerhinderung := ⟨2027, 2, 28⟩, antritt := ⟨2027, 3, 28⟩, dienstfaehig := true, beratung := true, alleStimmenZu := false,
    monatsentgelt := 200000, geringfuegigkeit := 55110, bewilligungZugestellt := ⟨2027, 3, 27⟩ }

/-- Befund: Weniger als zwölf Wochenstunden sind nie zulässig. -/
theorem vbg_wiedereingliederung_unter_zwoelf_stunden_nie (w : Wiedereingliederung) (h : w.vereinbart < 12) : wiedereingliederung w = false := by
  have : ¬ (12 ≤ w.vereinbart) := by omega
  simp [wiedereingliederung, this]

/-- Beispiele (jede Voraussetzung, Grenzen beidseitig). -/
example : wiedereingliederung wiedereingliederungMuster = true ∧
    wiedereingliederung { wiedereingliederungMuster with verhinderungTage := 41 } = false ∧
    wiedereingliederung { wiedereingliederungMuster with dienstMonate := 2 } = false ∧
    wiedereingliederung { wiedereingliederungMuster with schriftlich := false } = false ∧
    wiedereingliederung { wiedereingliederungMuster with vereinbart := 31 } = false ∧
    wiedereingliederung { wiedereingliederungMuster with vereinbart := 20 } = true ∧
    wiedereingliederung { wiedereingliederungMuster with vereinbart := 19 } = false ∧
    wiedereingliederung { wiedereingliederungMuster with urspruenglich := 22, vereinbart := 11 } = false ∧
    wiedereingliederung { wiedereingliederungMuster with urspruenglich := 24, vereinbart := 12 } = true ∧
    wiedereingliederung { wiedereingliederungMuster with monate := 1 } = true ∧
    wiedereingliederung { wiedereingliederungMuster with monate := 0 } = false ∧
    wiedereingliederung { wiedereingliederungMuster with monate := 7 } = false ∧
    wiedereingliederung { wiedereingliederungMuster with antritt := ⟨2027, 3, 29⟩, bewilligungZugestellt := ⟨2027, 3, 27⟩ } = false ∧
    wiedereingliederung { wiedereingliederungMuster with bewilligungZugestellt := ⟨2027, 3, 28⟩ } = false ∧
    wiedereingliederung { wiedereingliederungMuster with monatsentgelt := 55110 } = false ∧
    wiedereingliederung { wiedereingliederungMuster with monatsentgelt := 55111 } = true ∧
    wiedereingliederung { wiedereingliederungMuster with dienstfaehig := false } = false ∧
    wiedereingliederung { wiedereingliederungMuster with beratung := false } = false ∧
    wiedereingliederung { wiedereingliederungMuster with beratung := false, alleStimmenZu := true } = true := by
  decide +kernel

/-- § 20c Abs 1 Satz 3: Einmalige Verlängerung um ein bis drei Monate, schriftlich, solange arbeitsmedizinisch zweckmäßig.
    @key p20c/abs1/satz3 -/
def verlaengerungMoeglich (zweckmaessig schonVerlaengert schriftlich : Bool) (monate : Nat) : Bool :=
  zweckmaessig && !schonVerlaengert && schriftlich && decide (1 ≤ monate) && decide (monate ≤ 3)

example : verlaengerungMoeglich true false true 1 = true ∧ verlaengerungMoeglich true false true 3 = true ∧ verlaengerungMoeglich true false true 4 = false ∧
    verlaengerungMoeglich true false true 0 = false ∧ verlaengerungMoeglich false false true 2 = false ∧ verlaengerungMoeglich true true true 2 = false ∧
    verlaengerungMoeglich true false false 2 = false := by decide

/-- § 20c Abs 1 Schlussteil Satz 4 und 5: Früheste vorzeitige Rückkehr: drei Wochen nach der schriftlichen Bekanntgabe, wenn die Zweckmäßigkeit
    nicht mehr besteht. @key p20c/abs1/s1/satz4 @key p20c/abs1/s1/satz5 -/
def rueckkehrFruehestens (zweckmaessig : Bool) (bekanntgabe : Datum) : Option Datum :=
  if zweckmaessig then none else some (bekanntgabe.plusTage 21)

example : rueckkehrFruehestens false ⟨2027, 4, 1⟩ = some ⟨2027, 4, 22⟩ ∧ rueckkehrFruehestens true ⟨2027, 4, 1⟩ = none := by decide +kernel

/-- § 20c Abs 2 Satz 2 bis 4: Eine Monatsverteilung ist zulässig, wenn das Monatsausmaß mindestens 30 Prozent der ursprünglichen Wochendienstzeit hat,
    der Durchschnitt eingehalten und keine Woche um mehr als zehn Prozent abweicht. Stunden in Zehntelstunden, `wochen` die Wochen des Monats.
    @key p20c/abs2/satz2 @key p20c/abs2/satz3 @key p20c/abs2/satz4 -/
def verteilungZulaessig (urspruenglichZehntel monatsAusmassZehntel : Nat) (wochenZehntel : List Nat) (durchschnittEingehalten : Bool) : Bool :=
  decide (3 * urspruenglichZehntel ≤ 10 * monatsAusmassZehntel) && durchschnittEingehalten &&
  wochenZehntel.all (fun w => decide (9 * monatsAusmassZehntel ≤ 10 * w) && decide (10 * w ≤ 11 * monatsAusmassZehntel))

/-- Beispiele: 400 Zehntelstunden ursprünglich; 120 sind genau 30 %, 119 nicht; eine Woche mit 110 % geht, mit 111 % nicht. -/
example : verteilungZulaessig 400 120 [120, 120] true = true ∧ verteilungZulaessig 400 119 [119] true = false ∧
    verteilungZulaessig 400 200 [220, 180] true = true ∧ verteilungZulaessig 400 200 [221] true = false ∧
    verteilungZulaessig 400 200 [179] true = false ∧ verteilungZulaessig 400 200 [200] false = false := by decide

/-- § 20c Abs 3 VBG: Während der Wiedereingliederungsteilzeit darf weder Mehrdienstleistung noch eine Änderung der Lage angeordnet werden.
    @key p20c/abs3 -/
def anordnungZulaessig (inWiedereingliederung mehrdienstOderLageaenderung : Bool) : Bool := !(inWiedereingliederung && mehrdienstOderLageaenderung)

example : anordnungZulaessig true true = false ∧ anordnungZulaessig true false = true ∧ anordnungZulaessig false true = true := by decide

/-- § 20c Abs 4: Höchstens zwei Änderungen nach Antritt, einvernehmlich. @key p20c/abs4 -/
def weitereAenderungZulaessig (bisherigeAenderungen : Nat) (einvernehmen : Bool) : Bool := einvernehmen && decide (bisherigeAenderungen < 2)

example : weitereAenderungZulaessig 1 true = true ∧ weitereAenderungZulaessig 2 true = false ∧ weitereAenderungZulaessig 0 false = false := by decide

/-- § 20c Abs 5: Bei Entziehung des Wiedereingliederungsgeldes endet die Teilzeit mit dem folgenden Tag. @key p20c/abs5 -/
def endetNachEntziehung (entziehung : Datum) : Datum := entziehung.plusTage 1

example : endetNachEntziehung ⟨2027, 6, 30⟩ = ⟨2027, 7, 1⟩ := by decide +kernel

/-- § 20c Abs 6: Entgelt während der Teilzeit wie bei Teilbeschäftigung, bei abweichender Verteilung nach dem durchschnittlichen Ausmaß; Übergenüsse aus
    vorzeitigem Ende sind nicht zurückzufordern. @key p20c/abs6/satz1 @key p20c/abs6/satz2 -/
def entgeltWiedereingliederung (monatsentgelt durchschnittStunden vollStunden : Nat) : Nat :=
  AustrianLawLean.VBG.Entlohnung.teilentgelt monatsentgelt durchschnittStunden vollStunden

example : entgeltWiedereingliederung 300000 20 40 = 150000 ∧ entgeltWiedereingliederung 300000 30 40 = 225000 := by decide

/-- § 20c Abs 6 Satz 3: Rückforderung eines Übergenusses aus vorzeitiger Beendigung. @key p20c/abs6/satz3 -/
def uebergenussZurueckzufordern (ausVorzeitigerBeendigung : Bool) (uebergenuss : Nat) : Nat := if ausVorzeitigerBeendigung then 0 else uebergenuss

example : uebergenussZurueckzufordern true 5000 = 0 ∧ uebergenussZurueckzufordern false 5000 = 5000 := by decide

/-- § 20c Abs 8: Bei Beschäftigungsverbot, Karenz oder Wehr- oder Zivildienst während der Teilzeit ist die Vereinbarung unwirksam. @key p20c/abs8 -/
def vereinbarungUnwirksam (mschgVerbot karenz praesenzAusbildungsZivildienst : Bool) : Bool := mschgVerbot || karenz || praesenzAusbildungsZivildienst

example : vereinbarungUnwirksam true false false = true ∧ vereinbarungUnwirksam false true false = true ∧ vereinbarungUnwirksam false false true = true ∧
    vereinbarungUnwirksam false false false = false := by decide

/-! ## Teilpension (§ 20d) -/

/-- § 20d Abs 1 VBG: Herabsetzung auf 25, 50 oder 75 Prozent zur Teilpension: Voraussetzungen nach § 4a Abs 1 Z 1 APG und dienstliches Interesse,
    schriftlich. @key p20d/abs1/satz1 @key p20d/abs1/z1 @key p20d/abs1/z2 -/
def teilpension (prozent : Nat) (apgVoraussetzungen : Wertung) (dienstlichesInteresse : Wertung) (schriftlich : Bool) : Antragsfolge :=
  if !(prozent = 25 || prozent = 50 || prozent = 75) || !schriftlich then .ausgeschlossen
  else match apgVoraussetzungen.und dienstlichesInteresse with
    | .ja => .moeglich
    | .nein => .ausgeschlossen
    | .offen => .offen

example : teilpension 25 .ja .ja true = .moeglich ∧ teilpension 50 .ja .ja true = .moeglich ∧ teilpension 75 .ja .ja true = .moeglich ∧
    teilpension 60 .ja .ja true = .ausgeschlossen ∧ teilpension 50 .ja .ja false = .ausgeschlossen ∧ teilpension 50 .nein .ja true = .ausgeschlossen ∧
    teilpension 50 .ja .nein true = .ausgeschlossen ∧ teilpension 50 .offen .ja true = .offen ∧ teilpension 50 .ja .offen true = .offen := by decide

/-- § 20d Abs 2 und 3: Ende mit Antritt der Pension für den fortgeführten Teil oder vorzeitigem Wegfall der Teilpension; bestehende andere
    Herabsetzungen enden mit dem Beginn; das Ausmaß ist nicht änderbar. 
    @key p20d/abs2 -/
def teilpensionEndet (antrittPensionFortgefuehrterTeil wegfallTeilpension : Bool) : Bool := antrittPensionFortgefuehrterTeil || wegfallTeilpension

example : teilpensionEndet true false = true ∧ teilpensionEndet false true = true ∧ teilpensionEndet false false = false := by decide

/-- § 20d Abs 3: andere Herabsetzungen enden mit Beginn, das Ausmaß ist fest: Wochenstunden einer Teilpensionsvereinbarung. -/
def teilpensionStunden (prozent : Nat) : Nat := AustrianLawLean.BDG.Teilzeit.teilpensionStunden prozent

example : teilpensionStunden 25 = 10 ∧ teilpensionStunden 75 = 30 := by decide

end AustrianLawLean.VBG.Dienstzeit
