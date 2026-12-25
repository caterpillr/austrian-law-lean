import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflichten des eingetragenen Mediators und ihre Sanktionen (§§ 15 bis 18, 31, 32 ZivMediatG)

Zivilrechts-Mediations-Gesetz (ZivMediatG), BGBl. I Nr. 29/2003, Gesetzesnummer 20002753. Fassung: RIS, geltende Fassung am
13. Dezember 2026, CC BY 4.0. § 15 (`NOR40041420`), § 16 (`NOR40041421`), § 17 (`NOR40041422`), § 18 (`NOR40041423`), § 31
(`NOR40041436`), § 32 (`NOR40041437`), alle ab 1. 5. 2004, ohne angekündigte künftige Fassung im RIS. § 902 Abs 2 ABGB
(`NOR12018626`).

Zitate:
* **§ 15 ZivMediatG:** „(1) Wer in die Liste der Mediatoren eingetragen ist, ist 1. berechtigt, die Bezeichnung “eingetragener
  Mediator” zu führen; 2. bei Ausübung der Mediation verpflichtet, diese Bezeichnung zu führen. (2) Der Mediator darf keine
  Vergütung für die Vermittlung oder Empfehlung von Personen zur Mediation geben, nehmen, versprechen oder sich zusichern lassen.
  Rechtsgeschäfte, die gegen dieses Verbot verstoßen, sind nichtig. Leistungen aus solchen Rechtsgeschäften können
  zurückgefordert werden.“
* **§ 16 Abs 1 ZivMediatG:** „Wer selbst Partei, Parteienvertreter, Berater oder Entscheidungsorgan in einem Konflikt zwischen den
  Parteien ist oder gewesen ist, darf in diesem Konflikt nicht als Mediator tätig sein. Desgleichen darf ein Mediator in einem
  Konflikt, auf den sich die Mediation bezieht, nicht vertreten, beraten oder entscheiden. Jedoch darf er nach Beendigung der
  Mediation im Rahmen seiner sonstigen beruflichen Befugnisse und mit Zustimmung aller betroffenen Parteien zur Umsetzung des
  Mediationsergebnisses tätig sein.“
* **§ 3 Abs 1 Z 2 ZivMediatG** (`NOR40041408`): „vom Mediator die Rede ist, ist damit die eingetragene Mediatorin oder der eingetragene
  Mediator gemeint“; die Pflichten der §§ 15 bis 18 treffen daher den eingetragenen Mediator (bei § 18 auch seine Hilfspersonen).
* **§ 17 Abs 3 ZivMediatG:** „Der Mediator hat seine Aufzeichnungen mindestens sieben Jahre nach Beendigung der Mediation
  aufzubewahren. Auf Verlangen der Parteien hat er diesen eine Gleichschrift der Aufzeichnungen auszufolgen.“
* **§ 18 ZivMediatG:** „Der Mediator ist zur Verschwiegenheit über die Tatsachen verpflichtet, die ihm im Rahmen der Mediation
  anvertraut oder sonst bekannt wurden. Er hat die im Rahmen der Mediation erstellten oder ihm übergebenen Unterlagen vertraulich
  zu behandeln. Gleiches gilt für Hilfspersonen des Mediators sowie für Personen, die im Rahmen einer Praxisausbildung bei einem
  Mediator unter dessen Anleitung tätig sind.“
* **§ 31 ZivMediatG:** „(1) Wer entgegen seiner Pflicht zur Verschwiegenheit und Vertraulichkeit (§ 18) Tatsachen offenbart oder
  verwertet und dadurch ein berechtigtes Interesse einer Person verletzt, ist vom Gericht mit einer Freiheitsstrafe bis zu sechs
  Monaten oder einer Geldstrafe bis zu 360 Tagessätzen zu bestrafen. (2) Der Täter ist nicht zu bestrafen, wenn die Offenbarung
  oder Verwertung nach Inhalt und Form durch ein öffentliches oder ein berechtigtes privates Interesse gerechtfertigt ist. (3) Der
  Täter ist nur auf Verlangen des in seinem Interesse an Geheimhaltung Verletzten zu verfolgen.“
* **§ 32 ZivMediatG:** „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung
  bildet, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 3 500 Euro zu bestrafen, 1. wer sich unbefugt als
  eingetragener Mediator bezeichnet oder eine ähnliche verwechslungsfähige Bezeichnung führt, 2. wer den Bestimmungen der §§ 15
  Abs. 2, 16, 17, 19, 21 und 27 zuwiderhandelt.“

## Lesarten

* **Vorbefassung (§ 16 Abs 1 Satz 1):** Die vier Rollen (Partei, Parteienvertreter, Berater, Entscheidungsorgan) schließen die
  Tätigkeit als Mediator in diesem Konflikt aus, wenn der Mediator eine davon innehat oder hatte (Wortlaut „ist oder gewesen ist“).
  Das Modell liest die Rollen als Tatsachen; ob jemand „Berater“ war, kann im Einzelfall zweifelhaft sein (nicht modelliert).
* **Tätigkeit nach der Mediation (Satz 3):** „im Rahmen seiner sonstigen beruflichen Befugnisse“ und „mit Zustimmung aller
  betroffenen Parteien“ sind für das Modell zwei Tatsachen, beide nötig; „zur Umsetzung des Mediationsergebnisses“ ist eine
  Wertung (`umsetzung`). **Lesart:** Das Modell liest Satz 3 („Jedoch darf er nach Beendigung der Mediation … tätig sein“) als Ausnahme von einem Verbot, das auch **nach** der
  Beendigung fortbesteht, und gibt deshalb für eine Tätigkeit nach der Beendigung, die keine Umsetzung ist (`umsetzung = nein`) oder bei der die Zustimmung fehlt, `nein`
  (`darfTaetigSein`, `nach_mediation_grenzen`, `Faelle/Mediationsvergleich.fall_mediator_vertritt`). Satz 2 („nicht vertreten, beraten oder entscheiden“) nennt keine zeitliche Grenze; dass
  das Verbot über das Ende der Mediation hinausreicht, folgt aus dem „Jedoch“ von Satz 3, ist aber der Wortlaut nicht ausdrücklich und eine Entscheidung dazu fand sich nicht.
* **Aufbewahrung (§ 17 Abs 3):** „mindestens sieben Jahre nach Beendigung“ rechnet das Modell nach § 902 Abs 2 ABGB vom Tag der
  Beendigung (`plusJahre`, **Lesart**) und lässt die Aufzeichnungen erst nach Ablauf dieses Tages vernichten (der Aufbewahrungstag
  selbst ist noch aufzubewahren; im Zweifel länger). Ein Hinausschieben auf einen Werktag nach Art 5 EuFrÜb gibt es hier nicht: Die
  Frist verlangt keine Handlung „vor ihrem Ablauf“, sondern ein Unterlassen bis zum Ablauf.
* **Strafbarkeit der Verschwiegenheitsverletzung (§ 31):** Offenbaren oder Verwerten entgegen § 18 verletzt ein berechtigtes
  Interesse nur, wenn das feststeht; das Modell führt das „berechtigte Interesse“ und die Rechtfertigung nach Abs 2 („nach Inhalt
  und Form“) als `Wertung`. Der Wortlaut nennt das Offenbaren und das Verwerten gleichwertig; das Modell fasst beides zu einer
  Tatsache zusammen. **Vorsatz und Schuld** nennt § 31 nicht; sie richten sich nach den allgemeinen Regeln des gerichtlichen Strafrechts. Das Modell führt sie als Wertung
  (`vorsatzSchuld`, Voreinstellung `offen`) und rechnet `Offenbarung.strafbar` nur als ‚die Strafdrohung des § 31 ist unter diesen Voraussetzungen erfüllt‘, nicht als Ergebnis eines Strafverfahrens.
  Dass die Verfolgung nur auf Verlangen des Verletzten stattfindet (Abs 3), führt das Modell als eigenen
  Schritt (`verfolgbar`), getrennt von der Frage, ob die Tat strafbar ist. Ob Abs 2 ein Rechtfertigungs- oder ein
  Strafausschließungsgrund ist, sagt das Gesetz nicht; das Modell nennt es „Rechtfertigung“ nur der Kürze wegen.
* **Wer verpflichtet ist:** Neben dem Mediator trifft § 18 Satz 3 Hilfspersonen und Praxisauszubildende; § 31 Abs 1 spricht von
  „Wer entgegen seiner Pflicht … § 18“, also jeden dieser Verpflichteten. Das Modell fragt nur nach der Pflicht (`verpflichtet`),
  nicht nach der Person.
* **Sanktionsübersicht (§ 32):** Die Strafdrohung des § 32 knüpft an die genannten Bestimmungen an, nicht an alle Pflichten des
  Gesetzes. Das Modell verzeichnet daher für jeden Verstoß, ob § 31, § 32 oder keine Strafdrohung gilt. Keine Strafdrohung in
  §§ 31 und 32 heißt nicht „folgenlos“: Die Streichung von der Liste nach § 14 Abs 1 bleibt möglich (`Eintragung`).

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "ZivMediatG §16"` und `§18` bei Justiz (je 0 Treffer) und `"ZivMediatG 2003 §N"` bei VwGH für
§§ 15 bis 18, 31 und 32 (je 0 Treffer); Volltextsuche ‚Mediator‘ bei
Justiz (0) und VwGH (4 Rechtssätze, keiner zu §§ 15 bis 18, 31, 32). Der VwGH-Rechtssatz zu § 15 Abs 1 und zur Bezeichnung „eingetragener
Mediator“ (VwGH 2006/06/0220, Rechtssatz X01, `ECLI:AT:VWGH:2010:2006060220.X01`): »nur die Bezeichnung "eingetragener Mediator" ist
durch dieses Gesetz besonders geschützt«. Das stützt § 32 Z 1 (`unbefugteBezeichnung`), geht aber über den Wortlaut nicht hinaus.

## Befunde

* **Nach der Mediation nur mit Zustimmung aller und Befugnis (`nach_mediation_grenzen`).** Während der Mediation darf der Mediator
  im Konflikt nie vertreten, beraten oder entscheiden, auch nicht mit Zustimmung (`waehrend_nie`); danach nur zur Umsetzung, mit
  Zustimmung aller betroffenen Parteien und im Rahmen seiner Befugnisse.
* **Aufbewahrung sieben Jahre (`aufbewahrung_grenze`).** Am Tag der siebenjährigen Wiederkehr der Beendigung sind die
  Aufzeichnungen noch aufzubewahren, am Tag danach darf er sie vernichten (Lesart der Randtage).
* **Verschwiegenheit: Strafbarkeit und Verfolgbarkeit getrennt (`verfolgbar_braucht_verlangen`).** Eine strafbare Offenbarung wird
  ohne Verlangen des Verletzten nicht verfolgt; ist die Rechtfertigung, das berechtigte Interesse oder Vorsatz und Schuld offen, ist die Strafbarkeit offen (`strafbar_ausgaenge`).
* **Nicht jede Pflicht hat eine Strafdrohung (`ohne_strafdrohung`).** Die Pflicht zur Fortbildung (§ 20) und die Pflicht, die
  Bezeichnung „eingetragener Mediator“ zu führen (§ 15 Abs 1 Z 2), stehen weder in § 31 noch in der Liste des § 32 Z 2; ihre
  Verletzung hat im Modell keine Strafdrohung. Das heißt nicht „folgenlos“: Die Verletzung der Fortbildungspflicht ist ein eigener Streichungsgrund (§ 14 Abs 1: ‚der Mediator kommt der Pflicht nach § 20 nicht nach‘),
  die übrigen Pflichten führen nur bei gröblichen oder trotz Mahnung wiederholten Verstößen zur Streichung (`Eintragung`).

## Nicht modelliert

* Die Pflicht zur Aufklärung der Parteien, zur Neutralität und zur persönlichen und unmittelbaren Durchführung (§ 16 Abs 2), zum
  Hinweis auf Beratungsbedarf (§ 16 Abs 3) und zur schriftlichen Festhaltung des Ergebnisses (§ 17 Abs 2).
* Die Haftpflichtversicherung (§ 19, siehe `ZivMediatG.Eintragung`), die Mitteilungspflicht (§ 21); Frist und Inhalt des Berichts der
  Ausbildungseinrichtungen (§ 27; die Frist in `ZivMediatG.Ausbildungseinrichtung`); die Verfolgung der Verwaltungsübertretung (Zuständigkeit, Verjährung) und die
  Konkurrenz zu anderen Delikten (etwa § 301 StGB, falls einschlägig).
* Das Verhältnis des § 18 zu den Aussageverweigerungsrechten im Prozess und zu den Verschwiegenheitspflichten der Quellberufe.
* Die Nichtigkeit nach § 15 Abs 2 Satz 2 und die Rückforderung (Satz 3) als Rechtsfolge im Zivilrecht; das Modell zeigt nur die
  Sanktion in der Übersicht (`Verstoss.vermittlungsverguetung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 bis 18, 31, 32 ZivMediatG | `nach_mediation_grenzen`, `aufbewahrung_grenze`, `verfolgbar_braucht_verlangen`, `ohne_strafdrohung`

namespace AustrianLawLean.ZivMediatG.Pflichten

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Tätigkeit im Konflikt (§ 16 Abs 1) -/

/-- Die Rollen des Mediators im Konflikt (§ 16 Abs 1 Satz 1): „selbst Partei, Parteienvertreter, Berater oder Entscheidungsorgan
    … ist oder gewesen ist“. Tatsachen (Pflichtfelder). -/
structure Vorbefassung where
  /-- Der Mediator ist oder war Partei im Konflikt. -/
  partei : Bool
  /-- Der Mediator ist oder war Parteienvertreter im Konflikt. -/
  parteienvertreter : Bool
  /-- Der Mediator ist oder war Berater im Konflikt. -/
  berater : Bool
  /-- Der Mediator ist oder war Entscheidungsorgan im Konflikt. -/
  entscheidungsorgan : Bool
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Satz 1: Der Mediator ist in diesem Konflikt als Mediator ausgeschlossen, wenn er eine der vier Rollen innehat oder
    hatte. -/
def Vorbefassung.ausgeschlossen (v : Vorbefassung) : Bool :=
  v.partei || v.parteienvertreter || v.berater || v.entscheidungsorgan

/-- Der Zeitpunkt, in dem der Mediator im Konflikt tätig werden will (§ 16 Abs 1 Satz 2 und 3). -/
inductive Phase where
  /-- Die Mediation hat begonnen und ist nicht beendet. -/
  | waehrend
  /-- Die Mediation ist beendet (§ 17 Abs 1 Satz 3). -/
  | nach
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Satz 2 und 3: Darf der Mediator im Konflikt, auf den sich die Mediation bezieht, vertreten, beraten oder
    entscheiden? Während der Mediation nie; nach ihrer Beendigung nur zur Umsetzung des Mediationsergebnisses, im Rahmen seiner
    sonstigen beruflichen Befugnisse (`befugt`) und mit Zustimmung aller betroffenen Parteien (`zustimmungAlle`). Ob die Tätigkeit
    „zur Umsetzung des Mediationsergebnisses“ geschieht, ist eine Wertung (`umsetzung`). `nein` heißt hier: verboten. -/
def darfTaetigSein (phase : Phase) (umsetzung : Wertung) (befugt zustimmungAlle : Bool) : Wertung :=
  match phase with
  | .waehrend => .nein
  | .nach => Wertung.und umsetzung (Wertung.ofBool (befugt && zustimmungAlle))

/-- **Satz (während der Mediation nie; ausgewiesen):** Auch mit Zustimmung aller Parteien und Befugnis darf der Mediator während
    der Mediation im Konflikt nicht vertreten, beraten oder entscheiden. -/
theorem waehrend_nie (u : Wertung) (b z : Bool) : darfTaetigSein .waehrend u b z = .nein := rfl

/-- **Grenzen (beidseitig):** Nach der Mediation darf er zur Umsetzung tätig sein, wenn Befugnis und Zustimmung aller vorliegen;
    fehlt eine der beiden oder ist es keine Umsetzung, nicht; ist die Umsetzung nicht entschieden, ist es offen, fehlt aber eine
    Tatsache, nein. -/
theorem nach_mediation_grenzen :
    darfTaetigSein .nach .ja true true = .ja ∧ darfTaetigSein .nach .ja false true = .nein ∧
    darfTaetigSein .nach .ja true false = .nein ∧ darfTaetigSein .nach .nein true true = .nein ∧
    darfTaetigSein .nach .offen true true = .offen ∧ darfTaetigSein .nach .offen true false = .nein := by
  decide

/-- **Ausgänge der Vorbefassung:** Wer früher Berater einer Partei in diesem Konflikt war, ist ausgeschlossen; wer in keiner der vier
    Rollen war, nicht. -/
theorem vorbefassung_ausgaenge :
    ({ partei := false, parteienvertreter := false, berater := true, entscheidungsorgan := false } : Vorbefassung).ausgeschlossen =
      true ∧
    ({ partei := false, parteienvertreter := false, berater := false, entscheidungsorgan := false } : Vorbefassung).ausgeschlossen =
      false := by
  decide

/-! ## Aufbewahrung (§ 17 Abs 3) -/

/-- § 17 Abs 3 iVm § 902 Abs 2 ABGB: Der Tag, an dem sieben Jahre nach der Beendigung der Mediation erreicht sind (**Lesart**). -/
def aufbewahrungsEnde (beendigung : Datum) : Datum := Datum.plusJahre beendigung 7

/-- § 17 Abs 3: Dürfen die Aufzeichnungen am `stichtag` vernichtet werden? Erst nach dem Tag, an dem sieben Jahre erreicht sind
    (**Lesart** der Randtage; im Zweifel länger aufbewahren). `false` heißt hier: noch aufzubewahren. -/
def darfVernichten (beendigung stichtag : Datum) : Bool := Datum.lt (aufbewahrungsEnde beendigung) stichtag

/-- **Grenze (beidseitig):** Endet die Mediation am 15. 2. 2027, sind die Aufzeichnungen noch am 15. 2. 2034 aufzubewahren, am
    16. 2. 2034 dürfen sie vernichtet werden; wer an einem 29. 2. beendet (2028), hat das Ende am 28. 2. 2035 (der 29. fehlt). -/
theorem aufbewahrung_grenze :
    darfVernichten ⟨2027, 2, 15⟩ ⟨2034, 2, 15⟩ = false ∧ darfVernichten ⟨2027, 2, 15⟩ ⟨2034, 2, 16⟩ = true ∧
    aufbewahrungsEnde ⟨2028, 2, 29⟩ = ⟨2035, 2, 28⟩ := by
  decide

/-! ## Verschwiegenheit und ihre Strafbarkeit (§ 18, § 31) -/

/-- Offenbarung oder Verwertung von Tatsachen aus der Mediation (§ 31). -/
structure Offenbarung where
  /-- § 18: Der Täter ist zur Verschwiegenheit und Vertraulichkeit verpflichtet (Mediator, Hilfsperson, Praxisauszubildender;
      Tatsache). -/
  verpflichtet : Bool
  /-- § 31 Abs 1: Er hat Tatsachen offenbart oder verwertet (Tatsache). -/
  offenbartOderVerwertet : Bool
  /-- § 31 Abs 1: Dadurch wurde ein berechtigtes Interesse einer Person verletzt (Wertung). -/
  interesseVerletzt : Wertung := .offen
  /-- § 31 Abs 2: Die Offenbarung oder Verwertung ist nach Inhalt und Form durch ein öffentliches oder berechtigtes privates
      Interesse gerechtfertigt (Wertung). -/
  gerechtfertigt : Wertung := .offen
  /-- Vorsatz und Schuld des Täters nach den allgemeinen Regeln des gerichtlichen Strafrechts (§ 31 nennt sie nicht; Wertung; `ja`: gegeben). -/
  vorsatzSchuld : Wertung := .offen
  /-- § 31 Abs 3: Der in seinem Interesse an Geheimhaltung Verletzte verlangt die Verfolgung (Tatsache). -/
  verlangen : Bool
  deriving DecidableEq, Repr

/-- § 31 Abs 1 und 2: Ist die Strafdrohung des § 31 erfüllt (die Tat „strafbar“)? Kleene-`und` aus den Tatsachen (Pflicht, Offenbaren oder Verwerten), der Verletzung
    eines berechtigten Interesses, der Verneinung der Rechtfertigung und von Vorsatz und Schuld (Wertung, § 31 nennt sie nicht). Fehlt eine Tatsache, ist es `nein`, auch wenn die
    Wertungen offen sind. Das Ergebnis `ja` heißt nicht, dass ein Gericht verurteilt: Beweis, Strafzumessung und weitere Strafausschließungsgründe sind nicht modelliert. -/
def Offenbarung.strafbar (o : Offenbarung) : Wertung :=
  Wertung.und (Wertung.ofBool (o.verpflichtet && o.offenbartOderVerwertet))
    (Wertung.und o.interesseVerletzt (Wertung.und (Wertung.nicht o.gerechtfertigt) o.vorsatzSchuld))

/-- § 31 Abs 3: Ist die Tat zu verfolgen? Nur wenn sie strafbar ist und der Verletzte die Verfolgung verlangt. Ohne Verlangen ist es
    `nein`, auch wenn die Strafbarkeit `ja` ist (Tat- und Rechtsfrage getrennt: `strafbar` bleibt davon unberührt). -/
def Offenbarung.verfolgbar (o : Offenbarung) : Wertung :=
  Wertung.und o.strafbar (Wertung.ofBool o.verlangen)

/-- Eine eindeutig strafbare Offenbarung (Annahmen des Beispiels: Pflicht, Offenbarung, berechtigtes Interesse verletzt, keine
    Rechtfertigung, Vorsatz und Schuld, Verlangen des Verletzten). -/
def musterOffenbarung : Offenbarung :=
  { verpflichtet := true, offenbartOderVerwertet := true, interesseVerletzt := .ja, gerechtfertigt := .nein, vorsatzSchuld := .ja,
    verlangen := true }

/-- **Höchststrafe:** Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen (§ 31 Abs 1). -/
def hoechstFreiheitsstrafeMonate : Nat := 6

/-- Höchstzahl der Tagessätze der Geldstrafe nach § 31 Abs 1. -/
def hoechstTagessaetze : Nat := 360

/-- **Ausgänge der Strafbarkeit:** Das Muster ist strafbar und verfolgbar; offene Rechtfertigung, offenes Interesse oder offene Schuld macht die
    Strafbarkeit offen; bejahte Rechtfertigung, fehlender Vorsatz oder fehlende Pflicht macht sie `nein`, auch bei offenem Interesse. -/
theorem strafbar_ausgaenge :
    musterOffenbarung.strafbar = .ja ∧ musterOffenbarung.verfolgbar = .ja ∧
    { musterOffenbarung with gerechtfertigt := .offen }.strafbar = .offen ∧
    { musterOffenbarung with interesseVerletzt := .offen }.strafbar = .offen ∧
    { musterOffenbarung with vorsatzSchuld := .offen }.strafbar = .offen ∧
    { musterOffenbarung with vorsatzSchuld := .nein, gerechtfertigt := .offen }.strafbar = .nein ∧
    { musterOffenbarung with gerechtfertigt := .ja }.strafbar = .nein ∧
    { musterOffenbarung with verpflichtet := false, interesseVerletzt := .offen }.strafbar = .nein ∧
    { musterOffenbarung with offenbartOderVerwertet := false, gerechtfertigt := .offen }.strafbar = .nein := by
  decide

/-- **Satz (Verfolgung nur auf Verlangen; ausgewiesen):** Verlangt der Verletzte die Verfolgung nicht, ist die Tat nicht zu
    verfolgen, gleichgültig wie die Strafbarkeit ausfällt. -/
theorem verfolgbar_braucht_verlangen (o : Offenbarung) (h : o.verlangen = false) : o.verfolgbar = .nein := by
  unfold Offenbarung.verfolgbar; rw [h]
  cases o.strafbar <;> rfl

/-- **Nicht-Leerheit zu `verfolgbar_braucht_verlangen`:** Das Muster ohne Verlangen ist weiterhin strafbar (`ja`), aber nicht
    zu verfolgen (`nein`). -/
example : { musterOffenbarung with verlangen := false }.strafbar = .ja ∧
    { musterOffenbarung with verlangen := false }.verfolgbar = .nein := by decide

/-! ## Strafdrohungen (§ 31, § 32) -/

/-- Verstöße gegen Pflichten des Gesetzes, soweit sie hier betrachtet werden. -/
inductive Verstoss where
  /-- § 32 Z 1: sich unbefugt als eingetragener Mediator bezeichnen oder eine ähnliche verwechslungsfähige Bezeichnung führen. -/
  | unbefugteBezeichnung
  /-- § 15 Abs 1 Z 2: bei Ausübung der Mediation die Bezeichnung „eingetragener Mediator“ nicht führen. -/
  | bezeichnungNichtGefuehrt
  /-- § 15 Abs 2: Vergütung für die Vermittlung oder Empfehlung von Personen zur Mediation geben, nehmen, versprechen oder sich
      zusichern lassen. -/
  | vermittlungsverguetung
  /-- § 16: Pflichten gegenüber den Parteien (Vorbefassung, Neutralität, Aufklärung). -/
  | parteienpflicht
  /-- § 17: Dokumentation, Aufbewahrung, Gleichschrift. -/
  | dokumentation
  /-- § 18: Verschwiegenheit und Vertraulichkeit. -/
  | verschwiegenheit
  /-- § 19: Haftpflichtversicherung. -/
  | haftpflicht
  /-- § 20: Fortbildung. -/
  | fortbildung
  /-- § 21: Mitteilungspflicht. -/
  | mitteilung
  /-- § 27: Berichtspflicht der Ausbildungseinrichtung. -/
  | bericht
  deriving DecidableEq, Repr

/-- Die Sanktion eines Verstoßes nach §§ 31 und 32. -/
inductive Sanktion where
  /-- Gerichtliche Strafe: für die Verschwiegenheit nach § 31 (Freiheitsstrafe bis sechs Monate oder Geldstrafe bis 360 Tagessätze),
      sonst eine in die Zuständigkeit der Gerichte fallende strafbare Handlung (§ 32 Einleitung). -/
  | gericht
  /-- Verwaltungsübertretung nach § 32 (Geldstrafe bis 3 500 Euro). -/
  | verwaltung
  /-- Keine Strafdrohung in §§ 31 und 32 (die Folge der Streichung nach § 14 Abs 1 bleibt). -/
  | keine
  /-- Ob eine gerichtlich strafbare Handlung vorliegt, ist nicht entschieden; der Ausgang ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 31, 32: Welche Sanktion trifft den Verstoß? `gerichtlichStrafbar` (Wertung): Die Tat bildet den Tatbestand einer in die Zuständigkeit
    der Gerichte fallenden strafbaren Handlung (§ 32 Einleitung: dann keine Verwaltungsübertretung). Die Verschwiegenheit ist nur
    mit diesem Tatbestand (§ 31) strafbar. -/
def sanktion (v : Verstoss) (gerichtlichStrafbar : Wertung) : Sanktion :=
  match gerichtlichStrafbar with
  | .ja => .gericht
  | .offen => .offen
  | .nein => match v with
    | .unbefugteBezeichnung => .verwaltung
    | .vermittlungsverguetung => .verwaltung
    | .parteienpflicht => .verwaltung
    | .dokumentation => .verwaltung
    | .haftpflicht => .verwaltung
    | .mitteilung => .verwaltung
    | .bericht => .verwaltung
    | .bezeichnungNichtGefuehrt => .keine
    | .verschwiegenheit => .keine
    | .fortbildung => .keine

/-- § 32: Ist die Verwaltungsstrafe von `euro` Euro zulässig (Geldstrafe „bis zu 3 500 Euro“, die Grenze eingeschlossen)? -/
def verwaltungsstrafeZulaessig (euro : Nat) : Bool := decide (euro ≤ 3500)

/-- **Grenze (beidseitig):** 3 500 Euro sind zulässig, 3 501 nicht. -/
theorem verwaltungsstrafe_grenze : verwaltungsstrafeZulaessig 3500 = true ∧ verwaltungsstrafeZulaessig 3501 = false := by
  decide

/-- **Satz (Vorrang des Gerichts; ausgewiesen):** Bildet die Tat eine gerichtlich strafbare Handlung, gibt es für keinen Verstoß
    eine Verwaltungsübertretung nach § 32. -/
theorem gericht_geht_vor (v : Verstoss) : sanktion v .ja = .gericht := rfl

/-- **Satz (offen bleibt offen; ausgewiesen):** Ist nicht entschieden, ob eine gerichtlich strafbare Handlung vorliegt, ist auch die
    Sanktion offen, nie „keine“; für die Verschwiegenheit gibt `Offenbarung.strafbar` diese Wertung. -/
theorem sanktion_offen (v : Verstoss) : sanktion v .offen = .offen := rfl

/-- Die Sanktion der Verschwiegenheitsverletzung folgt der Strafbarkeit nach § 31: beim Muster gerichtlich, bei offener Rechtfertigung
    offen, bei bejahter Rechtfertigung keine Strafdrohung. -/
theorem sanktion_verschwiegenheit :
    sanktion .verschwiegenheit musterOffenbarung.strafbar = .gericht ∧
    sanktion .verschwiegenheit { musterOffenbarung with gerechtfertigt := .offen }.strafbar = .offen ∧
    sanktion .verschwiegenheit { musterOffenbarung with gerechtfertigt := .ja }.strafbar = .keine := by
  decide

/-- **Satz (nicht jede Pflicht ist strafbewehrt):** Die Fortbildung (§ 20), die Pflicht zur Führung der Bezeichnung (§ 15 Abs 1 Z 2)
    und die Verschwiegenheit ohne den Tatbestand des § 31 haben keine Strafdrohung in §§ 31 und 32 (ausgewiesen: folgt aus der
    Zuordnung in `sanktion`). -/
theorem ohne_strafdrohung :
    sanktion .fortbildung .nein = .keine ∧ sanktion .bezeichnungNichtGefuehrt .nein = .keine ∧
    sanktion .verschwiegenheit .nein = .keine := by
  decide

/-- **Ausgänge der Zuordnung (Nicht-Leerheit):** Die unbefugte Bezeichnung, die Vermittlungsvergütung (§ 15 Abs 2), die Parteienpflicht
    (§ 16), die Dokumentation (§ 17), die Haftpflicht (§ 19), die Mitteilungspflicht (§ 21) und die Berichtspflicht (§ 27) sind Verwaltungsübertretungen; die
    Verschwiegenheit mit dem Tatbestand des § 31 ist gerichtlich strafbar. -/
theorem verwaltung_ausgaenge :
    sanktion .unbefugteBezeichnung .nein = .verwaltung ∧ sanktion .vermittlungsverguetung .nein = .verwaltung ∧
    sanktion .parteienpflicht .nein = .verwaltung ∧ sanktion .dokumentation .nein = .verwaltung ∧
    sanktion .haftpflicht .nein = .verwaltung ∧ sanktion .mitteilung .nein = .verwaltung ∧
    sanktion .bericht .nein = .verwaltung ∧
    sanktion .verschwiegenheit .ja = .gericht := by
  decide

end AustrianLawLean.ZivMediatG.Pflichten
