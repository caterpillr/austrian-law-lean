import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Leichen- und Bestattungsgesetz: Totenbeschau, Anzeige des Todesfalls, Unterbringung (§§ 1, 2, 10)

Quelle: RIS, Wiener Leichen- und Bestattungsgesetz (Wr. LBG), Gesetzesnummer 20000276, Fassung vom 13. Dezember 2026,
CC BY 4.0. Zitiert werden § 1 (`LWI40012817`, gilt seit 29. 9. 2018), § 2 (`LWI40005112`, seit 1. 1. 2014), § 10
(`LWI40016399`, seit 14. 12. 2023) und, nur für die Strafhöhe, § 36 (`LWI40016408`, seit 14. 12. 2023).

**§ 1 Abs 2 bis 5** (Auszug): „(2) Als Leichen gelten auch: 1. Leichenteile, 2. nicht lebendgeborene Leibesfrüchte durch
Totgeburt oder Fehlgeburt. (3) Eine Totgeburt liegt vor, wenn unabhängig von der Schwangerschaftsdauer bei einer
Leibesfrucht nach dem vollständigen Austritt aus dem Mutterleib entweder keine Atmung eingesetzt hat oder kein anderes
Lebenszeichen erkennbar ist, wie Herzschlag, Pulsation der Nabelschnur oder deutliche Bewegung willkürlicher Muskeln,
gleichgültig, ob die Nabelschnur durchgeschnitten wurde oder nicht oder ob die Plazenta ausgestoßen wurde oder nicht.
Das Geburtsgewicht der Leibesfrucht muss mindestens 500 Gramm aufweisen. (4) Eine Fehlgeburt liegt vor, wenn bei einer
Leibesfrucht keines der unter Abs. 3 angeführten Lebenszeichen vorhanden war und die Leibesfrucht ein Geburtsgewicht
von weniger als 500 Gramm aufweist. (5) Ausgenommen von der Totenbeschau sind: 1. Gebeine und Skelette, 2. Fehlgeburten
unter einer Scheitelsteißlänge von 120 mm.“

**§ 2** (Auszug): „(1) Jeder Todesfall ist dem Magistrat zum Zweck der Totenbeschau unverzüglich anzuzeigen. (2) Zur
Erstattung der Anzeige des Todesfalls nach diesem Gesetz sind bei Kenntnis des Todesfalls verpflichtet: 1.
Familienangehörige (einschließlich der eingetragenen Partnerin oder des eingetragenen Partners) der verstorbenen Person;
2. Mitbewohner; 3. Personen, die den Verstorbenen behandelt, betreut oder gepflegt haben; 4. Inhaber eines
Beherbergungsbetriebes; 5. jedermann, der den Todesfall bemerkt, die Leiche auffindet oder vom Todesfall sonst Kenntnis
erlangt. (3) Die Anzeigepflicht besteht für jede der im Abs. 2 angeführten Personen nur dann, wenn eine in der
Reihenfolge früher genannte Person nicht vorhanden ist. (4) Zur Erstattung der Anzeige des Todesfalls sind bezüglich der
in einer bettenführenden Krankenanstalt verstorbenen Patienten und bezüglich der in einer anderen Anstalt oder
Einrichtung verstorbenen Bewohner jeweils die Leiter verpflichtet. (5) Die Anzeige kann auch von einem befugten
Bestattungsunternehmen erstattet werden, wenn das Bestattungsunternehmen dem zur Anzeige Verpflichteten die Erstattung
der Anzeige zugesagt hat. In diesem Fall geht die Verpflichtung zur Anzeige auf das Bestattungsunternehmen über. (6) Bei
Totgeburten und Fehlgeburten ist der beigezogene Arzt oder die beigezogene Hebamme zur Anzeige verpflichtet, und zwar
ohne Rücksicht darauf, ob die Anzeige bereits von einer anderen Person erstattet wurde oder hätte erstattet werden
sollen.“

**§ 10 Abs 1** (Auszug): „Verstorbene sind nach Vornahme der Totenbeschau unverzüglich in einer Leichenkammer einer
Bestattungsanlage unterzubringen. Die Unterbringung von Verstorbenen in Leichenkammern sowie in Kühlanlagen von
Krankenanstalten bis zur Bestattung darf vier Wochen nicht überschreiten. Davon ausgenommen sind Verstorbene, für die
der Magistrat die Bestattung gemäß § 19 Abs. 6 zu veranlassen hat und Verstorbene, die thanatopraktisch behandelt
wurden.“

**§ 36 Abs 1 Z 1 und 12, Abs 2** (Auszug): Eine Verwaltungsübertretung begeht, „sofern keine gerichtlich strafbare
Handlung vorliegt, wer: 1. den Vorschriften betreffend die Anzeigepflicht eines Todesfalls nach § 2 zuwiderhandelt; […]
12. den Vorschriften gemäß §§ 10 Abs. 1 und 2, […] zuwiderhandelt“; sie ist „vom Magistrat mit einer Geldstrafe bis zu
20 000 Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen zu bestrafen“.

## Lesarten

* **„Vorhanden“ in § 2 Abs 3** heißt im Modell: die Person ist da *und* kennt den Todesfall (Abs 2 knüpft die Pflicht an
  die „Kenntnis des Todesfalls“). Das Gesetz sagt es nicht ausdrücklich (*Lesart*, keine Rechtsprechung gefunden).
  Wäre bloßes Dasein gemeint, könnte eine nicht informierte Angehörige die Pflicht der Mitbewohner sperren.
* **§ 1 Abs 3, Atmung und andere Lebenszeichen:** Der Wortlaut nennt eine Totgeburt, wenn „entweder keine Atmung
  eingesetzt hat oder kein anderes Lebenszeichen erkennbar ist“; danach genügte schon das Fehlen eines der beiden. Abs 4
  („keines der unter Abs. 3 angeführten Lebenszeichen“) spricht für „weder noch“. Das Modell entscheidet den Fall „genau
  eines von beiden“ nicht: ab 500 Gramm ist er `lesartOffen` (`einordnung_offen_gdw`); unter 500 Gramm ist er nach beiden
  Lesarten weder Tot- noch Fehlgeburt.
* **§ 2 Abs 4 neben Abs 2 und 3:** Abs 4 sagt nicht „nur“; `pflichtige` lässt die Pflicht des Leiters *zusätzlich* zur
  Pflicht nach Abs 2 und 3 bestehen (wörtliche Lesart, eine Festlegung des Modells). Die andere Lesart (in der Anstalt tritt
  der Leiter an die Stelle der Gruppen des Abs 2) rechnet `pflichtigeLeiterAllein`; den Unterschied zeigt
  `lesarten_abs4_weichen_ab`.
* **§ 2 Abs 5:** Die Zusage gilt dem *einzelnen* Verpflichteten (`zusageAn`); nur seine Pflicht geht über.
* **§ 2 Abs 6 und die Ausnahme des § 1 Abs 5 Z 2:** Der Wortlaut des Abs 6 nimmt Fehlgeburten unter 120 mm nicht aus;
  das Modell folgt dem Wortlaut. Ob die Anzeige dort noch sinnvoll ist (es gibt keine Totenbeschau), sagt das Gesetz nicht.
* **Vier Wochen** (§ 10 Abs 1) sind 28 Tage; ob der Tag der Unterbringung mitzählt, sagt das Gesetz nicht. `dauerZulaessig`
  zählt gegebene Tage; `unterbringungBis` rechnet aus dem Datum beide Zählweisen und lässt den Tag dazwischen offen. Es ist die
  Höchstdauer eines Zustands, keine Frist für eine Handlung: Eine Verschiebung auf den nächsten Werktag nennt das Gesetz hier (anders
  als in § 19 Abs 6) nicht, das Modell rechnet sie nicht (*Lesart*).
* **Lebenszeichen und Gewicht** sind Tatsachen des Aufrufers (Pflichtfelder); die Feststellung trifft die Ärztin oder der Arzt.

## Rechtsprechung

Abgefragt (ris.py, mit RIS-Gate): `judikatur "LeichenbestattungsG Wr. 2004"` bei Vwgh (18 Rechtssätze), Vfgh (0), Lvwg (3);
Suchworte ‚Leichen- und Bestattungsgesetz‘ bei Justiz (0). Die Rechtssätze betreffen Privatbegräbnisstätten und die
Parteistellung von Nachbarn (§§ 24a, 25 in älteren Fassungen), siehe `WrLBG/Urne.lean`. Bei der Abfrage nach der Norm
wurde zu §§ 1, 2 und 10 keine Rechtsprechung gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 1 Abs 3 „entweder keine Atmung … oder kein anderes Lebenszeichen“ gegen Abs 4 „keines der … Lebenszeichen“: eine
  Leibesfrucht ab 500 Gramm mit Herzschlag ohne Atmung.

## Befunde

* Ohne jedes Lebenszeichen trennen 500 Gramm die Totgeburt von der Fehlgeburt (`einordnung_gewichtsgrenze`); 120 mm
  Scheitelsteißlänge trennen nur die Fehlgeburt mit Totenbeschau von der ohne (`einordnung_laengengrenze`). Atmung und ein
  anderes Lebenszeichen zusammen schließen bei jedem Gewicht Tot- und Fehlgeburt aus (`lebenszeichen_keine_totgeburt`);
  liegt nur eines von beiden vor, ist der Wortlaut ab 500 Gramm offen (`einordnung_offen_gdw`).
* Die Anzeigepflicht nach § 2 Abs 2 und 3 trifft in der Funktion `anzeigegruppe` höchstens eine Gruppe (Definition); bewiesen ist, dass
  die Familie allen späteren Gruppen vorgeht (`anzeigegruppe_erste`), die Mitbewohner nur ohne Familie zum Zug kommen
  (`mitbewohner_nur_ohne_familie`) und niemand genau dann verpflichtet ist, wenn niemand vorhanden ist
  (`anzeigegruppe_none_gdw`); das sind Entfaltungen der Definition, keine eigene Rechtsfolge.
* Die Frist des § 10 Abs 1 ist scharf: 28 Tage zulässig, 29 nicht (`unterbringung_grenze`); ausgenommene Verstorbene
  unterliegen ihr nie (`unterbringung_ausnahme`).

## Nicht modelliert

* § 1 Abs 1, 6, 7 (Zweck der Totenbeschau, Daten), § 3 (Anzeige an die Landespolizeidirektion bei Todesfällen und
  Leichenfunden an öffentlichen Orten: unabhängig von § 2, Wortlaut ohne Rechenregel), §§ 4 bis 9 (Durchführung der
  Totenbeschau, Verpflichtungen, Todesbescheinigung, Totenbeschauprotokoll mit zehn Jahren Aufbewahrung, Verordnung), § 10
  Abs 2 bis 7 (Aufbahrung).
* Wer „Familienangehörige“, „Mitbewohner“ oder „Inhaber eines Beherbergungsbetriebes“ im Einzelfall ist.
* Die Höhe der Strafe im Einzelfall (nur die Obergrenze, `strafeHoechstCent`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 10, 36 Wiener Leichen- und Bestattungsgesetz (Tot- und Fehlgeburt, Anzeigepflicht in der Reihenfolge, vier Wochen Unterbringung) | `einordnung_gewichtsgrenze`, `einordnung_laengengrenze`, `unterbringung_grenze`, `einordnung_offen_gdw`

namespace AustrianLawLean.WrLBG.Totenbeschau

open AustrianLawLean.Grundlagen.Wertung Wertung

/-! ## § 1 Abs 2 bis 5: Leibesfrüchte -/

/-- Die Einordnung einer Leibesfrucht nach § 1 Abs 3 bis 5 Wr. LBG. -/
inductive Einordnung where
  /-- Weder Tot- noch Fehlgeburt wegen Atmung oder eines anderen Lebenszeichens nach dem vollständigen Austritt (§ 1 Abs 3
      und 4); mehr sagt der Konstruktor nicht (er umfasst auch die Leibesfrucht mit nur einem Zeichen unter 500 Gramm). Stirbt das
      Kind danach, ist es eine Leiche nach § 1 Abs 1; das regelt diese Einordnung nicht. -/
  | keineTotOderFehlgeburt
  /-- § 1 Abs 3: kein Lebenszeichen und mindestens 500 Gramm. -/
  | totgeburt
  /-- § 1 Abs 4: kein Lebenszeichen, weniger als 500 Gramm, Scheitelsteißlänge mindestens 120 mm: Totenbeschau. -/
  | fehlgeburtMitBeschau
  /-- § 1 Abs 4 und 5 Z 2: kein Lebenszeichen, weniger als 500 Gramm, Scheitelsteißlänge unter 120 mm: ausgenommen. -/
  | fehlgeburtOhneBeschau
  /-- § 1 Abs 3: mindestens 500 Gramm und genau eines von beiden (Atmung, anderes Lebenszeichen): Ob Totgeburt, hängt an
      der Lesart des „entweder … oder“ (siehe Kopf). -/
  | lesartOffen
  deriving DecidableEq, Repr

/-- Tatsachen zur Leibesfrucht (Pflichtfelder, keine Voreinstellung). -/
structure Leibesfrucht where
  /-- Nach dem vollständigen Austritt aus dem Mutterleib hat die Atmung eingesetzt (§ 1 Abs 3). -/
  atmung : Bool
  /-- Ein anderes Lebenszeichen ist erkennbar (§ 1 Abs 3: Herzschlag, Pulsation der Nabelschnur, deutliche Bewegung
      willkürlicher Muskeln). -/
  anderesLebenszeichen : Bool
  /-- Geburtsgewicht in Gramm (§ 1 Abs 3 Satz 2, Abs 4). -/
  gewichtGramm : Nat
  /-- Scheitelsteißlänge in Millimetern (§ 1 Abs 5 Z 2). -/
  scheitelSteisslaengeMm : Nat
  deriving Repr

/-- § 1 Abs 3 bis 5: Einordnung einer Leibesfrucht. Mit beiden Zeichen ist sie keine Tot- oder Fehlgeburt. Mit genau
    einem ist sie unter 500 Gramm ebenfalls keine (Abs 3 Satz 2, Abs 4), ab 500 Gramm hängt es an der Lesart. Ohne Zeichen
    trennt das Geburtsgewicht von 500 Gramm (Abs 3 Satz 2: „mindestens“, Abs 4: „weniger als“) Tot- und Fehlgeburt; bei
    der Fehlgeburt nimmt Abs 5 Z 2 jene „unter einer Scheitelsteißlänge von 120 mm“ von der Totenbeschau aus. -/
def einordnung (l : Leibesfrucht) : Einordnung :=
  if l.atmung && l.anderesLebenszeichen then .keineTotOderFehlgeburt
  else if l.atmung || l.anderesLebenszeichen then
    if 500 ≤ l.gewichtGramm then .lesartOffen else .keineTotOderFehlgeburt
  else if 500 ≤ l.gewichtGramm then .totgeburt
  else if l.scheitelSteisslaengeMm < 120 then .fehlgeburtOhneBeschau
  else .fehlgeburtMitBeschau

/-- Totgeburt nach der wörtlichen Lesart des § 1 Abs 3: Es fehlt die Atmung *oder* das andere Lebenszeichen. -/
def totgeburtEntwederOder (l : Leibesfrucht) : Bool :=
  (!l.atmung || !l.anderesLebenszeichen) && decide (500 ≤ l.gewichtGramm)

/-- Totgeburt nach der Lesart „weder noch“ (im Zusammenhang mit Abs 4): Es fehlen beide. -/
def totgeburtWederNoch (l : Leibesfrucht) : Bool :=
  (!l.atmung && !l.anderesLebenszeichen) && decide (500 ≤ l.gewichtGramm)

/-- § 1 Abs 3: Die Einordnung ist genau dann offen, wenn die beiden Lesarten verschieden entscheiden. -/
theorem einordnung_offen_gdw (l : Leibesfrucht) :
    einordnung l = .lesartOffen ↔ totgeburtEntwederOder l ≠ totgeburtWederNoch l := by
  obtain ⟨a, b, g, mm⟩ := l
  cases a <;> cases b <;> by_cases h : 500 ≤ g <;>
    simp [einordnung, totgeburtEntwederOder, totgeburtWederNoch, h] <;> split <;> simp

/-- Entscheidet die Einordnung auf Totgeburt, tun es beide Lesarten. -/
theorem einordnung_totgeburt_gdw (l : Leibesfrucht) :
    einordnung l = .totgeburt ↔ totgeburtEntwederOder l = true ∧ totgeburtWederNoch l = true := by
  obtain ⟨a, b, g, mm⟩ := l
  cases a <;> cases b <;> by_cases h : 500 ≤ g <;>
    simp [einordnung, totgeburtEntwederOder, totgeburtWederNoch, h] <;> split <;> simp

/-- Beispiel: 3 000 Gramm, Herzschlag ohne Atmung: nach dem „entweder … oder“ eine Totgeburt, nach „weder noch“ keine. -/
theorem herzschlag_ohne_atmung :
    einordnung ⟨false, true, 3000, 500⟩ = .lesartOffen ∧ totgeburtEntwederOder ⟨false, true, 3000, 500⟩ = true ∧
    totgeburtWederNoch ⟨false, true, 3000, 500⟩ = false := by decide

/-- § 1 Abs 5 Z 2: von der Totenbeschau ausgenommen ist nur die Fehlgeburt unter 120 mm. (Gebeine und Skelette nach Z 1
    sind kein Teil dieser Einordnung.) -/
def vonTotenbeschauAusgenommen : Einordnung → Bool
  | .fehlgeburtOhneBeschau => true
  | _ => false

/-- § 1 Abs 3 und 4: Atmung und ein anderes Lebenszeichen zusammen schließen Tot- und Fehlgeburt aus, gleich wie leicht die
    Leibesfrucht ist (nach beiden Lesarten). -/
theorem lebenszeichen_keine_totgeburt (l : Leibesfrucht) (ha : l.atmung = true) (hb : l.anderesLebenszeichen = true) :
    einordnung l = .keineTotOderFehlgeburt := by
  simp [einordnung, ha, hb]

/-- § 1 Abs 3 Satz 2 und Abs 4: Gewichtsgrenze genau bei 500 Gramm (ohne Lebenszeichen): 500 Gramm ist Totgeburt,
    499 Gramm Fehlgeburt (bei mindestens 120 mm Länge, Hypothese `hmm`; darunter ist die Fehlgeburt ohne Beschau eine
    andere Einordnung). -/
theorem einordnung_gewichtsgrenze (mm : Nat) (hmm : 120 ≤ mm) :
    einordnung ⟨false, false, 500, mm⟩ = .totgeburt ∧ einordnung ⟨false, false, 499, mm⟩ = .fehlgeburtMitBeschau := by
  simp [einordnung]
  omega

/-- § 1 Abs 5 Z 2: Längengrenze genau bei 120 mm: 119 mm ist ausgenommen, 120 mm nicht. -/
theorem einordnung_laengengrenze :
    einordnung ⟨false, false, 300, 119⟩ = .fehlgeburtOhneBeschau ∧
    einordnung ⟨false, false, 300, 120⟩ = .fehlgeburtMitBeschau := by decide

/-- Nicht-Leerheit: Jeder Ausgang von `einordnung` kommt vor. -/
theorem einordnung_ausgaenge :
    einordnung ⟨true, true, 700, 300⟩ = .keineTotOderFehlgeburt ∧ einordnung ⟨true, false, 499, 300⟩ = .keineTotOderFehlgeburt ∧
    einordnung ⟨true, false, 500, 300⟩ = .lesartOffen ∧ einordnung ⟨false, false, 3200, 500⟩ = .totgeburt ∧
    einordnung ⟨false, false, 400, 200⟩ = .fehlgeburtMitBeschau ∧
    einordnung ⟨false, false, 20, 80⟩ = .fehlgeburtOhneBeschau := by
  decide

/-- Nur die Fehlgeburt unter 120 mm ist von der Totenbeschau ausgenommen (§ 1 Abs 5 Z 2): für jede Einordnung genau dann,
    wenn sie `fehlgeburtOhneBeschau` ist. -/
theorem ausgenommen_gdw (e : Einordnung) :
    vonTotenbeschauAusgenommen e = true ↔ e = .fehlgeburtOhneBeschau := by
  cases e <;> simp [vonTotenbeschauAusgenommen]

/-- Totgeburt und Fehlgeburt ab 120 mm sind nicht ausgenommen (Folgerung aus `ausgenommen_gdw`, Satz zu § 1 Abs 5 Z 2). -/
theorem totgeburt_nicht_ausgenommen (l : Leibesfrucht) (h : einordnung l = .totgeburt ∨ einordnung l = .fehlgeburtMitBeschau) :
    vonTotenbeschauAusgenommen (einordnung l) = false := by
  rcases h with h | h <;> simp [h, vonTotenbeschauAusgenommen]

/-! ## § 2: Anzeige des Todesfalls -/

/-- Die Gruppen des § 2 Abs 2 in der Reihenfolge des Gesetzes (Z 1 bis 5). -/
inductive Gruppe where
  /-- Z 1: Familienangehörige (einschließlich eingetragene Partnerin oder Partner). -/
  | familie
  /-- Z 2: Mitbewohner. -/
  | mitbewohner
  /-- Z 3: Personen, die den Verstorbenen behandelt, betreut oder gepflegt haben. -/
  | betreuung
  /-- Z 4: Inhaber eines Beherbergungsbetriebes. -/
  | beherbergung
  /-- Z 5: jedermann, der den Todesfall bemerkt, die Leiche auffindet oder sonst Kenntnis erlangt. -/
  | jedermann
  deriving DecidableEq, Repr

/-- Welche Gruppen des § 2 Abs 2 mit Kenntnis des Todesfalls „vorhanden“ sind (Lesart, siehe Kopf). Pflichtfelder. -/
structure Anwesenheit where
  familie : Bool
  mitbewohner : Bool
  betreuung : Bool
  beherbergung : Bool
  jedermann : Bool
  deriving Repr

/-- § 2 Abs 2 und 3: die Gruppe, die die Anzeige erstatten muss: die erste der Reihenfolge, die vorhanden ist.
    `none`, wenn keine Gruppe vorhanden ist. -/
def anzeigegruppe (a : Anwesenheit) : Option Gruppe :=
  if a.familie then some .familie
  else if a.mitbewohner then some .mitbewohner
  else if a.betreuung then some .betreuung
  else if a.beherbergung then some .beherbergung
  else if a.jedermann then some .jedermann
  else none

/-- Ausgewiesen (Entfaltung der Definition). § 2 Abs 3: Ist eine Familienangehörige vorhanden, trifft die Pflicht sie und keine spätere Gruppe. -/
theorem anzeigegruppe_erste (a : Anwesenheit) (h : a.familie = true) : anzeigegruppe a = some .familie := by
  simp [anzeigegruppe, h]

/-- § 2 Abs 3: Die Pflicht der Mitbewohner besteht nur, wenn keine Familienangehörige vorhanden ist (Gegenstück zu
    `anzeigegruppe_erste`, in einer Richtung bewiesen: trifft sie die Mitbewohner, fehlt die Familie). -/
theorem mitbewohner_nur_ohne_familie (a : Anwesenheit) (h : anzeigegruppe a = some .mitbewohner) :
    a.familie = false := by
  cases hf : a.familie <;> simp_all [anzeigegruppe]

/-- § 2 Abs 3: Die Pflicht trifft höchstens eine Gruppe, und sie fehlt nur, wenn niemand vorhanden ist. -/
theorem anzeigegruppe_none_gdw (a : Anwesenheit) :
    anzeigegruppe a = none ↔
      (a.familie = false ∧ a.mitbewohner = false ∧ a.betreuung = false ∧ a.beherbergung = false ∧
        a.jedermann = false) := by
  cases a with
  | mk f m b h j => cases f <;> cases m <;> cases b <;> cases h <;> cases j <;> simp [anzeigegruppe]

/-- Wer zur Anzeige verpflichtet sein kann (§ 2 Abs 2, 4, 5, 6). -/
inductive Stelle where
  /-- Abs 2 und 3: eine Gruppe. -/
  | gruppe (g : Gruppe)
  /-- Abs 4: der Leiter der bettenführenden Krankenanstalt oder der Anstalt oder Einrichtung. -/
  | leiter
  /-- Abs 6: der beigezogene Arzt oder die beigezogene Hebamme bei Tot- und Fehlgeburt. -/
  | arztHebamme
  /-- Abs 5: das befugte Bestattungsunternehmen, das die Anzeige zugesagt hat. -/
  | bestattungsunternehmen
  deriving DecidableEq, Repr

/-- Tatsachen eines Todesfalls für die Anzeige (Pflichtfelder). -/
structure Todesfall where
  /-- Verstorben als Patient einer bettenführenden Krankenanstalt oder als Bewohner einer anderen Anstalt oder
      Einrichtung (§ 2 Abs 4). -/
  inAnstalt : Bool
  /-- Wer von den Gruppen des Abs 2 vorhanden ist. -/
  anwesend : Anwesenheit
  /-- Ist die Leiche eine Tot- oder Fehlgeburt (§ 2 Abs 6)? Das Modell folgt dem Wortlaut: auch die Fehlgeburt unter
      120 mm. -/
  totOderFehlgeburt : Bool
  /-- War ein Arzt oder eine Hebamme beigezogen? § 2 Abs 6 verpflichtet „der beigezogene Arzt oder die beigezogene
      Hebamme“. -/
  arztOderHebammeBeigezogen : Bool
  /-- Hat ein befugtes Bestattungsunternehmen einer Stelle die Anzeige zugesagt (§ 2 Abs 5)? Die Stelle. -/
  zusageAn : Option Stelle
  deriving Repr

/-- § 2 Abs 2 bis 4 und 6, ohne Abs 5: die Stellen, die zur Anzeige verpflichtet sind. Der Leiter (Abs 4), die Gruppe
    (Abs 2 und 3) und Arzt oder Hebamme (Abs 6) verpflichten nebeneinander (wörtliche Lesart). -/
def grundstellen (t : Todesfall) : List Stelle :=
  (if t.inAnstalt then [Stelle.leiter] else []) ++
  (match anzeigegruppe t.anwesend with
    | some g => [Stelle.gruppe g]
    | none => []) ++
  (if t.totOderFehlgeburt && t.arztOderHebammeBeigezogen then [Stelle.arztHebamme] else [])

/-- § 2 Abs 5: Hat ein Bestattungsunternehmen die Anzeige zugesagt, geht die Pflicht der Stelle, der es sie zugesagt
    hat, auf das Bestattungsunternehmen über; die anderen Stellen bleiben verpflichtet. -/
def uebernahme (zusage : Option Stelle) (s : Stelle) : Stelle :=
  if zusage = some s then .bestattungsunternehmen else s

/-- § 2: alle zur Anzeige verpflichteten Stellen eines Todesfalls. -/
def pflichtige (t : Todesfall) : List Stelle :=
  (grundstellen t).map (uebernahme t.zusageAn)

/-- § 2 Abs 6: Bei Tot- und Fehlgeburt ist der beigezogene Arzt oder die beigezogene Hebamme verpflichtet (ohne Zusage eines
    Bestattungsunternehmens an diese Stelle). Das Modell hat keine Eingabe für schon erstattete Anzeigen; nach Abs 6 kommt es
    darauf nicht an. -/
theorem arzt_hebamme_pflichtig (t : Todesfall) (h : t.totOderFehlgeburt = true) (hb : t.arztOderHebammeBeigezogen = true)
    (hz : t.zusageAn ≠ some .arztHebamme) : Stelle.arztHebamme ∈ pflichtige t := by
  simp only [pflichtige, grundstellen, h, hb, Bool.and_self, ite_true]
  apply List.mem_map.mpr
  refine ⟨Stelle.arztHebamme, by simp, ?_⟩
  simp [uebernahme, hz]

/-- § 2 Abs 6: War niemand beigezogen, trifft die Pflicht des Abs 6 niemanden. -/
theorem ohne_beiziehung_keine_pflicht (t : Todesfall) (hb : t.arztOderHebammeBeigezogen = false) :
    Stelle.arztHebamme ∉ grundstellen t := by
  simp only [grundstellen, hb, Bool.and_false]
  cases h : anzeigegruppe t.anwesend <;> simp

/-- Beispiel zu § 2 Abs 5: Hat das Bestattungsunternehmen der verpflichteten Familie die Anzeige zugesagt, ist das Unternehmen
    verpflichtet und die Familie ist es nicht mehr (kein Anstaltstod, keine Totgeburt). -/
theorem beispiel_zusage_ersetzt_familie :
    pflichtige ⟨false, ⟨true, true, false, false, true⟩, false, false, some (.gruppe .familie)⟩ = [.bestattungsunternehmen] := by
  decide

/-- Beispiel für Abs 2 und 3: Wohnen Familie und Mitbewohner da, trifft die Pflicht nur die Familie. -/
theorem beispiel_familie_vor_mitbewohner :
    pflichtige ⟨false, ⟨true, true, false, false, true⟩, false, false, none⟩ = [.gruppe .familie] := by decide

/-- Beispiel für Abs 3: Ohne Familie, aber mit Mitbewohner trifft es den Mitbewohner. -/
theorem beispiel_mitbewohner :
    pflichtige ⟨false, ⟨false, true, false, false, true⟩, false, false, none⟩ = [.gruppe .mitbewohner] := by decide

/-- Beispiel für Abs 4: Im Pflegeheim ist der Leiter verpflichtet, daneben (wörtliche Lesart) die Familie. -/
theorem beispiel_pflegeheim :
    pflichtige ⟨true, ⟨true, false, false, false, false⟩, false, false, none⟩ = [.leiter, .gruppe .familie] := by decide

/-- Beispiel für Abs 6: Bei einer Totgeburt in der Klinik sind Leiter, Familie und Arzt oder Hebamme verpflichtet. -/
theorem beispiel_totgeburt :
    pflichtige ⟨true, ⟨true, false, false, false, false⟩, true, true, none⟩ =
      [.leiter, .gruppe .familie, .arztHebamme] := by decide

/-- Beispiel für Abs 6: Totgeburt ohne beigezogenen Arzt und ohne Hebamme: nur die übrigen Stellen. -/
theorem beispiel_totgeburt_ohne_beiziehung :
    pflichtige ⟨false, ⟨true, false, false, false, false⟩, true, false, none⟩ = [.gruppe .familie] := by decide

/-- Beispiel: Wer allein einen Fremden tot auffindet (nur „jedermann“), ist verpflichtet (Abs 2 Z 5); ist niemand da,
    trifft die Pflicht niemanden. -/
theorem beispiel_jedermann_und_niemand :
    pflichtige ⟨false, ⟨false, false, false, false, true⟩, false, false, none⟩ = [.gruppe .jedermann] ∧
    pflichtige ⟨false, ⟨false, false, false, false, false⟩, false, false, none⟩ = [] := by decide

/-- Die andere Lesart zu § 2 Abs 4: In der Anstalt ist „bezüglich“ der Patienten und Bewohner nur der Leiter verpflichtet, die
    Gruppen des Abs 2 sind es nicht; Abs 5 und 6 bleiben. -/
def pflichtigeLeiterAllein (t : Todesfall) : List Stelle :=
  if t.inAnstalt then
    ((grundstellen t).filter fun s => match s with
      | .gruppe _ => false
      | _ => true).map (uebernahme t.zusageAn)
  else pflichtige t

/-- § 2 Abs 4: Die Lesarten weichen im Pflegeheim ab (Familie verpflichtet oder nicht). -/
theorem lesarten_abs4_weichen_ab :
    pflichtige ⟨true, ⟨true, false, false, false, false⟩, false, false, none⟩ = [.leiter, .gruppe .familie] ∧
    pflichtigeLeiterAllein ⟨true, ⟨true, false, false, false, false⟩, false, false, none⟩ = [.leiter] := by decide

/-- Außerhalb einer Anstalt stimmen beide Lesarten überein. -/
theorem lesarten_abs4_gleich_ausserhalb (t : Todesfall) (h : t.inAnstalt = false) :
    pflichtigeLeiterAllein t = pflichtige t := by
  simp [pflichtigeLeiterAllein, h]

/-! ## § 10 Abs 1: Dauer der Unterbringung -/

/-- Tatsachen zur Unterbringung eines Verstorbenen in der Leichenkammer oder Kühlanlage (Pflichtfelder). -/
structure Unterbringung where
  /-- Bisherige Dauer der Unterbringung in Tagen. -/
  tage : Nat
  /-- Der Magistrat hat die Bestattung nach § 19 Abs 6 zu veranlassen (Ausnahme nach § 10 Abs 1 Satz 3). -/
  magistratVeranlasstBestattung : Bool
  /-- Der Verstorbene wurde thanatopraktisch behandelt (Ausnahme nach § 10 Abs 1 Satz 3). -/
  thanatopraktisch : Bool
  deriving Repr

/-- § 10 Abs 1 Satz 2: Höchstdauer vier Wochen, im Modell 28 Tage (Lesart, siehe Kopf). -/
def hoechstdauerTage : Nat := 28

/-- § 10 Abs 1 Satz 2 und 3: Die Dauer der Unterbringung ist zulässig, wenn sie vier Wochen nicht überschreitet oder
    eine der beiden Ausnahmen besteht. -/
def dauerZulaessig (u : Unterbringung) : Bool :=
  decide (u.tage ≤ hoechstdauerTage) || u.magistratVeranlasstBestattung || u.thanatopraktisch

/-- § 10 Abs 1: Grenze beidseitig: 28 Tage sind zulässig, 29 nicht (ohne Ausnahme). -/
theorem unterbringung_grenze :
    dauerZulaessig ⟨28, false, false⟩ = true ∧ dauerZulaessig ⟨29, false, false⟩ = false := by decide

/-- § 10 Abs 1 Satz 3: Wer unter eine der Ausnahmen fällt, unterliegt der Höchstdauer nie. -/
theorem unterbringung_ausnahme (u : Unterbringung)
    (h : u.magistratVeranlasstBestattung = true ∨ u.thanatopraktisch = true) : dauerZulaessig u = true := by
  rcases h with h | h <;> simp [dauerZulaessig, h]

/-- Nicht-Leerheit: Beide Ausnahmen kommen vor und befreien auch nach 60 Tagen. -/
theorem unterbringung_ausnahmen_beispiele :
    dauerZulaessig ⟨60, true, false⟩ = true ∧ dauerZulaessig ⟨60, false, true⟩ = true ∧
    dauerZulaessig ⟨60, false, false⟩ = false := by decide

/-- § 10 Abs 1 Satz 2 aus dem Datum: der letzte Tag, an dem die Unterbringung die vier Wochen nicht überschreitet. Zählt der
    Tag der Unterbringung mit, ist es der 27. Tag danach, sonst der 28.; das Gesetz sagt es nicht. Ohne die Ausnahmen des
    Satzes 3 (siehe `dauerZulaessig`). -/
def unterbringungBis (beginn : AVG.Fristen.Datum) : Grundlagen.Fristende.Ende :=
  Grundlagen.Fristende.Ende.aus (beginn.toTag + 27) (beginn.toTag + 28)

/-- Beginn am 1. Dezember 2026: bis 28. Dezember zulässig nach beiden Zählweisen, am 29. offen, ab 30. nicht mehr. -/
theorem unterbringung_datum_grenze :
    (unterbringungBis ⟨2026, 12, 1⟩).rechtzeitig (AVG.Fristen.Datum.toTag ⟨2026, 12, 28⟩) = .ja ∧
    (unterbringungBis ⟨2026, 12, 1⟩).rechtzeitig (AVG.Fristen.Datum.toTag ⟨2026, 12, 29⟩) = .offen ∧
    (unterbringungBis ⟨2026, 12, 1⟩).rechtzeitig (AVG.Fristen.Datum.toTag ⟨2026, 12, 30⟩) = .nein := by
  decide +kernel

/-! ## § 36: Strafrahmen -/

/-- § 36 Abs 2: Obergrenze der Geldstrafe in Cent (20 000 Euro) für Verstöße gegen § 2 (§ 36 Abs 1 Z 1) und § 10 Abs 1
    (§ 36 Abs 1 Z 12), sofern keine gerichtlich strafbare Handlung vorliegt. Die Ersatzfreiheitsstrafe ist höchstens
    vier Wochen. -/
def strafeHoechstCent : Nat := 2_000_000

/-- **Beispiel (§ 2 Abs 2 Z 3 und Z 4):** Ohne Familie und Mitbewohner trifft die Pflicht die Betreuung vor der Beherbergung. -/
example : anzeigegruppe ⟨false, false, true, true, true⟩ = some .betreuung ∧
    anzeigegruppe ⟨false, false, false, true, true⟩ = some .beherbergung := by decide

end AustrianLawLean.WrLBG.Totenbeschau
