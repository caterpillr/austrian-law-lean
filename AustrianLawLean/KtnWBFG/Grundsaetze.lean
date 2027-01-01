import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# K-WBFG 2017: Fördergrundsätze, Förderungskredit und Sicherstellung (§§ 1, 2, 8, 11 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer `20000312`): § 1 (`LKT40019908`, seit 1. Jänner 2025), § 2 (`LKT40019909`, seit 1. Jänner 2025; frühere
Fassung `LKT40011822`, 1. Jänner 2018 bis 31. Dezember 2024, in den Abs 2, 3, 5 und 7 wortgleich), § 8
(`LKT40011828`) und § 11 (`LKT40011831`), beide seit 1. Jänner 2018; § 50 Abs 1, 6 und 7 (`LKT40019637`) für den
Anwendungsbereich.
Quelle: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 1 Abs 2 Z 11 (`LKT40019908`, Auszug):** „eine Förderung für die Installation von eigenständigen mit fossilen Brennstoffen
  betriebenen Heizungssystemen ist ab 1. Jänner 2025 unzulässig“.
* **§ 2 Abs 2 (`LKT40019909`):** „Die Zweckbindung nach Abs. 1 gilt nicht für Rückflüsse aus Förderungen des Wohnbaus und der
  Wohnhaussanierung, die bis 31. Dezember 2000 zugesichert wurden.“
* **§ 2 Abs 3:** „Förderungen dürfen nur gewährt werden, 1. auf Antrag, 2. wenn die Finanzierung des Bauvorhabens gesichert ist, und
  3. nach Maßgabe der für die einzelnen Förderungsbereiche jeweils zur Verfügung stehenden Mittel.“ Schlussteil: „Soweit es Bedarf und
  zur Verfügung stehende Mittel erforderlich machen, ist eine Reihung der Förderungsansuchen nach dem Datum des Einlangens vorzunehmen.“
* **§ 2 Abs 5:** „Anträge und Amtshandlungen nach diesem Gesetz sind von Landes- und Gemeindeverwaltungsabgaben befreit.“
* **§ 2 Abs 7 (Auszug):** „Förderungen nach diesem Gesetz werden nicht gewährt für Gebäude, die im Eigentum oder in der Benützung eines
  fremden Staates, einer internationalen Organisation, eines Diplomaten, eines Konsuls oder einer sonstigen ausländischen, mit
  diplomatischen Vorrechten und Immunitäten ausgestatteten Person stehen, sofern diese Gebäude zur Unterbringung von diplomatischen
  Vertretungen oder zu Wohnzwecken von als exterritorial anerkannten Personen verwendet werden.“
* **§ 8 Abs 1 (`LKT40011828`):** „Förderungskredite werden gewährt 1. in einem Hundertsatz der Gesamtbaukosten zuzüglich allfälliger
  Erhöhungsbeträge oder 2. in einem Fixbetrag je Quadratmeter Nutzfläche zuzüglich allfälliger Erhöhungsbeträge.“
* **§ 8 Abs 3:** „Förderungskredite werden nach grundbücherlicher Sicherstellung und nach Maßgabe der im Budget verfügbaren Mittel nach
  Baufortschritt ausbezahlt.“
* **§ 11 Abs 1 (`LKT40011831`, Auszug):** „Förderungskredite sind durch die Einverleibung eines Pfandrechtes auf der Bauliegenschaft
  sicherzustellen.“; „Bei Wohnungseigentum ist für den auf die Baukosten der Eigentumseinheit verhältnismäßig entfallenden Teil des
  Förderungskredits das Pfandrecht auf den einzelnen Anteil einzuverleiben.“
* **§ 11 Abs 2:** „Bei Förderungen nach dem II., IV. Abschnitt und VI. Abschnitt sind Pfandrechte für Förderungskredite grundsätzlich
  im Rang vor allen zum Zeitpunkt der Einverleibung verbücherten Pfandrechten sicherzustellen.“
* **§ 11 Abs 3 (Auszug):** „Nach gänzlicher Rückzahlung des Förderungskredits (Anteil bei Wohnungseigentum) ist der Förderungswerber
  bzw. Wohnungseigentümer aus seiner Haftung für den Förderungskredit zu befreien“.
* **§ 11 Abs 4 (Auszug):** „Sofern die Einverleibung eines Pfandrechtes oder Veräußerungsverbotes für den Förderungskredit nicht sofort
  möglich oder zweckmäßig ist, genügt als Sicherstellung zwischenzeitig die Treuhanderklärung eines öffentlichen Notars oder
  Rechtsanwaltes“.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2018 (§ 50 Abs 1) und nur für Vorhaben, deren Förderung danach beantragt wurde (Abs 6; III. Abschnitt:
Abs 7). §§ 8 und 11 sind seither unverändert, § 2 in den Abs 2, 3, 5 und 7; das Verbot in § 1 Abs 2 Z 11 gilt ab 1. Jänner 2025.
Für frühere Tage und ältere Vorhaben ist das Ergebnis `none`.

## Annahmen

* **Anwendungsbereich (§ 50):** Die Funktionen rechnen nur für Vorhaben, deren Förderung nach dem 1. Jänner 2018 beantragt wurde
  (§ 50 Abs 6; der 1. Jänner 2018 selbst ist nicht „nach“), sonst `none`. Für Bauvorhaben nach dem III. Abschnitt entscheidet nach
  § 50 Abs 7 das Wohnbauprogramm; diese Regel steht in `anwendbar`. Alle übrigen Funktionen nehmen ihr Ergebnis als Eingabe
  `gilt` und geben ohne sie nichts aus.
* **§ 2a Abs 1:** Ein Förderungsprogramm aus Bundesmitteln darf von den Voraussetzungen dieses Gesetzes abweichen. Die Funktionen
  rechnen nicht dieses Programm. § 2a gilt seit 27. Juni 2024 und tritt mit Ablauf des 31. Dezember 2026 außer Kraft (Art. II Abs 2 LGBl Nr 46/2024); vorher
  zugesicherte Förderungen laufen weiter (§ 50 Abs 16).
* **Stichtag:** `none` vor dem 1. Jänner 2018. Für § 2 gilt das auch: Die Abs 2, 3, 5 und 7 wurden seither nicht geändert. Beim
  Verbot für fossile Heizungen ist der Stichtag der Tag, an dem gefördert wird (**Lesart**).
* § 2 Abs 3 nennt notwendige Bedingungen. `stehtEntgegen` sagt nur, ob Abs 3 oder Abs 7 der Förderung entgegensteht (`.nein` = steht
  nicht entgegen), nie, dass gefördert wird (§ 2 Abs 4: kein Rechtsanspruch).

## Rechtsprechung

Zum K-WBFG 2017 fand die Suche nach dem Titel im RIS am 29. Dezember 2026 keinen Rechtssatz (VwGH, LVwG, VfGH).

## Nicht modelliert

* § 1 außer dem Verbot in Abs 2 Z 11 (Ziele und Grundsätze, auf die Bedacht zu nehmen ist).
* § 11 Abs 1 Satz 3 (Anmerkung der Löschungsverpflichtung bei vorrangigen Pfandrechten): eine Pflicht ohne weitere Rechnung.
* @nicht-modelliert p50/abs1: Inkrafttreten am 1. Jänner 2018 (Stichtag `fassung2018`) und Außerkrafttreten des Gesetzes von 1997.
* @nicht-modelliert p50/abs2-5: Wohnbeihilfe und Vorhaben nach dem IV. Abschnitt des Gesetzes von 1997, Altrecht.
* @nicht-modelliert p50/abs6a: Übertragung alter Förderungen, Einkommensgrenzen.
* @nicht-modelliert p50/abs6b: Weitergewährung alter Annuitätenzuschüsse.
* @nicht-modelliert p50/abs8-16: Übergang für Vergabeverfahren, Richtlinien, Beirat, Rückzahlung, Darlehensbedingungen und
  Förderungsprogramme; keine der hier modellierten Stellen.
* @nicht-modelliert 20000312/p1@LKT40019908/abs1: Ziele des Gesetzes, ohne eigene Rechtsfolge.
* @nicht-modelliert 20000312/p1@LKT40019908/abs2: Grundsätze, auf die Bedacht zu nehmen ist; das Verbot der Z 11 ist modelliert.
* @nicht-modelliert 20000312/p1@LKT40019908/abs3: Ermutigung der Bauvereinigungen zu Energiemaßnahmen, ohne Rechtsfolge.
* @nicht-modelliert 20000312/p2@LKT40019909/abs1: Zweck der Förderungsmittel.
* @nicht-modelliert 20000312/p2@LKT40019909/abs4: Kein Rechtsanspruch; keine eigene Rechnung.
* @nicht-modelliert 20000312/p2@LKT40019909/abs6: Grundlage der sozialen Wohnbauförderung und Inhalt von Zusicherung und Pfandurkunde.
* @nicht-modelliert p8/abs2: Laufzeit und Annuitäten regeln die Richtlinien.
* @nicht-modelliert p8/abs4: Vorzeitige Tilgung, Kontenrechnung nach Richtlinien.
* @nicht-modelliert p11/abs1/satz1: Sicherstellung durch Pfandrecht; die Folge für die Auszahlung steht in `auszahlungGehindert`.
* @nicht-modelliert p11/abs1/satz3: Anmerkung der Löschungsverpflichtung, Pflicht ohne weitere Rechnung.
* § 2 Abs 1 (Zweck), Abs 4 (kein Rechtsanspruch: keine eigene Rechnung), Abs 6 (Förderung der Gemeinden und gemeinnützigen
  Bauvereinigungen als soziale Wohnbauförderung; Inhalt von Zusicherung und Pfandurkunde).
* § 8 Abs 2 (Laufzeit und Annuitäten: Richtlinien), Abs 4 (vorzeitige Tilgung ist möglich; Verrechnung laufzeitverkürzend, eine
  Kontenrechnung nach Richtlinien).
* § 2a (Bundesmittel), §§ 3, 6, 7 (Programm, Mittel, Förderarten).
* Die Gesamtbaukosten, Hundertsätze, Fixbeträge und Erhöhungsbeträge selbst: Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 2 Z 11, 2, 8 und 11 K-WBFG 2017 | `entgegen_genau`, `teilbetrag_genau`

namespace AustrianLawLean.KtnWBFG.Grundsaetze

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- § 50 Abs 1: Inkrafttreten. -/
def fassung2018 : Datum := ⟨2018, 1, 1⟩

/-! ## Anwendungsbereich (§ 50 Abs 6 und 7) -/

/-- § 50 Abs 6 und 7: Gilt das Gesetz für das Vorhaben? Bei Bauvorhaben nach dem III. Abschnitt (`abschnittIII`) entscheidet, ob sie
    im Wohnbauprogramm 2018 oder eines Folgejahres ausgewiesen sind; fehlt das, gilt es nicht (frühere Programme und spätere Anträge:
    Abs 7 Satz 2). `programmJahr = none` heißt: in keinem Programm ausgewiesen; dann entscheidet der Wortlaut nichts, wenn der Antrag
    nach dem 1. Jänner 2018 gestellt wurde (`none`). Die Ausnahmen nach Abs 2 bis 5, 6a, 6b, 8, 12 bis 15 sind nicht geprüft.
    @key p50/abs6
    @key p50/abs7 -/
def anwendbar (abschnittIII : Bool) (programmJahr : Option Nat) (beantragt : Datum) : Option Bool :=
  if abschnittIII then
    match programmJahr with
    | some j => some (decide (2018 ≤ j))
    | none => if Datum.lt fassung2018 beantragt then none else some false
  else some (Datum.lt fassung2018 beantragt)

/-! ## Fossile Heizungen (§ 1 Abs 2 Z 11) -/

/-- Seit diesem Tag ist die Förderung eigenständiger fossiler Heizungssysteme unzulässig. -/
def fossilverbotAb : Datum := ⟨2025, 1, 1⟩

/-- § 1 Abs 2 Z 11: Darf die Installation eines Heizungssystems gefördert werden? `some false` für eigenständige, mit fossilen
    Brennstoffen betriebene Systeme ab dem 1. Jänner 2025. Sonst sagt die Ziffer nichts (`none`); für die Zeit davor ist die
    Rechtslage hier nicht geprüft. Gilt nur, wenn das Gesetz auf das Vorhaben anzuwenden ist (`gilt`).
    @key 20000312/p1@LKT40019908/abs2/z11 -/
def heizungFoerderbar (eigenstaendigFossil gilt : Bool) (stichtag : Datum) : Option Bool :=
  if gilt && eigenstaendigFossil && !Datum.lt stichtag fossilverbotAb then some false else none

theorem heizung_grenzen :
    heizungFoerderbar true true ⟨2025, 1, 1⟩ = some false ∧ heizungFoerderbar true true ⟨2024, 12, 31⟩ = none ∧
    heizungFoerderbar false true ⟨2026, 1, 1⟩ = none ∧ heizungFoerderbar true false ⟨2026, 1, 1⟩ = none := by decide

/-! ## Grundsätze (§ 2) -/

/-- Die Umstände des Antrags nach § 2 Abs 3 und 7. -/
structure Antrag where
  /-- § 2 Abs 3 Z 1. -/
  antragGestellt : Bool
  /-- § 2 Abs 3 Z 2: Die Finanzierung des Bauvorhabens ist gesichert. -/
  finanzierungGesichert : Wertung := .offen
  /-- § 2 Abs 3 Z 3: Für den Förderungsbereich stehen Mittel zur Verfügung. -/
  mittelVerfuegbar : Wertung := .offen
  /-- § 2 Abs 7: Das Gebäude steht im Eigentum oder in der Benützung eines fremden Staates, einer internationalen Organisation,
      eines Diplomaten, Konsuls oder einer sonst mit diplomatischen Vorrechten ausgestatteten ausländischen Person. -/
  auslaendischVorrechte : Bool
  /-- § 2 Abs 7: Es dient diplomatischen Vertretungen oder Wohnzwecken von als exterritorial anerkannten Personen. -/
  diplomatischGenutzt : Bool

/-- § 2 Abs 7: Ausschluss nur, wenn beides zutrifft. -/
def diplomatenAusschluss (a : Antrag) : Bool := a.auslaendischVorrechte && a.diplomatischGenutzt

/-- § 2 Abs 3 und 7: Steht einer der beiden Absätze der Förderung entgegen? `.nein` heißt nicht, dass gefördert wird.
    `none` vor dem 1. Jänner 2018 oder wenn das Gesetz auf das Vorhaben nicht anzuwenden ist (`gilt`, siehe `anwendbar`).
    @key 20000312/p2@LKT40019909/abs3
    @key 20000312/p2@LKT40019909/abs7 -/
def stehtEntgegen (a : Antrag) (gilt : Bool) (stichtag : Datum) : Option Wertung :=
  if !gilt || Datum.lt stichtag fassung2018 then none
  else some <|
    Wertung.oder (Wertung.ofBool (!a.antragGestellt || diplomatenAusschluss a))
      (Wertung.oder a.finanzierungGesichert.nicht a.mittelVerfuegbar.nicht)

/-- § 2 Abs 3 Schlussteil: Ist eine Reihung erforderlich (`erforderlich`), geht das früher eingelangte Ansuchen vor. Bei gleichem
    Datum oder ohne Erfordernis sagt der Text keine Reihenfolge (`none`). Ein Stichtag ist keine Eingabe: Die zeitliche
    Geltung deckt nur `gilt` ab.
    @key 20000312/p2@LKT40019909/abs3 -/
def gehtVor (erforderlich gilt : Bool) (einlangenA einlangenB : Datum) : Option Bool :=
  if !erforderlich || !gilt then none
  else if Datum.lt einlangenA einlangenB then some true
  else if Datum.lt einlangenB einlangenA then some false
  else none

/-- § 2 Abs 2: Unterliegen Mittel der Zweckbindung des Abs 1? Rückflüsse aus Förderungen des Wohnbaus und der Wohnhaussanierung, die bis
    31. Dezember 2000 zugesichert wurden, nicht. Die übrigen Mittel nach § 6 sind hier als gebunden gerechnet. `none` vor dem
    1. Jänner 2018. (Die Regel betrifft Mittel, nicht ein Vorhaben; § 50 Abs 6 spielt hier keine Rolle.)
    @key 20000312/p2@LKT40019909/abs2 -/
def zweckgebunden (rueckflussAusWohnbauOderSanierung : Bool) (zugesichert stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag fassung2018 then none
  else some (!(rueckflussAusWohnbauOderSanierung && Datum.le zugesichert ⟨2000, 12, 31⟩))

/-- Die Art einer Abgabe. -/
inductive Abgabe where
  | landesverwaltungsabgabe
  | gemeindeverwaltungsabgabe
  | andere
  deriving DecidableEq, Repr

/-- § 2 Abs 5: Befreit sind Anträge und Amtshandlungen nach diesem Gesetz von Landes- und Gemeindeverwaltungsabgaben. Zu anderen
    Abgaben (etwa Gebühren des Bundes) sagt der Absatz nichts (`none`); ebenso außerhalb des Anwendungsbereichs und vor 2018.
    @key 20000312/p2@LKT40019909/abs5 -/
def abgabenbefreit (a : Abgabe) (gilt : Bool) (stichtag : Datum) : Option Bool :=
  if !gilt || Datum.lt stichtag fassung2018 then none
  else match a with
    | .andere => none
    | _ => some true

/-! ## Förderungskredit (§ 8) -/

/-- § 8 Abs 1: die beiden Formen des Kredits. Die Beträge sind Eingaben in Cent; der Hundertsatz in Hundertstel Prozent
    (4000 sind 40 %), die Nutzfläche in Quadratmetern. -/
inductive Kreditform where
  | hundertsatz (hundertstelProzent gesamtbaukostenCent : Nat)
  | fixbetrag (centJeM2 nutzflaecheM2 : Nat)
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Kredit samt Erhöhungsbeträgen in Cent. `none` vor dem 1. Jänner 2018, außerhalb des Anwendungsbereichs und wenn der
    Hundertsatz nicht in ganzen Cent aufgeht (das Gesetz ordnet keine Rundung an).
    @key p8/abs1 -/
def kreditCent (form : Kreditform) (erhoehungCent : Nat) (gilt : Bool) (stichtag : Datum) : Option Nat :=
  if !gilt || Datum.lt stichtag fassung2018 then none
  else match form with
    | .hundertsatz p k => if (p * k) % 10000 = 0 then some (p * k / 10000 + erhoehungCent) else none
    | .fixbetrag c m => some (c * m + erhoehungCent)

/-- § 8 Abs 3, nur nach seinem Wortlaut: Steht der Auszahlung nach diesem Absatz etwas entgegen? Verlangt sind die grundbücherliche Sicherstellung
    (Eingabe `grundbuecherlichSichergestellt`), verfügbare Mittel im Budget und der Baufortschritt. Ob eine Treuhanderklärung nach
    § 11 Abs 4 diese Voraussetzung erfüllt, sagt § 8 nicht; die Funktion entscheidet es nicht. `false` heißt nur: Abs 3 steht
    nicht entgegen. `none` vor dem 1. Jänner 2018 und außerhalb des Anwendungsbereichs.
    @key p8/abs3 -/
def auszahlungGehindert (grundbuecherlichSichergestellt budgetmittel baufortschritt gilt : Bool) (stichtag : Datum) :
    Option Bool :=
  if !gilt || Datum.lt stichtag fassung2018 then none
  else some (!(grundbuecherlichSichergestellt && budgetmittel && baufortschritt))

/-! ## Sicherstellung (§ 11) -/

/-- § 11 Abs 1 Satz 2: Bei Wohnungseigentum ist das Pfandrecht auf dem Anteil für den Teil des Kredits einzuverleiben, der
    verhältnismäßig auf die Baukosten der Einheit entfällt. `none` vor dem 1. Jänner 2018, außerhalb des Anwendungsbereichs, bei
    unmöglichen Eingaben (Einheit teurer als alle, Baukosten 0) und wenn der Anteil nicht in ganzen Cent aufgeht (keine Rundung
    angeordnet).
    @key p11/abs1/satz2 -/
def teilbetragCent (kreditCent baukostenEinheitCent baukostenGesamtCent : Nat) (gilt : Bool) (stichtag : Datum) : Option Nat :=
  if !gilt || Datum.lt stichtag fassung2018 || baukostenGesamtCent = 0 || baukostenGesamtCent < baukostenEinheitCent then none
  else if (kreditCent * baukostenEinheitCent) % baukostenGesamtCent = 0 then
    some (kreditCent * baukostenEinheitCent / baukostenGesamtCent)
  else none

/-- Die Abschnitte, nach denen gefördert werden kann. -/
inductive Abschnitt where
  | zwei | drei | vier | fuenf | sechs
  deriving DecidableEq, Repr

/-- Der verlangte Rang. -/
inductive Rang where
  /-- „grundsätzlich im Rang vor allen“ verbücherten Pfandrechten: die Regel, Ausnahmen nennt der Text nicht. -/
  | grundsaetzlichErster
  /-- Abs 2 nennt diesen Abschnitt nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 11 Abs 2: Rang des Pfandrechts. `none` vor dem 1. Jänner 2018 und außerhalb des Anwendungsbereichs.
    @key p11/abs2 -/
def rang (a : Abschnitt) (gilt : Bool) (stichtag : Datum) : Option Rang :=
  if !gilt || Datum.lt stichtag fassung2018 then none
  else some (match a with
    | .zwei | .vier | .sechs => .grundsaetzlichErster
    | .drei | .fuenf => .nichtGeregelt)

/-- § 11 Abs 3: Ist der Förderungswerber (Wohnungseigentümer) aus der Haftung zu befreien und in die Löschung des Pfandrechts
    einzuwilligen (diese über Antrag)? Erst nach gänzlicher Rückzahlung; vorher sagt der Absatz nichts (`none`). `none` auch vor
    2018 und außerhalb des Anwendungsbereichs.
    @key p11/abs3 -/
def haftungsbefreiung (restschuldCent : Nat) (antrag gilt : Bool) (stichtag : Datum) : Option (Bool × Bool) :=
  if !gilt || Datum.lt stichtag fassung2018 || restschuldCent ≠ 0 then none else some (true, antrag)

/-- § 11 Abs 4: Wer die Treuhanderklärung abgibt. -/
inductive Treuhaender where
  | notar
  | rechtsanwalt
  | andere
  deriving DecidableEq, Repr

/-- § 11 Abs 4: Genügt eine Treuhanderklärung zwischenzeitig als Sicherstellung? Nur wenn die Einverleibung nicht sofort möglich oder
    zweckmäßig ist (`einverleibungNichtSofort`, eine Wertung), sie von einem öffentlichen Notar oder Rechtsanwalt stammt und erklärt,
    dass die Sicherstellung ehestens nach Abs 1 und den Bedingungen samt Rangordnung der Landesregierung erfolgt
    (`inhaltVollstaendig`). `.nein` heißt: Abs 4 lässt sie nicht genügen. `none` vor 2018 und außerhalb des Anwendungsbereichs.
    @key p11/abs4 -/
def treuhandGenuegt (einverleibungNichtSofort : Wertung) (wer : Treuhaender) (inhaltVollstaendig gilt : Bool) (stichtag : Datum) :
    Option Wertung :=
  if !gilt || Datum.lt stichtag fassung2018 then none
  else some (Wertung.und einverleibungNichtSofort (Wertung.ofBool (decide (wer ≠ .andere) && inhaltVollstaendig)))

/-! ## Sätze -/

/-- Ein vollständiger Antrag ohne Hindernis. -/
def musterAntrag : Antrag :=
  { antragGestellt := true, finanzierungGesichert := .ja, mittelVerfuegbar := .ja,
    auslaendischVorrechte := false, diplomatischGenutzt := false }

/-- § 2 Abs 3 und 7 stehen genau dann sicher nicht entgegen, wenn ein Antrag gestellt ist, Finanzierung und Mittel feststehen und der
    Ausschluss für diplomatisch genutzte Gebäude nicht greift. -/
theorem entgegen_genau (a : Antrag) (s : Datum) (hs : Datum.lt s fassung2018 = false) :
    stehtEntgegen a true s = some .nein ↔
      a.antragGestellt = true ∧ a.finanzierungGesichert = .ja ∧ a.mittelVerfuegbar = .ja ∧ diplomatenAusschluss a = false := by
  simp only [stehtEntgegen, hs, Bool.not_true, Bool.or_false, Bool.false_eq_true, ite_false, Option.some.injEq]
  cases h1 : a.antragGestellt <;> cases h2 : a.finanzierungGesichert <;> cases h3 : a.mittelVerfuegbar <;>
    cases h4 : diplomatenAusschluss a <;> decide

/-- Ohne Antrag steht § 2 Abs 3 immer entgegen, gleich wie die Wertungen ausfallen. -/
theorem ohne_antrag (a : Antrag) (s : Datum) (hs : Datum.lt s fassung2018 = false) (h : a.antragGestellt = false) :
    stehtEntgegen a true s = some .ja := by
  simp only [stehtEntgegen, hs, h, Bool.not_true, Bool.or_false, Bool.false_eq_true, ite_false, Option.some.injEq,
    Bool.not_false, Bool.true_or]
  cases a.finanzierungGesichert <;> cases a.mittelVerfuegbar <;> rfl

example : stehtEntgegen { musterAntrag with antragGestellt := false, mittelVerfuegbar := .offen } true ⟨2026, 3, 1⟩ = some .ja :=
  ohne_antrag _ _ (by decide) rfl

theorem ktnwbfg_entgegen_beispiele :
    stehtEntgegen musterAntrag true ⟨2018, 1, 1⟩ = some .nein ∧
    stehtEntgegen musterAntrag true ⟨2017, 12, 31⟩ = none ∧
    stehtEntgegen musterAntrag false ⟨2026, 1, 1⟩ = none ∧
    stehtEntgegen { musterAntrag with finanzierungGesichert := .offen } true ⟨2026, 1, 1⟩ = some .offen ∧
    stehtEntgegen { musterAntrag with finanzierungGesichert := .nein } true ⟨2026, 1, 1⟩ = some .ja ∧
    stehtEntgegen { musterAntrag with mittelVerfuegbar := .nein } true ⟨2026, 1, 1⟩ = some .ja ∧
    stehtEntgegen { musterAntrag with auslaendischVorrechte := true } true ⟨2026, 1, 1⟩ = some .nein ∧
    stehtEntgegen { musterAntrag with diplomatischGenutzt := true } true ⟨2026, 1, 1⟩ = some .nein ∧
    stehtEntgegen { musterAntrag with auslaendischVorrechte := true, diplomatischGenutzt := true } true ⟨2026, 1, 1⟩ = some .ja := by
  decide

theorem ktnwbfg_anwendbar_grenzen :
    anwendbar false none ⟨2018, 1, 1⟩ = some false ∧ anwendbar false none ⟨2018, 1, 2⟩ = some true ∧
    anwendbar true (some 2017) ⟨2026, 1, 1⟩ = some false ∧ anwendbar true (some 2018) ⟨2016, 1, 1⟩ = some true ∧
    anwendbar true none ⟨2026, 1, 1⟩ = none ∧ anwendbar true none ⟨2017, 1, 1⟩ = some false := by decide

theorem reihung_grenzen :
    gehtVor true true ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some true ∧ gehtVor true true ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = some false ∧
    gehtVor true true ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = none ∧ gehtVor false true ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = none ∧
    gehtVor true false ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = none := by decide

theorem zweckbindung_grenzen :
    zweckgebunden true ⟨2000, 12, 31⟩ ⟨2026, 1, 1⟩ = some false ∧ zweckgebunden true ⟨2001, 1, 1⟩ ⟨2026, 1, 1⟩ = some true ∧
    zweckgebunden false ⟨1999, 1, 1⟩ ⟨2026, 1, 1⟩ = some true ∧ zweckgebunden true ⟨1999, 1, 1⟩ ⟨2017, 12, 31⟩ = none := by decide

theorem abgaben_faelle :
    abgabenbefreit .landesverwaltungsabgabe true ⟨2026, 1, 1⟩ = some true ∧
    abgabenbefreit .gemeindeverwaltungsabgabe true ⟨2018, 1, 1⟩ = some true ∧ abgabenbefreit .andere true ⟨2026, 1, 1⟩ = none ∧
    abgabenbefreit .landesverwaltungsabgabe false ⟨2026, 1, 1⟩ = none ∧
    abgabenbefreit .landesverwaltungsabgabe true ⟨2017, 12, 31⟩ = none := by decide

theorem ktnwbfg_kredit_beispiele :
    kreditCent (.hundertsatz 4000 20000000) 0 true ⟨2026, 1, 1⟩ = some 8000000 ∧
    kreditCent (.hundertsatz 3350 20000000) 500000 true ⟨2026, 1, 1⟩ = some 7200000 ∧
    kreditCent (.hundertsatz 3300 101) 0 true ⟨2026, 1, 1⟩ = none ∧
    kreditCent (.fixbetrag 50000 80) 100000 true ⟨2018, 1, 1⟩ = some 4100000 ∧
    kreditCent (.fixbetrag 50000 80) 0 true ⟨2017, 12, 31⟩ = none ∧
    kreditCent (.fixbetrag 50000 80) 0 false ⟨2026, 1, 1⟩ = none := by decide

theorem ktnwbfg_auszahlung_grenzen :
    auszahlungGehindert true true true true ⟨2026, 1, 1⟩ = some false ∧
    auszahlungGehindert false true true true ⟨2026, 1, 1⟩ = some true ∧
    auszahlungGehindert true false true true ⟨2026, 1, 1⟩ = some true ∧
    auszahlungGehindert true true false true ⟨2026, 1, 1⟩ = some true ∧
    auszahlungGehindert true true true true ⟨2017, 12, 31⟩ = none ∧
    auszahlungGehindert true true true false ⟨2026, 1, 1⟩ = none := by decide

/-- § 11 Abs 1 Satz 2: Gehört der Einheit die Gesamtsumme der Baukosten, trägt sie den ganzen Kredit. -/
theorem teilbetrag_genau (k g : Nat) (s : Datum) (hs : Datum.lt s fassung2018 = false) (hg : 0 < g) :
    teilbetragCent k g g true s = some k := by
  have h0 : g ≠ 0 := by omega
  have hmod : (k * g) % g = 0 := Nat.mul_mod_left k g
  have hdiv : k * g / g = k := Nat.mul_div_cancel k hg
  simp [teilbetragCent, hs, h0, hmod, hdiv]

example : teilbetragCent 8000000 30000000 30000000 true ⟨2026, 1, 1⟩ = some 8000000 :=
  teilbetrag_genau 8000000 30000000 ⟨2026, 1, 1⟩ (by decide) (by decide)

theorem ktnwbfg_teilbetrag_beispiele :
    teilbetragCent 8000000 5000000 20000000 true ⟨2026, 1, 1⟩ = some 2000000 ∧
    teilbetragCent 100 1 3 true ⟨2026, 1, 1⟩ = none ∧
    teilbetragCent 100 4 3 true ⟨2026, 1, 1⟩ = none ∧
    teilbetragCent 100 0 0 true ⟨2026, 1, 1⟩ = none ∧
    teilbetragCent 100 1 2 true ⟨2017, 12, 31⟩ = none ∧
    teilbetragCent 100 1 2 false ⟨2026, 1, 1⟩ = none := by decide

theorem rang_faelle :
    rang .zwei true ⟨2026, 1, 1⟩ = some .grundsaetzlichErster ∧ rang .vier true ⟨2018, 1, 1⟩ = some .grundsaetzlichErster ∧
    rang .sechs true ⟨2026, 1, 1⟩ = some .grundsaetzlichErster ∧ rang .drei true ⟨2026, 1, 1⟩ = some .nichtGeregelt ∧
    rang .fuenf true ⟨2026, 1, 1⟩ = some .nichtGeregelt ∧ rang .zwei true ⟨2017, 12, 31⟩ = none ∧
    rang .zwei false ⟨2026, 1, 1⟩ = none := by decide

theorem ktnwbfg_haftung_grenzen :
    haftungsbefreiung 0 true true ⟨2026, 1, 1⟩ = some (true, true) ∧
    haftungsbefreiung 0 false true ⟨2026, 1, 1⟩ = some (true, false) ∧ haftungsbefreiung 1 true true ⟨2026, 1, 1⟩ = none ∧
    haftungsbefreiung 0 true true ⟨2017, 12, 31⟩ = none ∧ haftungsbefreiung 0 true false ⟨2026, 1, 1⟩ = none := by decide

theorem ktnwbfg_treuhand_faelle :
    treuhandGenuegt .ja .notar true true ⟨2026, 1, 1⟩ = some .ja ∧
    treuhandGenuegt .ja .rechtsanwalt true true ⟨2018, 1, 1⟩ = some .ja ∧
    treuhandGenuegt .offen .notar true true ⟨2026, 1, 1⟩ = some .offen ∧
    treuhandGenuegt .offen .andere true true ⟨2026, 1, 1⟩ = some .nein ∧
    treuhandGenuegt .nein .notar true true ⟨2026, 1, 1⟩ = some .nein ∧
    treuhandGenuegt .ja .notar false true ⟨2026, 1, 1⟩ = some .nein ∧
    treuhandGenuegt .ja .notar true true ⟨2017, 12, 31⟩ = none ∧
    treuhandGenuegt .ja .notar true false ⟨2026, 1, 1⟩ = none := by decide

end AustrianLawLean.KtnWBFG.Grundsaetze
