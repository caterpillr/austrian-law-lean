import AustrianLawLean.Grundlagen.Datum

/-!
# Ärztliche Dokumentation: Aufbewahrung, Kopie, Beweislast (§ 51 ÄrzteG 1998)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998,
Gesetzesnummer 10011138): § 51 (`NOR40279710`, in Kraft seit 30. Juli 2026). Eine kundgemachte künftige
Fassung gibt es nicht (Abfrage mit Fassungsdatum 1. Jänner 2028 liefert dieselbe Dokumentnummer).

Zitate:
* **§ 51 Abs 1 ÄrzteG** (Auszug): „Der Arzt ist verpflichtet, Aufzeichnungen über jede zur Beratung oder
  Behandlung übernommene Person, insbesondere über den Zustand der Person bei Übernahme der Beratung oder
  Behandlung, die Vorgeschichte einer Erkrankung, die Diagnose, den Krankheitsverlauf sowie über Art und
  Umfang der beratenden, diagnostischen oder therapeutischen Leistungen“ […] „zu führen und hierüber der
  beratenen oder behandelten oder zu ihrer gesetzlichen Vertretung befugten Person alle Auskünfte zu
  erteilen.“ Satz 3: „Der Arzt ist verpflichtet, dem Patienten Einsicht in die Dokumentation zu gewähren oder
  gegen Kostenersatz die Herstellung von Abschriften zu ermöglichen, wobei eine erste Kopie der Dokumentation
  unentgeltlich zur Verfügung zu stellen ist.“
* **§ 51 Abs 3 ÄrzteG:** „Die Aufzeichnungen sowie die sonstigen der Dokumentation im Sinne des Abs. 1
  dienlichen Unterlagen sind mindestens zehn Jahre aufzubewahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ÄrzteG §51" --gericht Justiz --text` (4 Treffer, alle gelesen).
* **OGH RS0026236** (`ECLI:AT:OGH0002:1994:RS0026236`, 30 Entscheidungen von 1Ob532/94 bis 9Ob80/24s): »Die Beweislastumkehr greift auch bei der Verletzung von vertraglichen Nebenpflichten Platz. Es muss allerdings nach Lage der Sache der Schluss gerechtfertigt sein, dass der kausal handelnde Schädiger eine Sorgfaltspflicht verletzt hat.« Und: »Verletzt der Arzt seine Dokumentationspflicht in Bezug auf Umstände,
  die für den Schadeneintritt erheblich sein können, greift Beweislastumkehr Platz.« Das Modell macht daraus
  eine Beweislastregel (`beweislast`, `umkehr_braucht_alle_drei`); die Verbindung der beiden Sätze (Schluss auf
  die Sorgfaltspflichtverletzung als zusätzliche Bedingung) ist **Lesart** des Wortlauts.
* **OGH RS0038270** (`ECLI:AT:OGH0002:1984:RS0038270`): »Die Verpflichtung zur Führung ärztlicher Aufzeichnungen
  ergibt sich nicht nur aus Vorschriften des öffentlichen Rechts bzw Standesrechts, sondern ist auch
  Bestandteil des zwischen dem Patienten und dem Arzt abgeschlossenen Behandlungsvertrages.«
* **OGH RS0119345** (`ECLI:AT:OGH0002:2004:RS0119345`): »Die Dokumentationspflicht trifft jeden Arzt und
  nicht nur die in Spitälern tätigen Ärzte.«
* **OGH RS0108525** (`ECLI:AT:OGH0002:1997:RS0108525`): »Zweck der ärztlichen Dokumentationspflicht sind
  Therapiesicherung, Beweissicherung und Rechenschaftslegung; alle wesentlichen diagnostischen Ergebnisse und
  therapeutischen Maßnahmen müssen spätestens am Ende des einzelnen Behandlungsabschnittes aufgezeichnet
  werden.«

## Befunde

* **Erste Kopie gratis, jede weitere gegen Kostenersatz (`erste_kopie_unentgeltlich`,
  `weitere_kopie_kostenersatz`):** Wer die Dokumentation haben will, bekommt die erste Kopie unentgeltlich; für
  die zweite und jede weitere darf Kostenersatz verlangt werden (Lesart: „eine erste Kopie“ heißt: nur die erste).
* **Zehn Jahre sind das Minimum (`vernichtung_erst_nach_fristende`):** Vor Ablauf von zehn Jahren darf nicht
  vernichtet werden; das Gesetz sagt nicht, wann die Frist beginnt (siehe Annahmen), und kennt keine Höchstfrist
  (Datenschutzrecht nicht modelliert).
* **Lückenhafte Dokumentation kehrt die Beweislast um (`umkehr_braucht_alle_drei`,
  `luecke_in_erheblichem_umstand_kehrt_um`):** Nach der Rechtsprechung (RS0026236) trifft die Beweislast den Arzt,
  wenn die Dokumentation zu einem für den Schaden erheblichen Umstand fehlt und nach Lage der Sache auf eine
  Sorgfaltspflichtverletzung zu schließen ist. Ohne Pflichtverletzung, ohne Erheblichkeit oder ohne diesen Schluss
  bleibt es bei den allgemeinen Regeln.

**Annahmen:** (1) Die Frist von zehn Jahren beginnt an dem Tag, den der Parameter angibt (Lesart: Tag der letzten
Eintragung oder des Endes der Behandlung); § 51 nennt keinen Beginn. Sie läuft mit Ablauf des Tages ab, der
zehn Jahre später dieselbe Zahl hat (`Grundlagen.Datum.plusJahre`, Klemmregel); vernichtet werden darf ab dem
Tag danach. (2) Ob eine Eintragung „wesentlich“ oder ein Umstand „erheblich“ ist, ist eine Wertung (Parameter).

## Nicht modelliert

* Der Inhalt der Aufzeichnung im Einzelnen und die Höhe des Kostenersatzes für weitere Kopien. Verdacht, Preisinformation,
  Übermittlung und Nachfolge (Abs 1 Satz 2, 1b, 2, 4, 5): `AerzteG.Aufzeichnungen`.
* Die Beweislast nach den allgemeinen Regeln (§§ 1298, 1299 ABGB) und der Behandlungsvertrag im Übrigen; die
  Dokumentationspflicht in Krankenanstalten (siehe `KAKuG.Krankengeschichte`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 51 ÄrzteG (Kopie, Aufbewahrung, Beweislast), OGH RS0026236, RS0108525 | `erste_kopie_unentgeltlich`, `weitere_kopie_kostenersatz`, `unentgeltlich_frueher_auch`, `vernichtung_erst_nach_fristende`, `umkehr_braucht_alle_drei`, `luecke_in_erheblichem_umstand_kehrt_um`

namespace AustrianLawLean.AerzteG.Dokumentation

open Grundlagen

/-! ## Kopie (Abs 1 Satz 3) -/

/-- Ob eine Kopie der Dokumentation etwas kosten darf. -/
inductive Entgelt where
  /-- Die Kopie ist unentgeltlich zur Verfügung zu stellen. -/
  | unentgeltlich
  /-- Die Herstellung der Abschrift darf gegen Kostenersatz erfolgen. -/
  | kostenersatz
  deriving DecidableEq, Repr

/-- @key 10011138/p51/abs1/satz3
    § 51 Abs 1 Satz 3: „eine erste Kopie der Dokumentation“ ist unentgeltlich, weitere Abschriften gegen
    Kostenersatz. `nummer` ist die Nummer der verlangten Kopie (1 für die erste). -/
def kopieEntgelt (nummer : Nat) : Entgelt :=
  if nummer ≤ 1 then .unentgeltlich else .kostenersatz

/-- Befund (§ 51 Abs 1): Die erste Kopie ist unentgeltlich. -/
theorem erste_kopie_unentgeltlich : kopieEntgelt 1 = .unentgeltlich := by
  decide

/-- Befund (§ 51 Abs 1, Lesart): Jede weitere Kopie, die zweite und folgende, darf Kosten ersetzt verlangen. -/
theorem weitere_kopie_kostenersatz (n : Nat) (h : 2 ≤ n) : kopieEntgelt n = .kostenersatz := by
  simp [kopieEntgelt]
  omega

/-- Befund (§ 51 Abs 1): Ist die n-te Kopie unentgeltlich, so ist es jede frühere auch. -/
theorem unentgeltlich_frueher_auch (n m : Nat) (h : m ≤ n) (hn : kopieEntgelt n = .unentgeltlich) :
    kopieEntgelt m = .unentgeltlich := by
  simp [kopieEntgelt] at hn ⊢
  omega

/-! ## Aufbewahrung (Abs 3) -/

/-- § 51 Abs 3: Mindestdauer der Aufbewahrung in Jahren. -/
def aufbewahrungMindestJahre : Nat := 10

/-- Das Ende der Aufbewahrungsfrist: der Tag zehn Jahre nach dem Beginn (Lesart, siehe Annahmen). -/
def fristende (beginn : Datum) : Datum := Datum.plusJahre beginn aufbewahrungMindestJahre

/-- @key 10011138/p51/abs3
    § 51 Abs 3: Vernichtung ist erst nach Ablauf der Mindestfrist zulässig, das heißt ab dem Tag nach dem
    Fristende. -/
def vernichtungZulaessig (beginn heute : Datum) : Bool :=
  Datum.lt (fristende beginn) heute

/-- Befund (§ 51 Abs 3): Am Fristende selbst darf noch nicht vernichtet werden. -/
theorem vernichtung_erst_nach_fristende (beginn : Datum) :
    vernichtungZulaessig beginn (fristende beginn) = false := by
  unfold vernichtungZulaessig
  cases h : Datum.lt (fristende beginn) (fristende beginn) with
  | false => rfl
  | true =>
    have h2 : Datum.le (fristende beginn) (fristende beginn) = true := by
      unfold Datum.le; simp
    have := Datum.lt_eq_false_of_le (fristende beginn) (fristende beginn) h2
    simp_all

/-- Beispiele (§ 51 Abs 3): Behandlungsende am 15. März 2016: Am 15. März 2026 darf noch nicht, am 16. März
    2026 darf vernichtet werden. -/
example :
    vernichtungZulaessig ⟨2016, 3, 15⟩ ⟨2026, 3, 15⟩ = false ∧
    vernichtungZulaessig ⟨2016, 3, 15⟩ ⟨2026, 3, 16⟩ = true := by
  decide

/-! ## Beweislast bei lückenhafter Dokumentation (OGH RS0026236) -/

/-- Wen die Beweislast trifft. -/
inductive Beweislast where
  /-- Es bleibt bei den allgemeinen Beweislastregeln (nicht modelliert). -/
  | allgemeineRegeln
  /-- Die Beweislast ist zu Lasten der Ärztin oder des Arztes umgekehrt. -/
  | umkehrZuLastenArzt
  deriving DecidableEq, Repr

/-- OGH RS0026236: Beweislastumkehr, wenn der Arzt die Dokumentationspflicht in Bezug auf Umstände verletzt,
    die für den Schadeneintritt erheblich sein können, und „nach Lage der Sache der Schluss gerechtfertigt“
    ist, dass er eine Sorgfaltspflicht verletzt hat. -/
def beweislast (dokumentationsluecke umstandErheblich schlussAufSorgfaltsverletzung : Bool) : Beweislast :=
  if dokumentationsluecke && umstandErheblich && schlussAufSorgfaltsverletzung then .umkehrZuLastenArzt
  else .allgemeineRegeln

/-- Befund (RS0026236): Die Umkehr gibt es nur, wenn alle drei Voraussetzungen vorliegen. -/
theorem umkehr_braucht_alle_drei (l e s : Bool) :
    beweislast l e s = .umkehrZuLastenArzt ↔ (l = true ∧ e = true ∧ s = true) := by
  cases l <;> cases e <;> cases s <;> simp [beweislast]

/-- Befund (RS0026236): Fehlt die Dokumentation zu einem erheblichen Umstand und lässt die Lage der Sache auf
    eine Sorgfaltspflichtverletzung schließen, trifft die Beweislast den Arzt. -/
theorem luecke_in_erheblichem_umstand_kehrt_um :
    beweislast true true true = .umkehrZuLastenArzt := by
  decide

/-- Beispiele für beide Ausgänge: Ohne Dokumentationslücke keine Umkehr. -/
example : beweislast false true true = .allgemeineRegeln ∧ beweislast true false true = .allgemeineRegeln ∧
    beweislast true true false = .allgemeineRegeln := by
  decide

/-! ## Zeitpunkt der Aufzeichnung (OGH RS0108525) -/

/-- @key 10011138/p51/abs1/satz1
    OGH RS0108525: wesentliche Ergebnisse und Maßnahmen müssen „spätestens am Ende des einzelnen
    Behandlungsabschnittes“ aufgezeichnet werden: Die Aufzeichnung ist rechtzeitig, wenn sie nicht nach dem Ende
    des Behandlungsabschnitts erfolgt. -/
def rechtzeitigAufgezeichnet (aufgezeichnet endeBehandlungsabschnitt : Datum) : Bool :=
  Datum.le aufgezeichnet endeBehandlungsabschnitt

/-- Beispiel (RS0108525): Ein Abschnitt endet am 10. Dezember 2026: Aufzeichnung am 10. Dezember rechtzeitig,
    am 11. Dezember nicht. -/
example :
    rechtzeitigAufgezeichnet ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ = true ∧
    rechtzeitigAufgezeichnet ⟨2026, 12, 11⟩ ⟨2026, 12, 10⟩ = false := by
  decide

end AustrianLawLean.AerzteG.Dokumentation
