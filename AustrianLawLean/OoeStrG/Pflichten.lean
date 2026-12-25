import AustrianLawLean.OoeStrG.Anrainer
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Straßengesetz 1991: Anschlüsse, Anrainerpflichten, Enteignung und Entschädigung (§§ 20, 21, 35 bis 38a)

Fassung: RIS, Landesrecht Oberösterreich, Stichtag 25. Dezember 2026 (CC BY 4.0), Gesetzesnummer 10000313. Geltende Dokumente: § 20
`LOO40024698`, § 35 `LOO40024703`, § 36 `LOO40024704`, § 38 `LOO40024705` (gültig ab 1. 2. 2024), § 37 `LOO12007999` (ab 24. 7. 1997),
§ 21 `LOO12004008` (ab 1. 8. 1991), § 38a `LOO40014633` (ab 1. 1. 2014).
Zitate (RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000313):
* **§ 20 Abs 4:** „Die Beseitigung entgegen dieser Vorschriften vorgenommener Anschlüsse ist dem Eigentümer der angeschlossenen Grundstücke bzw. der Gemeinde, die an eine Verkehrsfläche des Landes angeschlossen hat, über Antrag der Straßenverwaltung von der Behörde mit Bescheid aufzutragen.“
* **§ 21 Abs 1:** „Die Wasserableitung, insbesondere von Abwässern oder Brunnenüberwässern oder von Drainagewässern, auf eine öffentliche Straße ist verboten; § 7 bleibt unberührt.“
* **§ 21 Abs 2:** „Das Einackern der Straßengräben ist verboten.“
* **§ 21 Abs 3:** „Die Eigentümer von Grundstücken, die in einem Abstand bis zu 50 Meter neben einer öffentlichen Straße liegen, sind verpflichtet, den freien, nicht gesammelten Abfluß des Wassers von der Straße und die Ablagerung des im Zuge der Schneeräumung von der Straße entlang ihrer Grundstücke entfernten Schneeräumgutes auf ihrem Grund ohne Anspruch auf Entschädigung zu dulden.“
* **§ 36 Abs 1:** „der erforderlichen Grundbuchsauszüge, die nicht älter als drei Monate sind, bei der Behörde anzusuchen.“
* **§ 36 Abs 3:** „so sind über Antrag des Eigentümers die nicht mehr zweckmäßig nutzbaren Reste miteinzulösen.“
* **§ 37 Abs 2:** „Wird dem Enteigneten durch die Enteignung der Hauptwohnsitz entzogen, so ist die  Entschädigung unter Berücksichtigung des Abs. 1 zumindest so zu bemessen, daß ihm der Erwerb einer nach Größe und Ausstattung ausreichend vergleichbaren Wohngelegenheit ermöglicht wird.“
* **§ 38 Abs 4:** „Beantragen sie innerhalb von drei Monaten die Wiederherstellung ihrer Rechte, sind ihnen diese in sinngemäßer Anwendung der Abs. 2, 3, 6 und 7, auch hinsichtlich des Rückersatzes der empfangenen Entschädigung, im Rückübereignungsbescheid zuzuerkennen.“
* **§ 38a Abs 2:** „Die Behörde hat jedoch auf Antrag der beschwerdeführenden Partei die aufschiebende Wirkung mit Bescheid zuzuerkennen, wenn dem nicht zwingende öffentliche Interessen entgegenstehen“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 25. 12. 2026 (`LStG OÖ 1991`): § 20 6 Treffer, § 21 2, § 37 3 (alle gesehen), § 35 83 und § 36 130 (nicht
durchgesehen; die jüngsten betreffen Bewilligung und Parteistellung). OGH, VfGH und Entscheidungstexte nicht abgefragt.

* VwGH 7. 8. 2013, 2013/06/0108 (ECLI:AT:VWGH:2013:2013060108.X04): »Ein Antragsrecht für Anrainer hinsichtlich der Unterlassung der Ableitung von Oberflächenwässern ist weder
  dieser noch einer anderen Bestimmung des OÖ LStG 1991 zu entnehmen.« Daher hat `ableitungsauftrag` nur den Antrag der Straßenverwaltung.
* VwGH 24. 8. 2011, 2011/06/0091 (ECLI:AT:VWGH:2011:2011060091.X01): § 20 nennt keinen Antrag, setzt ihn aber voraus: »Jedenfalls bedarf es über den Antrag an die Straßenverwaltung hinaus eines weiteren Antrages an die Straßenbehörde, um das Verfahren gemäß § 20 Abs. 4 leg. cit. in Gang zu bringen.«
  Daher die Eingabe `antragAnBehoerde` in `behoerdeEntscheidet` (`anschluss_braucht_eigenen_antrag`).

## Geltungsbeginn

Modelliert ist der Stand 25. 12. 2026. §§ 20, 35, 36, 38 gelten in dieser Fassung seit 1. 2. 2024 (LGBl. Nr. 13/2024); die Vorfassung
von § 36 hatte ein Gerichtsverfahren über die Entschädigungshöhe, die Vorfassung von § 38 eine Frist von drei Jahren. § 37 heißt seit
LGBl. Nr. 82/1997 ‚Hauptwohnsitz‘. Verfahren, die beim Inkrafttreten dieser Novelle anhängig waren, sind nach der bisherigen Rechtslage
abzuschließen (Art II Abs 3 LGBl. Nr. 82/1997); der Stichtag in `entschaedigungCentAm` ist daher der Tag der Einleitung des Verfahrens. Die Funktionen mit Stichtag sagen vor dem jeweiligen Beginn `none`.

## Befunde

* **Die Ableitung von Wasser auf eine öffentliche Straße ist verboten (§ 21 Abs 1); unberührt bleibt nur die Sondernutzung nach § 7, und wie weit sie eine
  Ableitung deckt, bleibt offen (`ableitung_verboten`).**
* **Bei Entzug des Hauptwohnsitzes ist die Entschädigung nie niedriger als das Nötige für vergleichbaren Wohnraum
  (`hauptwohnsitz_mindestens`); ohne Entzug bleibt es bei der Schadloshaltung.**
* **Das Aufstellen von Schneezäunen ist ohne Entschädigung zu dulden, Schäden dadurch sind aber zu vergüten (`schneezaun_schaden_wird_verguetet`).**

## Nicht modelliert

* @nicht-modelliert 10000313/p35/abs1: Zwecke der Enteignung; ob eine Fläche darunterfällt, ist Tatsachenfrage, und Satz 3 (nur nach Maßgabe der Bewilligung nach § 32) verweist auf ein nicht modelliertes Verfahren
* @nicht-modelliert 10000313/p35/abs2: Zulässigkeit eines Einwands ohne eigene Rechtsfolge zum Rechnen
* @nicht-modelliert 10000313/p35/abs4: Bestimmung des Enteignungsgegners, Tatsachenfrage nach Rechten am Gegenstand
* @nicht-modelliert 10000313/p36/abs2: Verfahren unter sinngemäßer Anwendung des EisbEG, dessen Regeln nicht modelliert sind
* @nicht-modelliert 10000313/p36/abs4: Höhe der Entschädigung nach Gutachten und §§ 4 bis 8 EisbEG
* @nicht-modelliert 10000313/p37/abs2/satz2: Rücksicht auf die Wohnversorgung der Bestandnehmer und sonstigen Nutzungsberechtigten, Wertung ohne Maß
* @nicht-modelliert 10000313/p37/abs2/satz3-4: Novellenvermerk des RIS (‚Anm‘), kein Normtext
* @nicht-modelliert 10000313/p38a/abs3: Beschwerde gegen den Bescheid nach Abs 2 ohne aufschiebende Wirkung, Verfahrensregel zu Abs 2
* § 20 Abs 4 Sätze 1 und 2 (Auflagen, Parteistellung), Abs 5 außer dem Kostenträger.
* Die Reichweite des § 7-Vorbehalts in § 21 Abs 1, § 35 Abs 2 (Einwand des fehlenden öffentlichen Interesses),
  Abs 4 (wer zu enteignen ist), § 36 Abs 2 und 4 (Verfahren, Sachverständige, Beschwerde), § 38 Abs 7 Sätze 2 (Grundbuch), § 38a Abs 3.
* Höhe jeder Entschädigung; § 37 Abs 1 nur in den beiden Ausschlüssen und im Restgrundstück.
-/

-- Modultabelle: §§ 20, 21, 35 bis 38a Oö. StrG 1991 (Ableitungsverbot, Pflügen, Duldung bis 50 m, Enteignung, Hauptwohnsitz, Nebenberechtigte, aufschiebende Wirkung) | `ableitung_verboten`, `hauptwohnsitz_mindestens`, `schneezaun_schaden_wird_verguetet`

namespace AustrianLawLean.OoeStrG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Geltungsbeginn der §§ 20, 35, 36, 38 (LGBl. Nr. 13/2024). -/
def giltAb : Datum := ⟨2024, 2, 1⟩

/-- Geltungsbeginn des § 37 in der heutigen Fassung. -/
def giltAb37 : Datum := ⟨1997, 7, 24⟩

/-- Geltungsbeginn des § 38a. -/
def giltAb38a : Datum := ⟨2014, 1, 1⟩

/-! ## § 20: Anschlüsse -/

/-- **§ 20 Abs 4 Satz 1**: Wird die Zustimmung nach den Abs 1 bis 3 nicht erteilt, entscheidet über die Zulässigkeit die Behörde.
    Das Modell sagt nur, ob das Verfahren in Gang kommt. Dazu braucht es nach VwGH 2011/06/0091 einen eigenen Antrag an die Behörde
    (`antragAnBehoerde`); der Antrag an die Straßenverwaltung genügt nicht.
    @key 10000313/p20/abs4 -/
def behoerdeEntscheidet (zustimmungErteilt antragAnBehoerde : Bool) : Bool := !zustimmungErteilt && antragAnBehoerde

/-- **§ 20 Abs 4 Satz 3**: Beseitigungsauftrag für vorschriftswidrige Anschlüsse, auf Antrag der Straßenverwaltung.
    @key 10000313/p20/abs4 -/
def beseitigungsauftrag (vorschriftswidrig antrag : Bool) : Bool := vorschriftswidrig && antrag

/-- Wer trägt Bau- und Erhaltungskosten der Anschlüsse (§ 20 Abs 5)? -/
inductive Traeger where
  | gemeinde | grundeigentuemer
  deriving DecidableEq, Repr

/-- **§ 20 Abs 5** (§ 15 Abs 1 bleibt unberührt und ist nicht geprüft): Die Gemeinde, die an eine Verkehrsfläche des Landes angeschlossen hat, sonst der Grundeigentümer.
    @key 10000313/p20/abs5 -/
def anschlussKosten (gemeindeAnLandesflaeche : Bool) : Traeger := if gemeindeAnLandesflaeche then .gemeinde else .grundeigentuemer

/-! ## § 21: Sonstige Anrainerverpflichtungen -/

/-- **§ 21 Abs 1 Satz 1**: Die Wasserableitung auf eine öffentliche Straße ist verboten. § 7 (Sondernutzung mit schriftlicher Zustimmung)
    bleibt unberührt; wie weit eine solche Zustimmung eine Ableitung deckt, entscheidet der Wortlaut nicht: Besteht sie, `offen`, sonst `nein`.
    @key 10000313/p21/abs1 -/
def ableitungZulaessig (zustimmungNachP7 : Wertung) : Wertung :=
  match zustimmungNachP7 with
  | .nein => .nein
  | _ => .offen

/-- **§ 21 Abs 1 Satz 2**: Den Zustand beseitigt die Behörde auf Antrag der Straßenverwaltung auf Kosten des Verursachers.
    @key 10000313/p21/abs1 -/
def ableitungsauftrag (vorschriftswidrigerZustand antragStrassenverwaltung : Bool) : Bool :=
  vorschriftswidrigerZustand && antragStrassenverwaltung

/-- Wie ein Acker an der Straße bearbeitet wird. -/
inductive Pflug where
  /-- Gleichlaufend zur Straße. -/
  | gleichlaufend
  /-- Im Winkel zur Straße. -/
  | imWinkel
  deriving DecidableEq, Repr

/-- **§ 21 Abs 2**: Das Einackern der Straßengräben ist verboten (Satz 1). Innerhalb von 4 m vom Straßenrand nur gleichlaufend, sofern nicht
    wegen der örtlichen Verhältnisse im Winkel gepflügt werden **muss** (Satz 2). `ja` heißt nur: Diese Regeln des Abs 2 sind eingehalten,
    nicht, dass das Pflügen sonst erlaubt ist.
    @key 10000313/p21/abs2 -/
def pflugRegelEingehalten (grabenEingeackert : Bool) (abstandCm : Nat) (art : Pflug) (oertlichNotwendig : Wertung) : Wertung :=
  if grabenEingeackert then .nein else if 400 < abstandCm || art == .gleichlaufend then .ja else oertlichNotwendig

/-- **§ 21 Abs 3 und 4**: Gilt die Duldungspflicht? Für Grundstücke bis zu 50 m neben der öffentlichen Straße (der Abstand von genau 50 m
    zählt, „bis zu“).
    @key 10000313/p21/abs3
    @key 10000313/p21/abs4/satz1 -/
def duldungspflichtig (abstandCm : Nat) : Bool := decide (abstandCm ≤ 5000)

/-- **§ 21 Abs 3 und 4**: Für das Dulden selbst gibt es keine Entschädigung; vergütet werden nur Schäden an den Grundstücken als Folge der
    Vorkehrungen (Abs 4 Satz 2). Ergebnis in Cent.
    @key 10000313/p21/abs4/satz2 -/
def vergueteterSchadenCent (folgeDerVorkehrung : Bool) (schadenCent : Nat) : Nat := if folgeDerVorkehrung then schadenCent else 0

/-! ## §§ 35 und 36: Enteignung -/

/-- **§ 35 Abs 3**: Tatbestand für die Enteignung zur Beseitigung: Bauwerke gegen § 18, die die gefahrlose Benützbarkeit **wesentlich**
    beeinträchtigen und zur Zeit der Errichtung keinen straßenrechtlichen Bestimmungen widersprachen. `ja` heißt nur: Der Tatbestand
    ist erfüllt; die Enteignung „kann“ dann in Anspruch genommen werden (§ 36 bleibt zu prüfen).
    @key 10000313/p35/abs3 -/
def tatbestandAbs3 (widersprichtP18 widersprachBeiErrichtung : Bool) (wesentlich : Wertung) : Wertung :=
  if widersprichtP18 && !widersprachBeiErrichtung then wesentlich else .nein

/-- **§ 36 Abs 1 Satz 1**: Die Grundbuchsauszüge im Antrag dürfen nicht älter als drei Monate sein. Gezählt vom Auszug zum Antrag; fällt
    das rechnerische Ende auf einen freien Tag, ist der nächste Werktag `offen`. `none` vor dem Geltungsbeginn.
    @key 10000313/p36/abs1 -/
def auszugAktuell (auszug antrag : Datum) : Option Wertung :=
  if antrag.lt giltAb || auszug.jahr < 2000 || antrag.lt auszug then none else some (rechtzeitigMitOderOhneVerschiebung (auszug.plusMonate 3) antrag)

/-- **§ 36 Abs 1 Satz 2**: Die Straßenverwaltung muss glaubhaft machen, erfolglos in offensichtlich geeigneter Weise eine privatrechtliche
    Vereinbarung versucht zu haben.
    @key 10000313/p36/abs1 -/
def einigungsversuchGenuegt (einigungVersucht : Wertung) (versuchErfolglos : Bool) : Wertung :=
  if versuchErfolglos then einigungVersucht else .nein

/-- **§ 36 Abs 3**: Bei Enteignung eines **Teiles** sind nicht mehr zweckmäßig nutzbare Reste über Antrag des Eigentümers miteinzulösen.
    @key 10000313/p36/abs3 -/
def restEinloesen (teilEnteignet antrag : Bool) (nichtZweckmaessigNutzbar : Wertung) : Wertung :=
  if teilEnteignet && antrag then nichtZweckmaessigNutzbar else .nein

/-! ## § 37: Entschädigung -/

/-- Die drei Posten bei der Bemessung nach § 37 Abs 1 (Cent). -/
structure Bemessung where
  /-- Vermögensrechtliche Nachteile ohne die beiden ausgeschlossenen Werte. -/
  nachteileCent : Nat
  /-- Wertverminderung eines verbleibenden Grundstücksrestes. -/
  restWertminderungCent : Nat
  /-- Wert der besonderen Vorliebe (bleibt außer Betracht). -/
  vorliebeCent : Nat
  /-- Werterhöhung durch die straßenbauliche Maßnahme (bleibt außer Betracht). -/
  werterhoehungCent : Nat
  deriving DecidableEq, Repr

/-- **§ 37 Abs 1**: Schadloshaltung ohne besondere Vorliebe und Werterhöhung, mit Bedacht auf die Wertminderung des Restes (hier: addiert).
    @key 10000313/p37/abs1 -/
def schadloshaltungCent (b : Bemessung) : Nat := b.nachteileCent + b.restWertminderungCent

/-- **§ 37 Abs 2 Satz 1**: Bei Entzug des Hauptwohnsitzes mindestens so viel, dass eine ausreichend vergleichbare Wohngelegenheit erworben
    werden kann (`wohnungCent`); Abs 1 bleibt berücksichtigt. Das Höhere der beiden ist eine **Lesart**; die Gegenlesart, die beide Posten
    addiert, gäbe nie weniger (`additive_lesart_nie_niedriger`).
    @key 10000313/p37/abs2/satz1 -/
def entschaedigungCent (b : Bemessung) (hauptwohnsitzEntzogen : Bool) (wohnungCent : Nat) : Nat :=
  if hauptwohnsitzEntzogen then max (schadloshaltungCent b) wohnungCent else schadloshaltungCent b

/-- `entschaedigungCent` mit Stichtag (Einleitung des Verfahrens): `none` vor dem 24. 7. 1997 (Art II Abs 3 LGBl. Nr. 82/1997). -/
def entschaedigungCentAm (tag : Datum) (b : Bemessung) (hauptwohnsitzEntzogen : Bool) (wohnungCent : Nat) : Option Nat :=
  if tag.lt giltAb37 then none else some (entschaedigungCent b hauptwohnsitzEntzogen wohnungCent)

/-! ## § 38 Abs 4 und 7, § 38a -/

/-- **§ 38 Abs 4**: Nebenberechtigte, deren Rechte durch die Enteignung erloschen sind, können binnen drei Monaten die Wiederherstellung
    beantragen, gezählt ab der Verständigung (`verstaendigt`; der Wortlaut nennt keinen Beginn, **Lesart**). `none` vor dem Geltungsbeginn
    und ohne erloschenes Recht (dann gibt es keinen Anspruch und keine Frist; das ist nicht „verspätet“).
    @key 10000313/p38/abs4 -/
def wiederherstellungRechtzeitig (rechtErloschen : Bool) (verstaendigt antrag : Datum) : Option Wertung :=
  if antrag.lt giltAb || verstaendigt.jahr < 2000 || !rechtErloschen then none
  else some (rechtzeitigMitOderOhneVerschiebung (verstaendigt.plusMonate 3) antrag)

/-- **§ 38 Abs 7 Satz 1**: Die früheren Rechte sind wiederhergestellt, wenn der Rückübereignungsbescheid rechtskräftig und der Rückersatz
    vollständig geleistet oder sichergestellt ist.
    @key 10000313/p38/abs7 -/
def rechteWiederhergestellt (rechtskraeftig geleistetOderSichergestellt : Bool) : Bool := rechtskraeftig && geleistetOderSichergestellt

/-- **§ 38a Abs 1**: Beschwerden nach Art 130 Abs 1 Z 1 B-VG haben keine aufschiebende Wirkung. **Abs 2**: Die Behörde hat sie auf Antrag
    zuzuerkennen, wenn keine zwingenden öffentlichen Interessen entgegenstehen und der Vollzug für die beschwerdeführende Partei ein
    unverhältnismäßiger Nachteil wäre.
    @key 10000313/p38a/abs1
    @key 10000313/p38a/abs2 -/
def aufschiebendeWirkung (antrag : Bool) (zwingendeInteressen unverhaeltnismaessigerNachteil : Wertung) : Wertung :=
  if antrag then zwingendeInteressen.nicht.und unverhaeltnismaessigerNachteil else .nein

/-- `aufschiebendeWirkung` mit Stichtag (Tag des Antrags, **Lesart**): `none` vor dem 1. 1. 2014 (§ 38a). -/
def aufschiebendeWirkungAm (tag : Datum) (antrag : Bool) (zwingendeInteressen unverhaeltnismaessigerNachteil : Wertung) : Option Wertung :=
  if tag.lt giltAb38a then none else some (aufschiebendeWirkung antrag zwingendeInteressen unverhaeltnismaessigerNachteil)

/-! ## Sätze -/

/-- **Ohne eigenen Antrag an die Behörde kommt das Verfahren nach § 20 Abs 4 nicht in Gang**, auch wenn die Straßenverwaltung nicht zustimmt
    (VwGH 2011/06/0091, ECLI:AT:VWGH:2011:2011060091.X01; das Gesetz nennt den Antrag nicht). -/
theorem anschluss_braucht_eigenen_antrag (zustimmungErteilt : Bool) : behoerdeEntscheidet zustimmungErteilt false = false := by
  cases zustimmungErteilt <;> rfl

/-- **Ohne eine Zustimmung nach § 7 ist die Ableitung verboten; mit ihr sagt § 21 allein nicht „erlaubt“.** -/
theorem ableitung_verboten : ableitungZulaessig .nein = .nein ∧ ableitungZulaessig .ja ≠ .ja := by decide

/-- **Die Mindestentschädigung für den Hauptwohnsitz wird nie unterschritten** und die Schadloshaltung auch nicht. -/
theorem hauptwohnsitz_mindestens (b : Bemessung) (w : Nat) :
    w ≤ entschaedigungCent b true w ∧ schadloshaltungCent b ≤ entschaedigungCent b true w := by
  simp [entschaedigungCent, Nat.le_max_left, Nat.le_max_right]

/-- **Die additive Gegenlesart ist nie niedriger** als die gewählte. -/
theorem additive_lesart_nie_niedriger (b : Bemessung) (w : Nat) : entschaedigungCent b true w ≤ schadloshaltungCent b + w := by
  simp only [entschaedigungCent, ite_true]; omega

/-- Ausgewiesen (entfaltet nur die Definition). **Vorliebe und Werterhöhung ändern die Entschädigung nicht.** -/
theorem vorliebe_zaehlt_nicht (b : Bemessung) (v h : Nat) (e : Bool) (w : Nat) :
    entschaedigungCent { b with vorliebeCent := v, werterhoehungCent := h } e w = entschaedigungCent b e w := rfl

/-- **Ohne Folge der Vorkehrung nichts, mit Folge der ganze Schaden.** -/
theorem schneezaun_schaden_wird_verguetet (s : Nat) : vergueteterSchadenCent false s = 0 ∧ vergueteterSchadenCent true s = s := ⟨rfl, rfl⟩

/-- **Außerhalb der vier Meter verlangt § 21 Abs 2 keine Pflugrichtung.** -/
theorem ausserhalb_vier_meter (a : Nat) (h : 400 < a) (art : Pflug) (w : Wertung) : pflugRegelEingehalten false a art w = .ja := by
  simp [pflugRegelEingehalten, h]

/-! ## Beispiele -/

example : behoerdeEntscheidet false true = true ∧ behoerdeEntscheidet true true = false := by decide
example : behoerdeEntscheidet false false = false := anschluss_braucht_eigenen_antrag false
example : beseitigungsauftrag true true = true ∧ beseitigungsauftrag true false = false ∧ beseitigungsauftrag false true = false := by decide
example : anschlussKosten true = .gemeinde ∧ anschlussKosten false = .grundeigentuemer := by decide
example : ableitungZulaessig .offen = .offen := by decide
example : ableitungsauftrag true true = true ∧ ableitungsauftrag true false = false := by decide
example : pflugRegelEingehalten false 400 .imWinkel .nein = .nein ∧ pflugRegelEingehalten false 401 .imWinkel .nein = .ja ∧
    pflugRegelEingehalten false 100 .gleichlaufend .nein = .ja ∧ pflugRegelEingehalten false 100 .imWinkel .ja = .ja ∧
    pflugRegelEingehalten true 500 .gleichlaufend .ja = .nein := by decide
example : pflugRegelEingehalten false 500 .imWinkel .nein = .ja := ausserhalb_vier_meter 500 (by decide) .imWinkel .nein
example : duldungspflichtig 5000 = true ∧ duldungspflichtig 5001 = false ∧ vergueteterSchadenCent true 700 = 700 ∧
    vergueteterSchadenCent false 700 = 0 := by decide
example : tatbestandAbs3 true false .ja = .ja ∧ tatbestandAbs3 true true .ja = .nein ∧ tatbestandAbs3 false false .ja = .nein := by decide
example : auszugAktuell ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧ auszugAktuell ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    auszugAktuell ⟨2023, 12, 1⟩ ⟨2024, 1, 31⟩ = none := by decide +kernel
/- 3 Monate ab 18. 1. 2026 enden rechnerisch am Samstag, 18. 4.; am Montag, 20. 4., ist offen. -/
example : auszugAktuell ⟨2026, 1, 18⟩ ⟨2026, 4, 20⟩ = some .offen := by decide +kernel
example : einigungsversuchGenuegt .ja true = .ja ∧ einigungsversuchGenuegt .ja false = .nein := by decide
example : restEinloesen true true .ja = .ja ∧ restEinloesen true false .ja = .nein ∧ restEinloesen false true .ja = .nein := by decide
example : schadloshaltungCent ⟨1000, 200, 50, 70⟩ = 1200 ∧ entschaedigungCent ⟨1000, 200, 0, 0⟩ true 5000 = 5000 ∧
    entschaedigungCent ⟨1000, 200, 0, 0⟩ false 5000 = 1200 ∧ entschaedigungCentAm ⟨1997, 7, 23⟩ ⟨1, 1, 0, 0⟩ false 0 = none ∧
    entschaedigungCentAm ⟨1997, 7, 24⟩ ⟨1, 1, 0, 0⟩ false 0 = some 2 := by decide
example : 5000 ≤ entschaedigungCent ⟨1000, 200, 0, 0⟩ true 5000 := (hauptwohnsitz_mindestens _ _).1
example : entschaedigungCent ⟨1, 2, 99, 99⟩ false 0 = entschaedigungCent ⟨1, 2, 0, 0⟩ false 0 := vorliebe_zaehlt_nicht ⟨1, 2, 0, 0⟩ 99 99 false 0
example : wiederherstellungRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    wiederherstellungRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    wiederherstellungRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ = none ∧
    wiederherstellungRechtzeitig true ⟨2023, 1, 2⟩ ⟨2023, 2, 1⟩ = none ∧
    wiederherstellungRechtzeitig true ⟨1999, 12, 31⟩ ⟨2025, 1, 1⟩ = none ∧
    wiederherstellungRechtzeitig true ⟨2000, 1, 1⟩ ⟨2025, 1, 1⟩ = some .nein := by decide +kernel
example : rechteWiederhergestellt true true = true ∧ rechteWiederhergestellt true false = false ∧
    rechteWiederhergestellt false true = false := by decide
example : aufschiebendeWirkung true .nein .ja = .ja ∧ aufschiebendeWirkung true .ja .ja = .nein ∧
    aufschiebendeWirkung false .nein .ja = .nein ∧ aufschiebendeWirkung true .offen .ja = .offen := by decide
example : aufschiebendeWirkungAm ⟨2013, 12, 31⟩ true .nein .ja = none ∧ aufschiebendeWirkungAm ⟨2014, 1, 1⟩ true .nein .ja = some .ja := by
  decide

end AustrianLawLean.OoeStrG.Pflichten
