import AustrianLawLean.VStG.Verjaehrung

/-!
# Strafen und Verfolgungsverjährung nach dem WAG 2018 (§§ 94, 95, 96, 100, 102 WAG 2018)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wertpapieraufsichtsgesetz 2018 (WAG 2018), Gesetzesnummer `20009943`: § 94 (`NOR40195490`), § 95 (`NOR40281429`), § 96 (`NOR40270935`), § 100 (`NOR40279203`), § 102 (`NOR40281430`).
Eine zum 1. 1. 2027 oder später kundgemachte andere Fassung dieser Paragraphen gibt es nicht (Abfrage mit Stichtag 2. 1. 2027 liefert dieselben Normen).

Zitate:
* **§ 94 WAG 2018:** „mit Geldstrafe bis zu 5 Millionen Euro oder bis zum Zweifachen des aus dem Verstoß gezogenen Nutzens, soweit sich dieser beziffern lässt, zu bestrafen“
* **§ 95 Abs 4 WAG 2018:** „hinsichtlich der Z 1 und 2 mit Geldstrafe bis zu 20 000 Euro und hinsichtlich der Z 3 bis 5 mit Geldstrafe bis zu 100 000 Euro zu bestrafen“
* **§ 96 Abs 3 WAG 2018:** „Die Geldstrafe gemäß Abs. 1 oder 2 beträgt bis zu 5 Millionen Euro oder bis zu dem Zweifachen des aus dem Verstoß gezogenen Nutzens, soweit sich dieser beziffern lässt, oder bis zu 10 vH des jährlichen Gesamtumsatzes gemäß Abs. 4.“
* **§ 96 Abs 4 Satz 1 WAG 2018:** „Der jährliche Gesamtnettoumsatz ist jener, der im letzten geprüften Jahresabschluss ausgewiesen ist.“
* **§ 100 Abs 6 WAG 2018:** „vom Zeitpunkt ihrer Veröffentlichung an während eines Zeitraums von fünf Jahren auf ihrer Internetseite zugänglich bleibt“
* **§ 102 Abs 2 WAG 2018:** „gilt anstelle der Verfolgungsverjährungsfrist des § 31 Abs. 1 VStG eine Frist von 18 Monaten“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Anschluss: `VStG.Verjaehrung` (Fristbeginn nach § 31 Abs 1 VStG, Verfolgungshandlung, Kalender nach § 33 Abs 2 AVG), `WAG.Beratung`, `WAG.Kosten`, `WAG.Aufzeichnung` (die verletzten Pflichten), `BoerseG.Strafen` (das Börsegesetz mit höherem Rahmen).

## Rechtsprechung

Abgefragt: `ris.py judikatur "WAG 2018 §94"` und `"WAG 2018 §95"` beim OGH (`Justiz`); 0 Treffer, kein Rechtssatz. Es wird keine Rechtsprechung zitiert. Zur Fristrechnung bei § 31 VStG siehe den Dateikopf von `VStG.Verjaehrung` (Rechtsprechung dort).

## Befunde

* **„oder“ ohne „höher“ (`hoechstbetrag`, `lesarten_niedrigerer_hoechstens_hoeherer`):** § 94 und § 95 Abs 1 und 2 (natürliche Personen) sowie § 96 Abs 3 (juristische Personen) nennen die Obergrenzen mit „oder“: 5 Millionen Euro, das Zweifache des Nutzens (soweit bezifferbar) und bei juristischen Personen 10 vH des Gesamtumsatzes. Anders als § 141 BörseG (der den höheren Betrag ausdrücklich nennt, siehe `BoerseG.Strafen`)
  sagt das WAG nicht, welche Obergrenze gilt. Das Modell rechnet daher beide Lesarten (`Lesart.hoeherer`: Strafe bis zur höchsten der genannten Obergrenzen; `Lesart.niedrigerer`: Strafe bis zur niedrigsten); die Strafe ist in der engeren Lesart nie höher als in der weiteren. **Lesart, gestützt auf Unionsrecht, keine Entscheidung:** Welche gilt, sagt das WAG nicht; die weite Lesart (`Lesart.hoeherer`) ist die richtlinienkonforme. Art 70 Abs 6 lit h der Richtlinie 2014/65/EU (MiFID II; EU-Amtsblatt, Wortlaut gelesen) verlangt „maximale Geldbußen in mindestens zweifacher Höhe des aus dem Verstoß gezogenen Nutzens, soweit sich dieser beziffern lässt, auch wenn dieser Betrag über die unter den Buchstaben f und g genannten Maximalbeträge hinausgeht.“ Eine Obergrenze, die bei einem Nutzen über 2,5 Millionen Euro bei den 5 Millionen Euro endet (`Lesart.niedrigerer`), erfüllt das nicht. Die Erläuterungen zur Regierungsvorlage 1661 der Beilagen XXV. GP sagen zu §§ 94 bis 96 nur: „Setzt Art. 70 MiFID II um.“ Der Unionsrechtswortlaut allein bindet die Auslegung nicht und ersetzt keine Entscheidung; eine Entscheidung des VwGH oder des BVwG dazu wurde nicht gefunden. Die enge Lesart bleibt als Vergleich im Modell.
* **Juristische Person nur für § 94 und § 95 Abs 1 und 2 (`juristische_person_nur_kernverstoesse`):** § 96 Abs 1 und 2 verweisen nur auf § 94 und § 95 Abs 1 und 2. Für die anderen Verstöße (Abs 3 bis 8, feste Beträge) kennt das Modell keine Geldstrafe gegen die juristische Person und gibt `none` zurück. Das heißt nicht, dass es keine Verantwortlichkeit gibt: Der Verantwortliche (§ 9 VStG) wird nach § 95 bestraft.
* **Feste Beträge (`rahmen`):** § 95 Abs 3 bis 8: 60 000, 20 000 (Jahresabschluss, Ausscheiden aus der Sicherungseinrichtung, Abs 4 Z 1 und 2), 100 000 (Rechnungslegung und Verordnungen, Abs 4 Z 3 und 4, § 95 Abs 5), 20 000 (Abs 6), 60 000 (Abs 7) und 50 000 Euro (Abs 8).
  Z 5 des Abs 4 ist aufgehoben (Anmerkung im RIS-Text); das Modell bildet sie nicht ab.
* **Gesamtnettoumsatz (`umsatzGrenze`):** Die Obergrenze 10 vH des Gesamtumsatzes wird als Zehntel des Umsatzes in Cent gerechnet; weil Geldstrafen ganze Cent sind, ist der Vergleich „betrag ≤ umsatz / 10“ (abgerundet) gleichwertig mit „betrag · 10 ≤ umsatz“ (`umsatzGrenze_gleichwertig`). Welcher Umsatz maßgeblich ist (letzter geprüfter Jahresabschluss, bei Konzerntöchtern der konsolidierte Abschluss der Muttergesellschaft, Schätzung durch die FMA), ist Angabe des Aufrufers.
* **Verfolgungsverjährung 18 Monate (`verfolgungsfristEnde18`, `verfolgungszeitig18`):** Bei Verwaltungsstrafverfahren nach §§ 94, 95 und 96 gilt statt der Jahresfrist des § 31 Abs 1 VStG eine Frist von 18 Monaten. Das Modell rechnet 18 Monate mit der Klemmregel und, wie bei der Jahresfrist des § 31 VStG, mit Verschiebung nach § 33 Abs 2 AVG, wenn der Kalender mitgegeben wird.
  **Lesart:** § 102 Abs 2 sagt nichts zur Verschiebung des Fristendes; sie folgt der Rechtsprechung zu § 31 VStG (siehe `VStG.Verjaehrung`), die Fristlänge allein ändert das Gesetz. Der Fristbeginn ist nach § 31 Abs 1 VStG der Tag, an dem die strafbare Tätigkeit abgeschlossen wurde oder das strafbare Verhalten aufgehört hat; das gibt der Aufrufer an. Die dreijährige Strafbarkeitsverjährung des § 31 Abs 2 VStG bleibt unberührt und wird hier nicht modelliert.
* **Bekanntmachung fünf Jahre (`zugaenglichBis`):** Eine Bekanntmachung nach § 100 bleibt fünf Jahre ab der Veröffentlichung zugänglich (Abs 6); das Modell rechnet das Ende mit `Datum.plusJahre` (Klemmregel). Ob die Fünfjahresfrist den Tag der Veröffentlichung einschließt, sagt das Gesetz nicht (Lesart: bis zum gleichen Kalendertag fünf Jahre später).
* **Ausgewiesen:** `juristische_person_nur_kernverstoesse`, `lesarten_niedrigerer_hoechstens_hoeherer` (Vergleich zweier Definitionen) und `umsatzGrenze_gleichwertig` entfalten Definitionen; `strafen_beispiele` sind Rechenbeispiele.

**Annahmen:** Alle Beträge in Cent. Den Nutzen aus dem Verstoß und den Umsatz liefert der Aufrufer; `none` beim Nutzen heißt „nicht bezifferbar“. Ob ein Verstoß vorliegt, prüft das Modell nicht; es nennt nur die Obergrenze.

## Nicht modelliert

* Die Strafbemessung im Einzelnen (§ 97 Abs 1: Schwere, Dauer, Verantwortung, Finanzkraft, Gewinne, Verluste Dritter, Zusammenarbeit, frühere Verstöße, systemrelevante Auswirkungen), die Ersatzfreiheitsstrafe, die gerichtliche Strafbarkeit nach § 95 Abs 10 (Freiheitsstrafe bis zu sechs Monaten).
* Die Meldung von Verstößen (§ 98), die Meldung an die ESMA (§ 99), der Rechtsschutz gegen Veröffentlichungen (§ 101), die anonyme Veröffentlichung nach § 100 Abs 3 und das Absehen davon nach Abs 4, der Betrag von 30 000 Euro bei der Vollstreckung (§ 102 Abs 3, anstelle des Betrags nach § 5 Abs 3 VVG), der Wegfall der Strafe bei nachgeholter Anzeige (§ 95 Abs 9).
* Die Verwendung der Geldstrafen (§ 102 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WAG.Strafen

open AustrianLawLean.AVG.Fristen

/-- Die Verstöße (Auswahl der Strafrahmen) nach §§ 94 und 95. -/
inductive Verstoss where
  /-- § 94: Wertpapierdienstleistung ohne die erforderliche Berechtigung. -/
  | ohneBerechtigung
  /-- § 95 Abs 1: Verstoß gegen Verhaltens- und Organisationspflichten (zum Beispiel §§ 33, 40, 48, 56, 57, 58, 60). -/
  | verhaltenspflichten
  /-- § 95 Abs 2: Melde- oder Veröffentlichungspflichten nach Titel II der Verordnung (EU) Nr. 600/2014 nicht rechtzeitig, nicht vollständig oder unwahr. -/
  | transparenzpflichtenMifir
  /-- § 95 Abs 3: Informationspflichten nach § 73 Abs 6 bis 9, § 36 Abs 6b oder zur Nachhaltigkeit. -/
  | informationspflichtenAbs3
  /-- § 95 Abs 4 Z 1 und 2: Jahresabschluss nicht rechtzeitig vorgelegt oder Ausscheiden aus der Sicherungseinrichtung nicht angezeigt. -/
  | jahresabschlussUndAusscheiden
  /-- § 95 Abs 4 Z 3 und 4: Rechnungslegung, Abschlussprüfung oder Verordnungen der FMA. -/
  | rechnungslegung
  /-- § 95 Abs 5: Abschlussprüfer verletzt Meldepflicht. -/
  | abschlusspruefer
  /-- § 95 Abs 6: Anzeige unterlassen. -/
  | anzeigeUnterlassen
  /-- § 95 Abs 7: Pflichten der §§ 34 bis 36 BWG. -/
  | bwgPflichten
  /-- § 95 Abs 8: Verstoß gegen § 37 Abs 4 bis 8. -/
  | vermittlerpflichten
  deriving DecidableEq, Repr

/-- Der Rahmen der Geldstrafe in Cent. -/
inductive Rahmen where
  /-- Feste Obergrenze (Cent). -/
  | fest (hoechstCent : Nat)
  /-- Obergrenze fünf Millionen Euro oder das Zweifache des Nutzens; der Wert ist der feste Teil (Cent), der Nutzen kommt vom Aufrufer. -/
  | festOderNutzen (festCent : Nat)
  deriving DecidableEq, Repr

/-- Der Strafrahmen nach §§ 94 und 95 für den Verantwortlichen (natürliche Person). -/
def rahmen : Verstoss → Rahmen
  | .ohneBerechtigung => .festOderNutzen 500000000
  | .verhaltenspflichten => .festOderNutzen 500000000
  | .transparenzpflichtenMifir => .festOderNutzen 500000000
  | .informationspflichtenAbs3 => .fest 6000000
  | .jahresabschlussUndAusscheiden => .fest 2000000
  | .rechnungslegung => .fest 10000000
  | .abschlusspruefer => .fest 10000000
  | .anzeigeUnterlassen => .fest 2000000
  | .bwgPflichten => .fest 6000000
  | .vermittlerpflichten => .fest 5000000

/-- Wer wird bestraft? -/
inductive Taeter where
  /-- Der Verantwortliche eines Rechtsträgers (natürliche Person, § 9 VStG): § 94, § 95. -/
  | natuerlich
  /-- Die juristische Person: § 96, nur für Verstöße nach § 94 und § 95 Abs 1 und 2. -/
  | juristisch
  deriving DecidableEq, Repr

/-- Welche der mit „oder“ verbundenen Obergrenzen gilt? **Lesart:** das Gesetz sagt es nicht; die höhere ist die richtlinienkonforme (Art 70 Abs 6 lit h MiFID II, siehe Befunde; keine Entscheidung). -/
inductive Lesart where
  /-- Die höchste der genannten Obergrenzen. -/
  | hoeherer
  /-- Die niedrigste der genannten Obergrenzen. -/
  | niedrigerer
  deriving DecidableEq, Repr

/-- Die Obergrenze aus dem Umsatz in Cent: ein Zehntel, abgerundet (10 vH, § 96 Abs 3). -/
def umsatzGrenze (umsatzCent : Nat) : Nat := umsatzCent / 10

/-- Kleinerer Wert aus einer Zahl und, falls vorhanden, einer weiteren. -/
def optMin (a : Nat) (b : Option Nat) : Nat :=
  match b with
  | none => a
  | some x => min a x

/-- Die Höchstgrenze der Geldstrafe in Cent nach der gewählten Lesart. `none`: Das Modell kennt keine Geldstrafe in dieser Konstellation (juristische Person bei festen Beträgen; die Verantwortlichkeit nach § 9 VStG bleibt). -/
def hoechstbetrag (v : Verstoss) (t : Taeter) (l : Lesart) (nutzenCent : Option Nat) (umsatzCent : Option Nat) : Option Nat :=
  match rahmen v, t with
  | .fest n, .natuerlich => some n
  | .fest _, .juristisch => none
  | .festOderNutzen n, .natuerlich =>
      match l with
      | .hoeherer => some (max n ((nutzenCent.map (2 * ·)).getD 0))
      | .niedrigerer => some (optMin n (nutzenCent.map (2 * ·)))
  | .festOderNutzen n, .juristisch =>
      match l with
      | .hoeherer => some (max (max n ((nutzenCent.map (2 * ·)).getD 0)) ((umsatzCent.map umsatzGrenze).getD 0))
      | .niedrigerer => some (optMin (optMin n (nutzenCent.map (2 * ·))) (umsatzCent.map umsatzGrenze))

/-- Letzter Tag der Verfolgungsfrist von 18 Monaten nach § 102 Abs 2. `some k`: mit Verschiebung nach § 33 Abs 2 AVG (Lesart nach der Rechtsprechung zu § 31 VStG); `none`: ohne. -/
def verfolgungsfristEnde18 (kalender : Option Kalender) (beginn : Datum) : Tag :=
  match kalender with
  | none => (plusMonate beginn 18).toTag
  | some k => verschiebe k maxVerschiebung (plusMonate beginn 18).toTag

/-- Wurde binnen der Frist von 18 Monaten eine Verfolgungshandlung gesetzt? `beginn` ist der Tag, an dem die strafbare Tätigkeit abgeschlossen wurde oder das Verhalten aufgehört hat (§ 31 Abs 1 VStG); `handlungen` sind die Tage der Verfolgungshandlungen. -/
def verfolgungszeitig18 (kalender : Option Kalender) (beginn : Datum) (handlungen : List Tag) : Bool :=
  handlungen.any fun h => decide (beginn.toTag ≤ h) && decide (h ≤ verfolgungsfristEnde18 kalender beginn)

/-- Bis zu welchem Tag bleibt eine Bekanntmachung nach § 100 zugänglich? Fünf Jahre ab der Veröffentlichung (Klemmregel am 29. Februar). -/
def zugaenglichBis (veroeffentlicht : Datum) : Datum := plusJahre veroeffentlicht 5

/-! ## Sätze -/

/-- Die enge Lesart (niedrigste Obergrenze) ist nie höher als die weite (höchste Obergrenze). -/
theorem lesarten_niedrigerer_hoechstens_hoeherer (v : Verstoss) (t : Taeter) (nutzen umsatz : Option Nat) :
    ∀ a b, hoechstbetrag v t .niedrigerer nutzen umsatz = some a → hoechstbetrag v t .hoeherer nutzen umsatz = some b → a ≤ b := by
  intro a b ha hb
  cases v <;> cases t <;> cases nutzen <;> cases umsatz <;>
    simp [hoechstbetrag, rahmen, optMin, umsatzGrenze] at ha hb <;> omega

/-- Gegen die juristische Person kennt das Modell nur bei den Kernverstößen eine Geldstrafe (§ 96 Abs 1 und 2 verweisen auf § 94 und § 95 Abs 1 und 2); bei festen Beträgen ist das Ergebnis `none`. -/
theorem juristische_person_nur_kernverstoesse (v : Verstoss) (l : Lesart) (n u : Option Nat) :
    hoechstbetrag v .juristisch l n u = none → ∃ x, rahmen v = .fest x := by
  intro h
  cases v <;> first
    | exact ⟨_, rfl⟩
    | (exfalso; cases l <;> simp [hoechstbetrag, rahmen] at h)

/-- Bei ganzen Cent ist der Vergleich „betrag ≤ umsatz / 10“ (abgerundet) gleichwertig mit „betrag · 10 ≤ umsatz“; es geht keine Strafe durch das Abrunden verloren. -/
theorem umsatzGrenze_gleichwertig (betrag umsatz : Nat) :
    betrag ≤ umsatzGrenze umsatz ↔ betrag * 10 ≤ umsatz := by
  unfold umsatzGrenze
  omega

/-- Ohne Verfolgungshandlung gibt es keine rechtzeitige Verfolgung. -/
theorem verfolgungszeitig18_ohne_handlung (k : Option Kalender) (b : Datum) : verfolgungszeitig18 k b [] = false := by
  simp [verfolgungszeitig18]

/-- Eine Verfolgungshandlung nach dem Ende der Frist ist nicht mehr rechtzeitig. -/
theorem verfolgung_nach_ende_unzulaessig (k : Option Kalender) (b : Datum) (h : Tag) (hh : verfolgungsfristEnde18 k b < h) :
    verfolgungszeitig18 k b [h] = false := by
  have : ¬ (h ≤ verfolgungsfristEnde18 k b) := Nat.not_le.mpr hh
  simp [verfolgungszeitig18, this]

/-! ## Beispiele (fiktive Zahlen); jeder Ausgang wird erreicht -/

theorem strafen_beispiele :
    -- § 94, natürliche Person, Nutzen 3 Millionen Euro: Zweifaches 6 Millionen Euro, weite Lesart 6 Millionen, enge Lesart 5 Millionen
    hoechstbetrag .ohneBerechtigung .natuerlich .hoeherer (some 300000000) none = some 600000000 ∧
    hoechstbetrag .ohneBerechtigung .natuerlich .niedrigerer (some 300000000) none = some 500000000 ∧
    -- Nutzen nicht bezifferbar: nur die 5 Millionen Euro
    hoechstbetrag .ohneBerechtigung .natuerlich .hoeherer none none = some 500000000 ∧
    -- juristische Person, Umsatz 100 Millionen Euro: 10 vH sind 10 Millionen Euro
    hoechstbetrag .verhaltenspflichten .juristisch .hoeherer none (some 10000000000) = some 1000000000 ∧
    hoechstbetrag .verhaltenspflichten .juristisch .niedrigerer none (some 10000000000) = some 500000000 ∧
    -- fester Betrag: § 95 Abs 8, 50 000 Euro; für die juristische Person keine Geldstrafe nach dem Modell
    hoechstbetrag .vermittlerpflichten .natuerlich .hoeherer none none = some 5000000 ∧
    hoechstbetrag .vermittlerpflichten .juristisch .hoeherer none none = none := by
  decide

theorem verjaehrung_beispiele :
    plusMonate ⟨2026, 12, 9⟩ 18 = ⟨2028, 6, 9⟩ ∧
    plusMonate ⟨2025, 8, 31⟩ 18 = ⟨2027, 2, 28⟩ ∧
    zugaenglichBis ⟨2026, 12, 9⟩ = ⟨2031, 12, 9⟩ ∧
    verfolgungszeitig18 none ⟨2026, 12, 9⟩ [Datum.toTag ⟨2027, 3, 1⟩] = true ∧
    verfolgungszeitig18 none ⟨2026, 12, 9⟩ [Datum.toTag ⟨2028, 6, 9⟩] = true ∧
    verfolgungszeitig18 none ⟨2026, 12, 9⟩ [Datum.toTag ⟨2028, 6, 10⟩] = false := by
  decide

end AustrianLawLean.WAG.Strafen
