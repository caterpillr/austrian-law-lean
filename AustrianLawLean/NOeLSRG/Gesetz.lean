import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Landessanitätsratsgesetz: Zusammensetzung, Amtsdauer, Beschlüsse und Begründung nach der Abstimmung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, NÖ Landessanitätsratsgesetz, Gesetzesnummer `20001269`, CC BY 4.0. Das Gesetz ist
LGBl. Nr. 1/2020, zuletzt geändert durch LGBl. Nr. 30/2025; die Gesamtfassung ist am 2. Januar 2027 in Kraft.
Fassung: Gesetzesnummer `20001269`, § 2 (`LNO40075213`), § 5 (`LNO40075216`), in der Fassung seit 4. Februar 2025 (LGBl. Nr. 30/2025). Die
hier zitierten Sätze sind in der Fassung seit 1. Jänner 2020 wortgleich (RIS-Vorfassungen derselben Paragraphen).

Zitate (wörtlich, Auszüge):

* **§ 2 Abs 1:** „Der Landessanitätsrat besteht aus folgenden ordentlichen Mitgliedern: 1. dem Landessanitätsdirektor oder der
  Landessanitätsdirektorin, 2. dem NÖ Patienten- und Pflegeanwalt oder der NÖ Patienten- und Pflegeanwältin sowie 3. bis zu fünf weiteren
  ordentlichen Mitgliedern.“
* **§ 2 Abs 5:** „Die Amtsdauer der Mitglieder des Landessanitätsrates beträgt drei Jahre, wobei eine Wiederbestellung zulässig ist.“
* **§ 5 Abs 1:** „Zur Beratung und Beschlussfassung im Landessanitätsrat ist die Anwesenheit von mindestens der Hälfte der ordentlichen
  Mitglieder erforderlich. Ein verhindertes ordentliches Mitglied des Landessanitätsrates kann seine Stimme an ein anderes ordentliches
  Mitglied übertragen.“
* **§ 5 Abs 2:** „Zu einem gültigen Sitzungsbeschluss im Landessanitätsrat ist die einfache Stimmenmehrheit der ordentlichen Mitglieder
  notwendig. Bei Stimmengleichheit entscheidet der Vorsitzende oder die Vorsitzende.“
* **§ 5 Abs 5:** „Jedes Mitglied kann sich vorbehalten, die nähere Begründung seiner Ansicht schriftlich nachzutragen. Diese Begründung ist
  längstens innerhalb von acht Tagen zu erstatten.“

## Geltungsbeginn

Die modellierten Sätze gelten seit dem 1. Jänner 2020 (§ 8 Abs 1 in der Fassung LGBl. Nr. 1/2020) wortgleich; die Fassung seit
4. Februar 2025 ändert sie nicht. Für Bestellungen vor dem 1. Jänner 2020 gilt § 8 Abs 3 (Fortbestand bis zum Ablauf der Funktionsperiode);
`amtsendeAm` und `begruendungAm` geben dafür keine Antwort (`none`, `offen`). Die übrigen Funktionen haben kein Datum und sagen über frühere
Zeiten nichts.

## Rechtsprechung

Suche mit dem Wort „Landessanitätsrat“ (1. Januar 2027) bei Vwgh, Vfgh, Lvwg und Justiz, in den Rechtssätzen und in den Entscheidungstexten:
jeweils 0 Treffer. Keine Entscheidung zu §§ 2, 5 ist bekannt.

## Spannungen

Keine.

## Befunde

* Die Amtsdauer beträgt drei Jahre, eine Wiederbestellung ist zulässig (`amtsende`; Beispiel vom 31. Jänner 2025 bis 31. Jänner 2028).
* Die Beschlussfähigkeit verlangt die Hälfte der ordentlichen Mitglieder: bei sieben ordentlichen Mitgliedern genügen vier Anwesende
  (`beschlussfaehig`).
* Die Zahl der ordentlichen Mitglieder liegt zwischen zwei und sieben: der Landessanitätsdirektor und der Patienten- und Pflegeanwalt sind
  fest, bis zu fünf weitere kommen dazu (`ordentlicheMitglieder`).
* Bei sieben ordentlichen Mitgliedern sind vier Ja-Stimmen eine Mehrheit der Mitglieder (`beschlussNoe`). Drei Ja gegen eine Nein-Stimme sind
  dagegen nicht als Beschluss gesichert: der Wortlaut verlangt die Mehrheit der ordentlichen Mitglieder, nicht nur der abgegebenen Stimmen.
  Ob das die gewollte Lesart ist, entscheidet das Modell nicht; die Antwort ist `offen` (Beispiel).
* Der Text gibt die Nachreichung nur mit Vorbehalt; was ohne ihn gilt, ist `offen` (`begruendungInFrist`), weil der Text nicht sagt, wann der
  Vorbehalt zu erklären ist.

## Annahmen

* Zählweise der Amtsdauer (§ 2 Abs 5): drei Jahre ab der Bestellung mit `Datum.plusJahre`; der Bestellungstag zählt als erster Tag der Amtszeit,
  das Ende ist der erste Tag ohne Amt; am 29. Februar ist das Ende der 28. Februar (Monatsende). Eine Wiederbestellung beginnt eine neue
  Amtsdauer. Eine Nachbestellung nach Abberufung (§ 2 Abs 7 Satz 2) läuft nicht mit `amtsende`; sie ist nicht gerechnet.
* Beschlussfähigkeit (§ 5 Abs 1): Gezählt werden die körperlich anwesenden ordentlichen Mitglieder. Ob eine übertragene Stimme die Anwesenheit
  ersetzt, sagt der Text nicht; das Modell zählt sie nicht mit (Lesart, im Text offen). Zahl der ordentlichen Mitglieder zwischen zwei und sieben
  (`ordentlicheMitglieder`); außerhalb dieses Bereichs oder mit mehr Anwesenden als Mitgliedern gibt es keine Antwort (`none`).
* Beschluss (§ 5 Abs 2): Die Eingabe `ja` und `nein` sind die abgegebenen Stimmen; `ordentlich` ist die Zahl der ordentlichen Mitglieder. Mit
  mehr Stimmen als ordentlichen Mitgliedern ist die Eingabe unmöglich: `offen`. Gleichstand: Der Vorsitz entscheidet mit seiner Stimme (§ 5
  Abs 2 Satz 2). Ob dabei zusätzlich die Mehrheit der ordentlichen Mitglieder nötig ist, sagt der Text nicht; bei Gleichstand mit Ja des
  Vorsitzes daher `offen`.
* Begründung (§ 5 Abs 5): Die Frist von acht Tagen zählt nach dieser Lesart ab dem Tag der Abstimmung (`Datum.plusTage 8`; der Text nennt keinen Beginn). Verschiebung: Fällt der achte Tag auf
  einen Samstag, Sonntag oder Feiertag, kann die Frist nach § 33 Abs 2 AVG bis zum nächsten Werktag laufen; der Text sagt dazu nichts. Das Modell
  nimmt das nur als äußerste Grenze (`Fristende.fristendeAvg33`): bis zum achten Tag `ja`, nach der äußersten Grenze `nein`, dazwischen `offen`.
  Ein Vorbehalt in der Sitzung ist nach dem Text nicht ausdrücklich gefordert; ohne Vorbehalt ist die Antwort `offen`.
* Frühjahr 2020: Die Begründungsfrist ist die Frist eines Gremiummitglieds, nicht eine vor einer Behörde oder einem Gericht. Die Hemmung nach
  COVID-19-VwBG und 1. COVID-19-JuBG erfasst sie nach dieser Lesart nicht; nicht gerechnet.

## Nicht modelliert

* § 3 Abs 4 (bis zur Konstituierung des neuen Landessanitätsrates fassen die bisherigen Mitglieder unaufschiebbare Beschlüsse): nicht
  gerechnet; `amtsende` nennt nur das Ende der Amtsdauer nach § 2 Abs 5.
* § 1 (Aufgaben, Sitz in St. Pölten; Abs 2 Z 1 bis 15 in der Fassung 2025 mit Z 13 Bewerbungen): Aufgabenkataloge ohne Rechtsfolge im Modell.
* § 2 Abs 2 (Bestellung durch die Landesregierung, Abteilungsleiter der NÖ Landeskliniken), Abs 3 (außerordentliche Mitglieder, Entsendung),
  Abs 4 (Vorschlagsrecht, Nominierungsfrist von einem Monat), Abs 4a (sachkundige Personen): Personen- und Verfahrensfragen; die Frist des Abs 4
  bleibt ungerechnet, weil ihr Beginn (Aufforderung durch die Landesregierung) nicht festgehalten ist.
* § 2 Abs 6 und 7 (Ende der Funktion durch Verzicht, Tod, Verlust der Stellung oder Abberufung): Endegründe ohne Frist; Amtsdauer nur nach Abs 5.
  Für die Nachbestellung nach Abberufung (Abs 7 Satz 2) siehe Annahmen.
* § 3 (Vorsitz, Stellvertretung, Wahl in abgesonderten Wahlgängen, Fortführung bis zur Konstituierung): Verfahren.
* § 4 (Pflicht zur Teilnahme, Referate, Entgelt und Reisekosten): kein Rechenwert.
* § 5 Abs 3 (geheime Wahl bei Personenabstimmungen), Abs 4 (keine Stimmenthaltung außer bei Befangenheit nach § 7 AVG), Abs 6 (Verkündung und
  Protokoll), Abs 7 (Begutachtung im Umlauf): Verfahren; die Befangenheit geht nicht in die Zählung ein.
* § 5 Abs 8 und Abs 9 (medizinisch-fachliche Kriterien, Gruppen der Bewerber; Abs 9 in der Fassung 2025): Bewertungsmaßstab, kein Rechenwert.
* § 6 (Geschäftsführung durch das Amt der Landesregierung) und § 7 (Geschäftsordnung; Genehmigung gilt nach drei Monaten als erteilt): die
  Dreimonatsfrist ist noch nicht modelliert.
* § 8 Abs 1 (Inkrafttreten 1. Jänner 2020), Abs 2 (Außerkrafttreten der §§ 9 bis 13 des Reichssanitätsgesetzes 1870), Abs 4 (Inkrafttreten der
  Änderungen 2025 am Tag nach der Kundmachung): Schlussbestimmungen; Abs 3 siehe Geltungsbeginn.
* @nicht-modelliert 20001269/p2/abs2: Bestellung der Mitglieder durch die Landesregierung (Personenfrage).
* @nicht-modelliert 20001269/p2/abs3: Außerordentliche Mitglieder (Personenfrage).
* @nicht-modelliert 20001269/p2/abs4: Vorschlagsrecht und Nominierungsfrist von einem Monat (Beginn der Frist nicht festgehalten).
* @nicht-modelliert 20001269/p2/abs4a: Sachkundige Personen (Personenfrage).
* @nicht-modelliert 20001269/p2/abs6: Endegründe außer dem Ablauf der Amtsdauer (Personenfragen).
* @nicht-modelliert 20001269/p2/abs7: Abberufung durch die Landesregierung; die Nachbestellung für den Rest der Funktionsdauer hängt am Vorgänger (Annahmen).
* @nicht-modelliert 20001269/p5/abs1/satz2: Übertragung der Stimme eines verhinderten Mitglieds (Lesart, ob sie die Anwesenheit ersetzt, ist offen).
* @nicht-modelliert 20001269/p5/abs3: Geheime Abstimmung bei Personenfragen (Verfahren).
* @nicht-modelliert 20001269/p5/abs4: Stimmenthaltung unzulässig, Befangenheit nach § 7 AVG (die Zählung nimmt Ja und Nein).
* @nicht-modelliert 20001269/p5/abs6: Verkündung des Ergebnisses und Protokoll (Verfahren).
* @nicht-modelliert 20001269/p5/abs7: Begutachtung im Umlaufweg (Verfahren).
* @nicht-modelliert 20001269/p5/abs8: Beurteilung nach medizinischen und fachlichen Kriterien (Maßstab).
* @nicht-modelliert 20001269/p5/abs9: Bewerberbeurteilung in Gruppen (Maßstab; Fassung 2025).
-/

-- Modultabelle: §§ 2 Abs 1 und 5, 5 NÖ Landessanitätsratsgesetz | `beschlussNoe`, `ja_impliziert_stimmenmehrheit`

namespace AustrianLawLean.NOeLSRG.Gesetz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Zahl der ordentlichen Mitglieder nach § 2 Abs 1: der Landessanitätsdirektor und der Patienten- und Pflegeanwalt, dazu bis zu fünf
weitere (Z 3). Mehr als fünf weitere gibt es nicht: `none`.
@key 20001269/p2/abs1 -/
def ordentlicheMitglieder (weitere : Nat) : Option Nat :=
  if weitere ≤ 5 then some (2 + weitere) else none

/-- Amtsdauer nach § 2 Abs 5: drei Jahre ab der Bestellung (Zählweise siehe Annahmen).
@key 20001269/p2/abs5 -/
def amtsende (bestellt : Datum) : Datum := bestellt.plusJahre 3

/-- Geltungsbeginn der modellierten Sätze (§ 8 Abs 1, Fassung LGBl. Nr. 1/2020). -/
def geltungsbeginnNoe : Datum := ⟨2020, 1, 1⟩

/-- Amtsdauer für Bestellungen ab dem Geltungsbeginn; davor `none` (§ 8 Abs 3: die bei Inkrafttreten bestellten Mitglieder gelten bis zum Ablauf
ihrer Funktionsperiode als weiter bestellt; diese Zeit ist nicht gerechnet). -/
def amtsendeAm (bestellt : Datum) : Option Datum :=
  if bestellt.lt geltungsbeginnNoe then none else some (amtsende bestellt)

/-- Beispiele: eine Bestellung am 31. Jänner 2025 endet am 31. Jänner 2028; am 29. Februar 2024 bestellt, endet die Amtsdauer am
28. Februar 2027. Vor dem 1. Jänner 2020 bestellt: keine Antwort; am 1. Jänner 2020 bestellt: 1. Jänner 2023. Zwei bis sieben ordentliche Mitglieder
sind möglich, acht nicht. -/
example : amtsende ⟨2025, 1, 31⟩ = ⟨2028, 1, 31⟩ ∧ amtsende ⟨2024, 2, 29⟩ = ⟨2027, 2, 28⟩ ∧
    amtsendeAm ⟨2019, 12, 31⟩ = none ∧ amtsendeAm ⟨2020, 1, 1⟩ = some ⟨2023, 1, 1⟩ ∧ amtsendeAm ⟨2025, 1, 31⟩ = some ⟨2028, 1, 31⟩ ∧
    ordentlicheMitglieder 0 = some 2 ∧ ordentlicheMitglieder 5 = some 7 ∧ ordentlicheMitglieder 6 = none := by
  decide +kernel

/-- Beschlussfähigkeit nach § 5 Abs 1 Satz 1: die Anwesenheit von mindestens der Hälfte der ordentlichen Mitglieder. Die Zahl `anwesend`
zählt die körperlich anwesenden Mitglieder (Lesart, siehe Annahmen); `ordentlich` ist die Zahl aus `ordentlicheMitglieder`. Außerhalb von
zwei bis sieben ordentlichen Mitgliedern oder mit mehr Anwesenden als Mitgliedern gibt es keine Antwort (`none`).
@key 20001269/p5/abs1/satz1 -/
def beschlussfaehig (anwesend ordentlich : Nat) : Option Bool :=
  if 2 ≤ ordentlich && ordentlich ≤ 7 && anwesend ≤ ordentlich then some (decide (ordentlich ≤ 2 * anwesend)) else none

/-- Beispiele: bei sieben ordentlichen Mitgliedern sind vier anwesend genug, drei nicht; bei zwei reicht einer. Unmöglich: acht Mitglieder,
mehr Anwesende als Mitglieder, ein Gremium mit nur einem ordentlichen Mitglied. -/
example : beschlussfaehig 4 7 = some true ∧ beschlussfaehig 3 7 = some false ∧ beschlussfaehig 1 2 = some true ∧
    beschlussfaehig 0 8 = none ∧ beschlussfaehig 8 7 = none ∧ beschlussfaehig 0 1 = none ∧
    beschlussfaehig 7 7 = some true := by decide

/-- Mehrheit der ordentlichen Mitglieder: mehr als die Hälfte von ihnen stimmt mit Ja. Das ist die Lesart des Wortlauts „einfache
Stimmenmehrheit der ordentlichen Mitglieder“ (§ 5 Abs 2 Satz 1). -/
def mehrheitDerMitglieder (ja ordentlich : Nat) : Bool := decide (ordentlich < 2 * ja)

/-- Sitzungsbeschluss nach § 5 Abs 2 mit Stimmen `ja` und `nein` bei `ordentlich` Mitgliedern; `vorsitzJa` ist die Stimme des Vorsitzes.
`ja` ist ein Beschluss, wenn die Mehrheit der ordentlichen Mitglieder erreicht ist; `nein`, wenn die Stimmen nicht reichen (auch nach jeder
Lesart). Sonst ist es `offen`: mehr Ja-Stimmen als Nein-Stimmen, aber keine Mehrheit der Mitglieder (Wortlaut), oder Gleichstand mit Ja des
Vorsitzes. Unmögliche Eingaben (mehr Stimmen als Mitglieder, Mitgliederzahl außerhalb von zwei bis sieben) sind `offen`. Die
Beschlussfähigkeit (§ 5 Abs 1) wird hier nicht geprüft; die Stimmen müssen aus einer beschlussfähigen Sitzung stammen (`beschlussfaehig`).
@key 20001269/p5/abs2/satz1 @key 20001269/p5/abs2/satz2 -/
def beschlussNoe (ja nein ordentlich : Nat) (vorsitzJa : Bool) : Wertung :=
  if ordentlich < 2 || 7 < ordentlich then .offen
  else if ja + nein > ordentlich then .offen
  else if mehrheitDerMitglieder ja ordentlich then .ja
  else if ja < nein then .nein
  else if ja = nein then (if vorsitzJa then .offen else .nein)
  else .offen

/-- Beispiele: vier Ja bei sieben Mitgliedern ist ein Beschluss; drei Ja gegen eine Nein-Stimme ist offen (Lesart); ein Gleichstand mit Ja
des Vorsitzes ist offen, mit Nein des Vorsitzes nein; drei gegen vier ist nein; mehr Stimmen als Mitglieder ist offen; bei genau sechs
Mitgliedern reichen drei Ja nicht (Grenze). -/
example : beschlussNoe 4 0 7 false = .ja ∧ beschlussNoe 3 1 7 false = .offen ∧ beschlussNoe 3 3 7 true = .offen ∧
    beschlussNoe 3 3 7 false = .nein ∧ beschlussNoe 3 4 7 true = .nein ∧ beschlussNoe 5 5 7 true = .offen ∧
    beschlussNoe 3 0 6 false = .offen ∧ beschlussNoe 4 0 6 false = .ja ∧ beschlussNoe 2 0 2 false = .ja ∧
    beschlussNoe 1 0 1 false = .offen ∧ beschlussNoe 5 0 8 false = .offen := by
  decide +kernel

/-- Ein Beschluss nach § 5 Abs 2 setzt voraus, dass mehr Ja- als Nein-Stimmen abgegeben wurden (`ja_impliziert_stimmenmehrheit`): die
Mehrheit der Mitglieder ist stärker als die Mehrheit der abgegebenen Stimmen, weil nicht mehr Stimmen als Mitglieder gezählt werden. -/
theorem ja_impliziert_stimmenmehrheit (ja nein ordentlich : Nat) (v : Bool) (h : beschlussNoe ja nein ordentlich v = .ja) :
    nein < ja := by
  unfold beschlussNoe mehrheitDerMitglieder at h
  split at h
  · cases h
  · split at h
    · cases h
    · rename_i h1
      split at h
      · rename_i h2
        simp only [decide_eq_true_eq] at h2
        omega
      · split at h
        · cases h
        · split at h
          · split at h <;> cases h
          · cases h

/-- Begründung nach § 5 Abs 5: wer sich vorbehalten hat, kann die Begründung längstens acht Tage nach der Abstimmung nachreichen
(`Datum.plusTage 8`). Bis zum achten Tag ist es `ja`; nach der äußersten Verschiebung nach § 33 AVG (`fristendeAvg33`) `nein`; dazwischen
`offen`. Ohne Vorbehalt gibt es keine Antwort (`offen`), weil der Text nicht festlegt, wann er zu erklären ist.
@key 20001269/p5/abs5/satz1 @key 20001269/p5/abs5/satz2 -/
def begruendungInFrist (vorbehalten : Bool) (abstimmung nachtrag : Datum) : Wertung :=
  if !vorbehalten then .offen
  else if nachtrag.le (abstimmung.plusTage 8) then .ja
  else if (Fristende.fristendeAvg33 (abstimmung.plusTage 8)).lt nachtrag then .nein
  else .offen

/-- Begründung ab dem Geltungsbeginn: eine Abstimmung vor dem 1. Jänner 2020 gibt keine Antwort (`offen`). -/
def begruendungAm (vorbehalten : Bool) (abstimmung nachtrag : Datum) : Wertung :=
  if abstimmung.lt geltungsbeginnNoe then .offen else begruendungInFrist vorbehalten abstimmung nachtrag

/-- Beispiele: eine Begründung am achten Tag nach der Abstimmung ist fristgerecht, am neunten offen; ohne Vorbehalt offen. Der 4. Mai 2026
plus acht Tage ist der 12. Mai 2026 (Dienstag), der 13. Mai ist nein; Ende am Sonntag, 9. August 2026, wird nach AVG § 33 bis Montag verschoben, daher 10. August
`offen`, 11. August `nein`. Vor dem 1. Jänner 2020 ist es `offen`. -/
example : begruendungInFrist true ⟨2026, 5, 4⟩ ⟨2026, 5, 12⟩ = .ja ∧ begruendungInFrist true ⟨2026, 5, 4⟩ ⟨2026, 5, 13⟩ = .nein ∧
    begruendungInFrist false ⟨2026, 5, 4⟩ ⟨2026, 5, 5⟩ = .offen ∧ begruendungAm true ⟨2019, 12, 31⟩ ⟨2019, 12, 31⟩ = .offen ∧
    begruendungAm true ⟨2026, 5, 4⟩ ⟨2026, 5, 12⟩ = .ja ∧ begruendungInFrist true ⟨2026, 8, 1⟩ ⟨2026, 8, 10⟩ = .offen ∧
    begruendungInFrist true ⟨2026, 8, 1⟩ ⟨2026, 8, 11⟩ = .nein ∧ begruendungInFrist true ⟨2026, 5, 1⟩ ⟨2026, 5, 10⟩ = .offen := by
  decide +kernel

end AustrianLawLean.NOeLSRG.Gesetz
