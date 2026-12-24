import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pauschalgebühr im Insolvenzverfahren (Art. 1 § 22 GGG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 22 (`NOR40237153`). Übergang: Art. VI Z 73.

Zitate:
* **Art. 1 § 22 GGG:**
  * Art 1 § 22 Abs 1: „Wenn alle sonstigen Voraussetzungen für die Aufhebung des Insolvenzverfahrens nach Schlussverteilung oder mit Einverständnis der Gläubiger erfüllt sind oder alle Voraussetzungen für die Bestätigung des Sanierungs- oder Zahlungsplans oder für die Einleitung des Abschöpfungsverfahrens vorliegen, hat das Insolvenzgericht mit Beschluss nach den Bestimmungen der Insolvenzordnung die Pauschalgebühr nach Tarifpost 6 Z I zu bestimmen und den Zahlungspflichtigen (Abs. 2) zur Zahlung dieser Gebühr aufzufordern.“
  * Art 1 § 22 Abs 2 Satz 1: „In Verfahren, in denen ein Masseverwalter bestellt ist, ist dieser verpflichtet, die Pauschalgebühr aus der Insolvenzmasse zu bezahlen.“
  * Art 1 § 22 Abs 2 Satz 2: „In den übrigen Fällen und wenn die Gebühr nicht vollständig aus der Insolvenzmasse beglichen werden kann, sind dafür der Schuldner und jene Personen zahlungspflichtig, die die Haftung für seine Verbindlichkeiten übernommen haben.“
  * Art 1 § 22 Abs 3: „Wird die Pauschalgebühr nach der Aufhebung des Insolvenzverfahrens erhöht, so obliegt die Zahlung des Erhöhungsbetrags dem Schuldner und jenen Personen, die die Haftung für seine Verbindlichkeiten übernommen haben.“
  * Art 1 § 22 Abs 4 Satz 1: „Die Aufhebung des Insolvenzverfahrens ist davon abhängig, dass die Pauschalgebühr bezahlt wird; im Fall des Sanierungs- oder Zahlungsplans ist dessen Bestätigung davon abhängig, dass die Pauschalgebühr bezahlt oder sichergestellt wird.“
  * Art 1 § 22 Abs 4 Satz 2: „Im Beschluss nach Abs. 1 ist auf diese Rechtsfolge hinzuweisen.“
  * Art 1 § 22 Abs 5 Satz 1: „Ist der Beschluss nach Abs. 1 irrtümlich nicht vor rechtskräftiger Aufhebung des Insolvenzverfahrens gefasst worden, so ist er auf Antrag des Revisors oder von Amts wegen nachzuholen.“
  * Art 1 § 22 Abs 5 Satz 2: „Fällt dem Masseverwalter ein Verschulden an der mangelnden Zahlung aus der Insolvenzmasse zur Last, ist auch er für den Fehlbetrag zahlungspflichtig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zur § 22 keine Entscheidung gefunden (Justiz 0 Treffer); VwGH nicht abgefragt.

## Spannungen

* Keine gefunden.

## Befunde

* **Ohne Bezahlung der Gebühr wird das Insolvenzverfahren nicht aufgehoben**; bei Sanierungs- oder Zahlungsplan genügt die Sicherstellung (`ggg22_zahler`).

**Annahmen:** Ob die sonstigen Voraussetzungen erfüllt sind, ob ein Masseverwalter bestellt ist, wie viel die Masse zahlen kann und ob ein Verschulden vorliegt, sind Eingaben. Beträge in Cent.

## Nicht modelliert

* § 22 Abs 4 Satz 2 (Hinweis im Beschluss), die Höhe nach TP 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 GGG | `ggg22_beschluss`, `ggg22_summe`

namespace AustrianLawLean.GGG.Insolvenz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 22 idF BGBl. I Nr. 147/2021, seit dem 17. Juli 2021. -/
def lesestand : Datum := ⟨2021, 7, 17⟩

/-- Die Lagen, in denen der Beschluss zu fassen ist. -/
inductive Anlass where
  | aufhebungNachSchlussverteilung
  | aufhebungMitEinverstaendnisDerGlaeubiger
  | bestaetigungSanierungsOderZahlungsplan
  | einleitungAbschoepfung
  | andere
  deriving DecidableEq, Repr

/-- § 22 Abs 1: Sind alle sonstigen Voraussetzungen erfüllt, bestimmt das Insolvenzgericht die Pauschalgebühr nach TP 6 Z I mit
    Beschluss. `none`: vor dem gelesenen Stand.
    @key 10002667/art1p22/abs1 -/
def beschlussZuFassen (a : Anlass) (sonstigeVoraussetzungenErfuellt : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag lesestand then none else some (sonstigeVoraussetzungenErfuellt && decide (a ≠ .andere))

inductive Zahler where
  | masseverwalterAusDerMasse
  | schuldnerUndHaftende
  deriving DecidableEq, Repr

/-- § 22 Abs 2: Ist ein Masseverwalter bestellt, zahlt er aus der Masse; sonst, und soweit die Masse nicht reicht, der Schuldner und
    die Haftenden.
    @key 10002667/art1p22/abs2/satz1
    @key 10002667/art1p22/abs2/satz2 -/
def zahler (masseverwalterBestellt : Bool) (gebuehr ausDerMasseZahlbar : Nat) : List (Zahler × Nat) :=
  if masseverwalterBestellt then
    if ausDerMasseZahlbar < gebuehr then
      [(.masseverwalterAusDerMasse, ausDerMasseZahlbar), (.schuldnerUndHaftende, gebuehr - ausDerMasseZahlbar)]
    else [(.masseverwalterAusDerMasse, gebuehr)]
  else [(.schuldnerUndHaftende, gebuehr)]

/-- § 22 Abs 3: Eine Erhöhung nach der Aufhebung zahlen der Schuldner und die Haftenden.
    @key 10002667/art1p22/abs3 -/
def zahlerDerErhoehung (nachAufhebungErhoeht : Bool) : Option Zahler :=
  if nachAufhebungErhoeht then some .schuldnerUndHaftende else none

inductive Vorgang where
  | aufhebung
  | bestaetigungSanierungsOderZahlungsplan
  deriving DecidableEq, Repr

/-- § 22 Abs 4 Satz 1: Die Aufhebung hängt an der Bezahlung, die Bestätigung eines Plans an Bezahlung oder Sicherstellung. Satz 2
    verlangt den Hinweis im Beschluss.
    @key 10002667/art1p22/abs4/satz1
    @nicht-modelliert 10002667/art1p22/abs4/satz2: Pflicht zum Hinweis im Beschluss, ohne eigene Rechtsfolge im Text -/
def voraussetzungErfuellt (v : Vorgang) (bezahlt sichergestellt : Bool) : Bool :=
  match v with
  | .aufhebung => bezahlt
  | .bestaetigungSanierungsOderZahlungsplan => bezahlt || sichergestellt

/-- § 22 Abs 5 Satz 1: Ist der Beschluss irrtümlich nicht vor rechtskräftiger Aufhebung gefasst worden, ist er auf Antrag des
    Revisors oder von Amts wegen nachzuholen; von Amts wegen genügt.
    @key 10002667/art1p22/abs5/satz1 -/
def nachholen (irrtuemlichUnterblieben : Bool) : Option Bool :=
  if irrtuemlichUnterblieben then some true else none

/-- § 22 Abs 5 Satz 2: Trifft den Masseverwalter ein Verschulden an der mangelnden Zahlung, haftet auch er für den Fehlbetrag.
    Ohne Verschulden sagt der Satz nichts.
    @key 10002667/art1p22/abs5/satz2 -/
def verwalterHaftetAuch (verschulden : Wertung) : Wertung :=
  match verschulden with
  | .ja => .ja
  | .nein => .offen
  | .offen => .offen

/-! ## Sätze -/

theorem ggg22_beschluss :
    beschlussZuFassen .aufhebungNachSchlussverteilung true ⟨2026, 1, 2⟩ = some true ∧
      beschlussZuFassen .aufhebungMitEinverstaendnisDerGlaeubiger true ⟨2026, 1, 2⟩ = some true ∧
      beschlussZuFassen .bestaetigungSanierungsOderZahlungsplan true ⟨2026, 1, 2⟩ = some true ∧
      beschlussZuFassen .einleitungAbschoepfung true ⟨2026, 1, 2⟩ = some true ∧
      beschlussZuFassen .andere true ⟨2026, 1, 2⟩ = some false ∧
      beschlussZuFassen .einleitungAbschoepfung false ⟨2026, 1, 2⟩ = some false ∧
      beschlussZuFassen .einleitungAbschoepfung true ⟨2021, 7, 16⟩ = none ∧
      beschlussZuFassen .einleitungAbschoepfung true ⟨2021, 7, 17⟩ = some true := by decide

theorem ggg22_zahler :
    zahler true 1000 1000 = [(.masseverwalterAusDerMasse, 1000)] ∧
      zahler true 1000 400 = [(.masseverwalterAusDerMasse, 400), (.schuldnerUndHaftende, 600)] ∧
      zahler false 1000 1000 = [(.schuldnerUndHaftende, 1000)] ∧
      zahlerDerErhoehung true = some .schuldnerUndHaftende ∧ zahlerDerErhoehung false = none ∧
      voraussetzungErfuellt .aufhebung false true = false ∧ voraussetzungErfuellt .aufhebung true false = true ∧
      voraussetzungErfuellt .bestaetigungSanierungsOderZahlungsplan false true = true ∧
      voraussetzungErfuellt .bestaetigungSanierungsOderZahlungsplan false false = false ∧
      nachholen true = some true ∧ nachholen false = none ∧
      verwalterHaftetAuch .ja = .ja ∧ verwalterHaftetAuch .nein = .offen := by decide

/-- Die Zahlungen nach Abs 2 decken zusammen genau die Gebühr. -/
theorem ggg22_summe (b : Bool) (g m : Nat) : ((zahler b g m).map (·.2)).sum = g := by
  unfold zahler
  cases b with
  | false => simp
  | true =>
    by_cases h : m < g
    · simp [h]; omega
    · simp [h]

theorem ggg22_verschulden_offen : verwalterHaftetAuch .offen = .offen := by decide

end AustrianLawLean.GGG.Insolvenz
