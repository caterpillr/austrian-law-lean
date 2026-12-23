import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.ErwachsenenvertreterVerfahren

/-!
# Erweiterung, Einschränkung, Übertragung, Erneuerung, Beendigung und Genehmigungsvorbehalt (§§ 128 und 129 AußStrG)

Wie eine bestehende gerichtliche Erwachsenenvertretung geändert, verlängert oder beendet wird, welche Schritte das Gericht dabei setzen muss und kann, und was für die Anordnung oder Aufhebung eines Genehmigungsvorbehalts gilt. **Ab wann:** seit
1. Juli 2018 (§ 207m Abs 1); § 128 Abs 5 ebenfalls, die dort genannte Einleitung des Erneuerungsverfahrens erst seit 1. August 2018 (§ 207o; `Geltung.stand` entscheidet je Absatz und gibt für den Juli 2018 ‚fruehereFassung‘; Vorfassung `NOR40192620`); § 128 Abs 3 in drei Fassungen (vor 1. Juli 2025, bis 3. November 2025, ab 4. November 2025; §§ 207s und 207t, auch für schon eingerichtete Vertretungen).
Für frühere Tage ‚none‘. Die Befristung nach § 246 ABGB steht in `ABGB.Erwachsenenschutz` (dort `Befristung.erneuerungAnhaengig`), der Bestellungsbeschluss in `AussStrG.ErwachsenenvertreterBeschluss`.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 128 (`NOR40272257`), § 129 (`NOR40192621`). Vorfassung: § 128 (`NOR40192620`, 1. bis 31. Juli 2018).

Zitate:
* **§ 128 AußStrG:**
  * § 128 Abs 1 Satz 1: „Die Vorschriften für das Verfahren zur Bestellung eines gerichtlichen Erwachsenenvertreters sind auch auf das Verfahren über die Erweiterung, Einschränkung, Übertragung, Erneuerung und Beendigung der gerichtlichen Erwachsenenvertretung anzuwenden, soweit im Folgenden nichts anderes bestimmt ist.“
  * § 128 Abs 1 Satz 2: „Bei einer Einschränkung oder Beendigung der gerichtlichen Erwachsenenvertretung hat stets der Bund die Kosten endgültig zu tragen.“
  * § 128 Abs 1 Satz 3: „§ 125 gilt nur für den Beschluss über die Erweiterung der gerichtlichen Erwachsenenvertretung.“
  * § 128 Abs 2 Satz 1: „Das Gericht hat die in Abs. 1 genannten Verfahren auch auf Antrag des gerichtlichen Erwachsenenvertreters einzuleiten.“
  * § 128 Abs 2 Satz 2: „Diesem kommen die Aufgaben des Rechtsbeistands im Verfahren (§ 119) zu.“
  * § 128 Abs 2 Satz 3: „Im Verfahren über die Übertragung der gerichtlichen Erwachsenenvertretung kann das Gericht erforderlichenfalls einen vom bisherigen gerichtlichen Erwachsenenvertreter verschiedenen Vertreter für das Verfahren bestellen.“
  * § 128 Abs 3 Satz 1: „Das Gericht“
  * § 128 Abs 3 Z 1: „hat sich im Verfahren über die Erneuerung der Erwachsenenvertretung einen persönlichen Eindruck von der betroffenen Person zu verschaffen und, wenn es das für erforderlich hält, die betroffene Person dies beantragt oder deren Betreuungsumfeld dies anregt, den Erwachsenenschutzverein mit der Abklärung zu beauftragen;“
  * § 128 Abs 3 Z 2: „hat im Verfahren über die Erweiterung der gerichtlichen Erwachsenenvertretung, wenn diese um die Zustimmung zu einzelnen oder Arten von medizinischen Behandlungen, um die Entscheidung über eine dauerhafte Änderung des Wohnortes oder um einzelne oder Arten von Angelegenheiten des außerordentlichen Wirtschaftsbetriebes erweitert werden soll, den Erwachsenenschutzverein mit der Abklärung zu beauftragen und sich einen persönlichen Eindruck von der betroffenen Person zu verschaffen und“
  * § 128 Abs 3 Z 3: „kann sich in allen anderen Verfahren, wenn es das für erforderlich hält, einen persönlichen Eindruck von der betroffenen Person verschaffen, einen Sachverständigen bestellen oder eine mündliche Verhandlung durchführen sowie, ausgenommen im Verfahren über die Übertragung der gerichtlichen Erwachsenenvertretung, den Erwachsenenschutzverein mit der Abklärung beauftragen.“
  * § 128 Abs 4 Satz 1: „Das Gericht hat die betroffene Person und den gerichtlichen Erwachsenenvertreter zumindest ein halbes Jahr vor dem in § 123 Abs. 1 Z 4 genannten Zeitpunkt über die bevorstehende Beendigung der Erwachsenvertretung zu informieren und auf die Möglichkeit einer Erneuerung hinzuweisen.“
  * § 128 Abs 4 Satz 2: „Wurde vor dem in § 123 Abs. 1 Z 4 genannten Zeitpunkt ein Antrag auf Erneuerung gestellt oder das Verfahren über die Erneuerung von Amts wegen mit Beschluss eingeleitet, so bleibt die Bestellung des gerichtlichen Erwachsenenvertreters bis zur rechtskräftigen Entscheidung über die Erneuerung aufrecht.“
  * § 128 Abs 4 Satz 3: „Über das Einbringen des Antrags ist eine Bestätigung auszustellen.“
  * § 128 Abs 4 Satz 4: „Unterbleibt eine Erneuerung der gerichtlichen Erwachsenenvertretung, so hat das Gericht deren Beendigung durch Beschluss festzustellen.“
  * § 128 Abs 5: „Das Gericht hat die Änderung, Übertragung, Einleitung des Erneuerungsverfahrens, Erneuerung und Beendigung der gerichtlichen Erwachsenenvertretung im Österreichischen Zentralen Vertretungsverzeichnis einzutragen.“
* **§ 129 AußStrG:**
  * § 129 Satz 1: „Vor Anordnung eines Genehmigungsvorbehalts (§ 242 Abs. 2 ABGB) muss sich das Gericht einen persönlichen Eindruck von der betroffenen Person verschaffen, vor der Aufhebung eines Genehmigungsvorbehalts nur dann, wenn es dies für erforderlich hält.“
  * § 129 Satz 2: „Wenn dies das Gericht für erforderlich hält, hat es den Erwachsenenschutzverein mit der Abklärung zu beauftragen, einen Sachverständigen zu bestellen oder mündlich zu verhandeln.“
  * § 129 Satz 3: „§ 120 Abs. 2 und § 126 gelten sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, alle Treffer geholt: § 128: 35, § 129: 33. VwGH nicht abgefragt; VfGH abgefragt (Rechtssätze je Norm, 23. Dezember 2026): keine Treffer, keine Aufhebung.
* § 128, OGH **RS0126279** (`ECLI:AT:OGH0002:2010:RS0126279`, 2Ob101/10g; 7Ob36/11m; 2011-03-30): »Unter den „Vorschriften für das Verfahren zur Bestellung eines Sachwalters“ sind insbesondere die §§ 117 bis 127 AußStrG zu verstehen.« Einordnung: im Modell berücksichtigt in `bestellungsregelnSinngemaess`: zu den anzuwendenden Vorschriften des Bestellungsverfahrens gehören insbesondere §§ 117 bis 127.
* § 128, OGH **RS0120329** (`ECLI:AT:OGH0002:2005:RS0120329`, 1Ob182/05d; 2Ob102/08a; 2015-09-22): »Auf das Verfahren zur Bewirkung eines Wechsels in der Person des Sachwalters ist § 128 AußStrG nicht anzuwenden. Unanwendbar sind aber auch die anderen Sonderbestimmungen betreffend das Verfahren über die Sachwalterschaft für behinderte Personen (§§ 117 ff AußStrG), maßgebend sind vielmehr die Allgemeinen Verfahrensbestimmungen des Außerstreitgesetzes.« Einordnung: gelesen: auf den Wechsel in der Person des Sachwalters sind § 128 und §§ 117 ff nicht anzuwenden, sondern die allgemeinen Verfahrensbestimmungen. Für die Übertragung ist das durch § 128 Abs 1 in der Fassung des 2. ErwSchG überholt.
* § 128, OGH **RS0132244** (`ECLI:AT:OGH0002:2018:RS0132244`, 6Ob145/18v; 6Ob186/18y; 2018-12-19): »Da § 207m Abs 4 AußStrG eine sinngemäße Geltung des Absatz 3 für Altverfahren zur Änderung, Übertragung oder Beendigung einer Sachwalterschaft anordnet, ist in diesen Verfahren außerdem § 128 AußStrG idF 2. Erwachsenenschutz-Gesetz anzuwenden.« Einordnung: gelesen: in Altverfahren zur Änderung, Übertragung oder Beendigung einer Sachwalterschaft ist außerdem § 128 idF 2. ErwSchG anzuwenden (`Geltung.fortsetzung207m` rechnet nur die Fortsetzung nach § 207m Abs 3 und 4).
* § 128, OGH **RS0143748** (`ECLI:AT:OGH0002:2026:RS0143748`, 8Ob142/25b; 2026-01-28): »§ 128 Abs 2 Satz 2 AußStrG gilt auch für den Fall, dass eine betroffene Person mehrere gerichtliche Erwachsenenvertreter hat. Jedem von ihnen kommt dann die Stellung eines Rechtsbeistands im Verfahren zu, ohne Unterschied, ob das Verfahren über die Erweiterung, Einschränkung, Übertragung, Erneuerung und Beendigung der gerichtlichen Erwachsenenvertretung auf Antrag des einen oder anderen von ihnen oder von Amts wegen geführt wird. Im Sinne des § 116a Abs 1 Satz 2 AußStrG sind alle widerstreitende Anträge inhaltlich zu berücksichtigen.« Einordnung: im Modell berücksichtigt in `rechtsbeistandDurchVertreter`: gilt für alle gerichtlichen Erwachsenenvertreter.
* § 128, OGH **RS0132309** (`ECLI:AT:OGH0002:2018:RS0132309`, 6Ob186/18y; 2Ob127/22y; 2025-09-25): »Im Beendigungsverfahren obliegt es (ausschließlich) dem Gericht zu entscheiden, ob es weitere Erhebungsmaßnahmen für erforderlich hält. Die Beauftragung des Erwachsenenschutzvereins mit einer Abklärung, die Einholung eines Sachverständigengutachtens und die Durchführung einer mündlichen Verhandlung sind nicht zwingend erforderlich.« Einordnung: im Modell berücksichtigt in `schrittErforderlich128`: im Beendigungsverfahren entscheidet allein das Gericht über weitere Erhebungen; Abklärung, Gutachten und mündliche Verhandlung sind nicht zwingend.
* § 129, OGH **RS0132737** (`ECLI:AT:OGH0002:2019:RS0132737`, 4Ob115/19v; 6Ob244/19d; 2023-04-18): »Bei der Beurteilung, ob ein Genehmigungsvorbehalt angeordnet werden muss oder nicht, ist ausschließlich auf die Interessen der betroffenen Person Rücksicht zu nehmen, wobei die vom Gesetz ausdrücklich vorgegebene Zielrichtung in der größtmöglichen Wahrung der Autonomie und der Selbstbestimmung der betroffenen Person besteht.« Einordnung: gelesen: ob ein Genehmigungsvorbehalt anzuordnen ist, richtet sich ausschließlich nach den Interessen der betroffenen Person mit größtmöglicher Wahrung ihrer Autonomie; materiell in `ABGB`.
* § 129, OGH **RS0133034** (`ECLI:AT:OGH0002:2020:RS0133034`, 2Ob203/19w; 2020-01-30): »Die im Rahmen eines Erweiterungsverfahrens in einem Beschluss über die Bestellung zum einstweiligen Erwachsenenvertreter angeordneten Genehmigungsvorbehalte wirken nicht über die rechtskräftige Beendigung des Erweiterungsverfahrens hinaus.« Einordnung: gelesen: der Genehmigungsvorbehalt aus dem Erweiterungsverfahren endet mit dessen rechtskräftiger Beendigung.
* § 128: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0132952, RS0124204, RS0143716, RS0143717, RS0007737, RS0112219, RS0133034, RS0130298, RS0130296, RS0130969, RS0007761, RS0008075, RS0120156, RS0007771, RS0120206, RS0006724, RS0115660, RS0115348, RS0113565, RS0008069, RS0008072, RS0052775, RS0008065, RS0006747, RS0007653, RS0008068, RS0008073, RS0008070, RS0008067, RS0007742.
* § 129: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0007737, RS0008077, RS0008104, RS0008088, RS0008080, RS0008097, RS0006288, RS0008108, RFE0100013, RS0008093, RS0106036, RS0120206, RS0119538, RS0115660, RS0115388, RS0113565, RS0007754, RS0008091, RS0008072, RS0008084, RS0008087, RS0007881, RS0008089, RS0008095, RS0007852, RS0008073, RS0008083, RS0008099, RS0007454, RS0006744, RS0008098, RS0105014.

## Spannungen

**Wortlautfragen.**
* § 128 Abs 1 Satz 1 und Abs 3: Verweist Abs 1 auf die Bestellungsregeln, also auch auf den Antrag auf Sachverständigen (§ 120a) und Verhandlung (§ 121 Abs 1), oder verdrängt Abs 3 das für die Erneuerung und die wichtige Erweiterung, weil er dort beides nicht
  nennt? Das Modell gibt bei einem solchen Antrag ohne Erforderlichkeit ‚offen‘. Für die übrigen Verfahren (Z 3) entscheidet das Gericht über die Erforderlichkeit (für die Beendigung: RS0132309).
* § 128 Abs 4: ‚vor Ablauf der Frist‘. Ob ein Antrag am letzten Tag der Befristung noch ‚vor‘ dem Ablauf gestellt ist, hängt davon ab, ob die Frist mit Beginn oder mit Ende dieses Tages abläuft: hier gilt der Tag als noch davor (§ 902 Abs 2 ABGB); liegt das Ende an
  einem Samstag, Sonntag oder Feiertag und wird erst danach beantragt, ist das Ergebnis offen.
* § 128 Abs 3 Z 1 lautet seit 4. November 2025 anders als im Budgetbegleitgesetz 2025; die Übergangsregel (§ 207t) erfasst auch schon eingerichtete Vertretungen.

## Befunde

* **Für Änderungen gelten die Regeln der Bestellung sinngemäß; die Kosten trägt bei Einschränkung und Beendigung der Bund (`ausstr_kosten128`).**
* **Seit 1. Juli 2025 ist bei einer Erneuerung die Abklärung durch den Verein nicht mehr stets zwingend; ab 4. November 2025 auch auf Antrag der Person oder Anregung des Umfelds (`ausstr_clearing128_fassungen`).**
* **Wird die Erneuerung vor Ablauf der Befristung beantragt, bleibt die Vertretung bis zur rechtskräftigen Erledigung (`ausstr_erneuerung128`).**

## Annahmen

* ‚Erforderlich‘ und ‚anregt‘ sind Wertungen beziehungsweise Eingaben; das ‚Betreuungsumfeld‘ wird nicht bestimmt.
* § 128 Abs 4 Satz 1: Der Tag ein halbes Jahr vor dem Ende wird nicht wegen eines freien Tages verschoben (rückwärts gerechnet; die Gegenlesart schöbe ihn auf den vorigen oder folgenden Werktag). Bei fehlendem Monatstag gilt der letzte des Monats.

## Nicht modelliert

* Die §§ 116a bis 127 ‚sinngemäß‘ im Einzelnen (nur Wirksamkeit und Kosten): die Funktionen der anderen Module sind mit dem Verfahrensgegenstand anzuwenden.
* § 129 Satz 3, § 126: die Verständigung und Eintragung rechnen `ErwachsenenvertreterBeschluss.verstaendigen126` und die folgenden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 128, 129 AußStrG, OGH RS0126279, RS0143748, RS0132309 (Änderung, Erneuerung, Beendigung und Genehmigungsvorbehalt) | `ausstr_clearing128_fassungen`, `ausstr_erneuerung128`, `ausstr_genehmigungsvorbehalt129`

namespace AustrianLawLean.AussStrG.ErwachsenenvertretungAenderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.AussStrG.Geltung (nurAb nurGeltend fassungAb116a fassungAb128z2 fassungAb128z1)

/-- Die Änderungsart. -/
inductive Aenderungsart where
  | erweiterung
  | einschraenkung
  | uebertragung
  | erneuerung
  | beendigung
  deriving DecidableEq, Repr

/-- **§ 128 Abs 1 Satz 1:** Gelten §§ 116a bis 127 für das Verfahren sinngemäß? Ja, für alle fünf.
    * @key 20003047/p128/abs1/satz1 -/
def bestellungsregelnSinngemaess (tag : Datum) (_ : Aenderungsart) : Option Ausgang := nurGeltend 128 1 tag .besteht

/-- Wer die Kosten trägt. -/
inductive Kostentraeger128 where
  /-- Immer der Bund. -/
  | bund
  /-- Nach § 124 (`ErwachsenenvertreterBeschluss.kostenteilung124`). -/
  | nach124
  deriving DecidableEq, Repr

/-- **§ 128 Abs 1 Satz 2:** Wer trägt die Kosten? Bei Einschränkung und Beendigung stets der Bund, sonst nach § 124.
    * @key 20003047/p128/abs1/satz2 -/
def kosten128 (tag : Datum) : Aenderungsart → Option Kostentraeger128
  | .einschraenkung | .beendigung => nurGeltend 128 1 tag .bund
  | _ => nurGeltend 128 1 tag .nach124

/-- **§ 128 Abs 1 Satz 3:** Gilt § 125 (keine vorläufige Wirksamkeit) für den Beschluss? „Nur“ für den über die Erweiterung.
    * @key 20003047/p128/abs1/satz3 -/
def gilt125Bei128 (tag : Datum) : Aenderungsart → Option Ausgang
  | .erweiterung => nurGeltend 128 1 tag .besteht
  | _ => nurGeltend 128 1 tag .ausgeschlossen

/-- **§ 128 Abs 2 Satz 1:** Leitet das Gericht auf Antrag des gerichtlichen Erwachsenenvertreters ein Verfahren ein? Ja, zur Erweiterung, Einschränkung, Beendigung, Übertragung oder Erneuerung.
    * @key 20003047/p128/abs2/satz1 -/
def einleitungAufAntragDesVertreters (tag : Datum) (antragDesVertreters : Bool) : Option Ausgang :=
  nurGeltend 128 2 tag (if antragDesVertreters then .besteht else .nichtGeregelt)

/-- **§ 128 Abs 2 Satz 2 (RS0143748):** Kommen dem gerichtlichen Erwachsenenvertreter die Aufgaben des Rechtsbeistands zu? Ja, außer das Gericht hat bei der Übertragung einen anderen bestellt.
    * @key 20003047/p128/abs2/satz2 -/
def rechtsbeistandDurchVertreter (tag : Datum) (art : Aenderungsart) (gerichtBestelltAnderen : Bool) : Option Ausgang :=
  nurGeltend 128 2 tag (if art = .uebertragung && gerichtBestelltAnderen then .ausgeschlossen else .besteht)

/-- **§ 128 Abs 2 Satz 3:** Darf das Gericht einen vom bisherigen Vertreter verschiedenen Vertreter für das Verfahren bestellen? Im Übertragungsverfahren erforderlichenfalls; sonst sagt Satz 3 nichts.
    * @key 20003047/p128/abs2/satz3 -/
def andererRechtsbeistandBestellbar128 (tag : Datum) (art : Aenderungsart) (erforderlich : Wertung) : Option Ausgang :=
  nurGeltend 128 2 tag
    (if art = .uebertragung then match erforderlich with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen
     else .nichtGeregelt)

/-- Ein Verfahrensschritt nach § 128 Abs 3. -/
inductive Schritt128 where
  | abklaerung
  | persoenlicherEindruck
  | sachverstaendiger
  | muendlicheVerhandlung
  deriving DecidableEq, Repr

/-- Die Lage für § 128 Abs 3. -/
structure Lage128 where
  art : Aenderungsart
  /-- Bei der Erweiterung: um medizinische Angelegenheiten, dauerhafte Wohnortänderung oder Vermögen außerhalb des ordentlichen Wirtschaftsbetriebs. -/
  erweiterungUmMedizinWohnortOderAusserordentlich : Bool
  /-- Die betroffene Person beantragt die Abklärung. -/
  antragDerPerson : Bool
  /-- Jemand aus dem Betreuungsumfeld regt sie an. -/
  anregungBetreuungsumfeld : Bool
  /-- Das Gericht hält den Schritt für erforderlich. -/
  erforderlich : Wertung
  /-- Die betroffene Person beantragt einen Sachverständigen. -/
  antragSachverstaendiger : Bool
  /-- Die betroffene Person beantragt eine mündliche Verhandlung. -/
  antragVerhandlung : Bool

/-- Die Fassungen von § 128 Abs 3 nach dem Entscheidungstag. -/
inductive Regime128 where
  | bisJuni2025
  | ab1Juli2025
  | ab4November2025
  deriving DecidableEq, Repr

/-- Die Fassung am Tag, ‚none‘ vor dem 1. Juli 2018. -/
def regime128 (tag : Datum) : Option Regime128 :=
  nurAb fassungAb116a tag
    (if tag.lt fassungAb128z2 then .bisJuni2025 else if tag.lt fassungAb128z1 then .ab1Juli2025 else .ab4November2025)

/-- Muss der Schritt gesetzt werden? Zwingend nach Abs 3 Z 1 und 2 (je Fassung); sonst, wenn das Gericht es für erforderlich hält; in den Verfahren der Z 3 erzwingt ein Antrag nichts (Lesart; für die Beendigung RS0132309). Abklärung bei der Übertragung
    nicht („ausgenommen“). Antrag auf Sachverständigen oder Verhandlung bei Erneuerung oder wichtiger Erweiterung ohne Erforderlichkeit: offen (Reichweite des Verweises in Abs 1). -/
def schrittErforderlichIm (r : Regime128) (l : Lage128) (s : Schritt128) : Ausgang :=
  let kann : Ausgang := match l.erforderlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen
  let erweiterungWichtig := l.art = .erweiterung && l.erweiterungUmMedizinWohnortOderAusserordentlich
  let erneuerung := l.art = .erneuerung
  let aufAntrag (beantragt : Bool) : Ausgang :=
    if (erweiterungWichtig || erneuerung) && beantragt then match l.erforderlich with | .ja => .besteht | _ => .offen else kann
  match s with
  | .persoenlicherEindruck => if erweiterungWichtig || erneuerung then .besteht else kann
  | .abklaerung =>
    if l.art = .uebertragung then .ausgeschlossen
    else if erweiterungWichtig then .besteht
    else match r with
      | .bisJuni2025 => if erneuerung then .besteht else kann
      | .ab1Juli2025 => kann
      | .ab4November2025 => if erneuerung && (l.antragDerPerson || l.anregungBetreuungsumfeld) then .besteht else kann
  | .sachverstaendiger => aufAntrag l.antragSachverstaendiger
  | .muendlicheVerhandlung => aufAntrag l.antragVerhandlung

/-- **§ 128 Abs 3:** Ist der Schritt bei der Änderung am Entscheidungstag zu setzen? Siehe `schrittErforderlichIm`; vor 1. Juli 2018 ‚none‘.
    * @key 20003047/p128/abs3 -/
def schrittErforderlich128 (tag : Datum) (l : Lage128) (s : Schritt128) : Option Ausgang := (regime128 tag).map fun r => schrittErforderlichIm r l s

/-- **§ 128 Abs 4 Satz 1:** Ist die Person spätestens sechs Monate vor dem Ende der Befristung zu informieren? Ja; `bisSechsMonateVorher` ist der letzte Tag dafür.
    * @key 20003047/p128/abs4/satz1 -/
def informationBis (tag befristungsende : Datum) : Option Datum :=
  nurGeltend 128 4 tag
    (let m := if befristungsende.monat > 6 then ⟨befristungsende.jahr, befristungsende.monat - 6, min befristungsende.tag (Datum.tageImMonat befristungsende.jahr (befristungsende.monat - 6))⟩
              else ⟨befristungsende.jahr - 1, befristungsende.monat + 6, min befristungsende.tag (Datum.tageImMonat (befristungsende.jahr - 1) (befristungsende.monat + 6))⟩
     m)

/-- **§ 128 Abs 4 Satz 2:** Wird die Vertretung bis zur rechtskräftigen Erledigung fortgesetzt? Wenn vor Ablauf der Frist beantragt oder von Amts wegen eingeleitet wurde (`antrag`: Tag des Antrags oder Einleitungsbeschlusses).
    Am Tag nach dem rechnerischen Ende nicht mehr, außer das Ende ist ein freier Tag (dann offen).
    * @key 20003047/p128/abs4/satz2 -/
def antragRechtzeitig128 (k : Fristkalender) (antrag befristungsende : Datum) : Wertung :=
  if antrag.le befristungsende then .ja
  else match inFristVerschiebungOffen k befristungsende antrag with
    | .nein => .nein
    | _ => .offen

/-- **§ 128 Abs 4 Satz 2:** Ist ein rechtzeitig begonnenes Erneuerungsverfahren anhängig und noch nicht rechtskräftig erledigt? Das Ergebnis ist eine `Wertung`; `Befristung.erneuerungAnhaengig` in `ABGB.Erwachsenenschutz` ist dagegen
    eine Ja-Nein-Eingabe, und ‚offen‘ lässt sich dort nicht einsetzen. -/
def erneuerungAnhaengig128 (k : Fristkalender) (antrag befristungsende : Datum) (rechtskraeftigErledigt : Bool) : Wertung :=
  if rechtskraeftigErledigt then .nein else antragRechtzeitig128 k antrag befristungsende

/-- **§ 128 Abs 4 Satz 3:** Ist über das Einbringen des Antrags auf Erneuerung eine Bestätigung auszustellen? Ja, ohne weitere Bedingung.
    * @key 20003047/p128/abs4/satz3 -/
def bestaetigungAntrag (tag : Datum) (antragEingebracht : Bool) : Option Ausgang :=
  nurGeltend 128 4 tag (if antragEingebracht then .besteht else .nichtGeregelt)

/-- **§ 128 Abs 4 Satz 4:** Ist die Beendigung mit Beschluss festzustellen? Wenn die Vertretung nicht erneuert wird.
    * @key 20003047/p128/abs4/satz4 -/
def beendigungFeststellen (tag : Datum) (erneuert : Bool) : Option Ausgang :=
  nurGeltend 128 4 tag (if erneuert then .nichtGeregelt else .besteht)

/-- Was in das Zentrale Vertretungsverzeichnis einzutragen sein kann. -/
inductive Eintragung128 where
  | erweiterung
  | einschraenkung
  | uebertragung
  | einleitungErneuerung
  | erneuerung
  | beendigung
  /-- Die Bestellung selbst nennt § 128 Abs 5 nicht (§ 126 Abs 2 Satz 2). -/
  | bestellung
  deriving DecidableEq, Repr

/-- **§ 128 Abs 5:** Hat das Gericht dies im Zentralen Vertretungsverzeichnis einzutragen? Änderung (Erweiterung, Einschränkung), Übertragung, Einleitung des Erneuerungsverfahrens, Erneuerung und Beendigung. Ab 1. Juli 2018; die Einleitung des Erneuerungsverfahrens nennt der Text erst seit 1. August 2018 (`NOR40192620`: davor ‚nicht geregelt‘).
    * @key 20003047/p128/abs5 -/
def eintragungAenderung (tag : Datum) : Eintragung128 → Option Ausgang
  | .bestellung => nurAb fassungAb116a tag .nichtGeregelt
  | .einleitungErneuerung => nurAb fassungAb116a tag (if !tag.lt (AustrianLawLean.AussStrG.Geltung.fassungAb 128 5) then .besteht else .nichtGeregelt)
  | _ => nurAb fassungAb116a tag .besteht

/-- Anordnung oder Aufhebung des Genehmigungsvorbehalts. -/
inductive Vorbehaltsschritt where
  | anordnung
  | aufhebung
  deriving DecidableEq, Repr

/-- **§ 129 Satz 1:** Ist der persönliche Eindruck zu verschaffen? Vor der Anordnung stets, vor der Aufhebung nur, wenn erforderlich.
    * @key 20003047/p129/t1/satz1 -/
def eindruck129 (tag : Datum) (s : Vorbehaltsschritt) (erforderlich : Wertung) : Option Ausgang :=
  nurGeltend 129 1 tag
    (match s with
     | .anordnung => .besteht
     | .aufhebung => match erforderlich with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- **§ 129 Satz 3 mit § 120 Abs 2:** Darf der Genehmigungsvorbehalt jetzt angeordnet werden? Erst nach Abklärung und Erstanhörung, außer bei drohendem erheblichem und unwiederbringlichem Nachteil
    (`ErwachsenenvertreterVerfahren.einstweiligVorAbklaerung`, ohne den Fall der verhinderten Erstanhörung). Die sinngemäße Geltung des § 126 rechnen die Funktionen in `ErwachsenenvertreterBeschluss`.
    * @key 20003047/p129/t1/satz3 -/
def vorbehaltVorAbklaerung129 (tag : Datum) (abgeklaert erstanhoert : Bool) (erheblicherNachteil unwiederbringlicherNachteil : Wertung) : Option Ausgang :=
  (nurGeltend 129 1 tag ()).bind fun _ =>
    AustrianLawLean.AussStrG.ErwachsenenvertreterVerfahren.einstweiligVorAbklaerung tag abgeklaert erstanhoert false erheblicherNachteil unwiederbringlicherNachteil

/-- **§ 129 Satz 2:** Sind Abklärung, Sachverständiger oder Verhandlung nötig? Wenn erforderlich.
    * @key 20003047/p129/t1/satz2 -/
def weitererSchritt129 (tag : Datum) (s : Schritt128) (erforderlich : Wertung) : Option Ausgang :=
  nurGeltend 129 1 tag
    (match s with
     | .persoenlicherEindruck => .nichtGeregelt
     | _ => match erforderlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

theorem ausstr_aenderung128 :
    bestellungsregelnSinngemaess ⟨2026, 3, 1⟩ .erneuerung = some .besteht ∧ gilt125Bei128 ⟨2026, 3, 1⟩ .erweiterung = some .besteht ∧
    gilt125Bei128 ⟨2026, 3, 1⟩ .einschraenkung = some .ausgeschlossen ∧ gilt125Bei128 ⟨2026, 3, 1⟩ .uebertragung = some .ausgeschlossen ∧
    gilt125Bei128 ⟨2026, 3, 1⟩ .erneuerung = some .ausgeschlossen ∧ gilt125Bei128 ⟨2026, 3, 1⟩ .beendigung = some .ausgeschlossen ∧
    einleitungAufAntragDesVertreters ⟨2026, 3, 1⟩ true = some .besteht ∧ einleitungAufAntragDesVertreters ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    rechtsbeistandDurchVertreter ⟨2026, 3, 1⟩ .erweiterung false = some .besteht ∧ rechtsbeistandDurchVertreter ⟨2026, 3, 1⟩ .erweiterung true = some .besteht ∧
    rechtsbeistandDurchVertreter ⟨2026, 3, 1⟩ .uebertragung false = some .besteht ∧ rechtsbeistandDurchVertreter ⟨2026, 3, 1⟩ .uebertragung true = some .ausgeschlossen ∧
    andererRechtsbeistandBestellbar128 ⟨2026, 3, 1⟩ .uebertragung .ja = some .besteht ∧ andererRechtsbeistandBestellbar128 ⟨2026, 3, 1⟩ .uebertragung .nein = some .ausgeschlossen ∧
    andererRechtsbeistandBestellbar128 ⟨2026, 3, 1⟩ .uebertragung .offen = some .offen ∧ andererRechtsbeistandBestellbar128 ⟨2026, 3, 1⟩ .beendigung .ja = some .nichtGeregelt ∧
    eintragungAenderung ⟨2026, 3, 1⟩ .erweiterung = some .besteht ∧ eintragungAenderung ⟨2026, 3, 1⟩ .einschraenkung = some .besteht ∧
    eintragungAenderung ⟨2026, 3, 1⟩ .uebertragung = some .besteht ∧ eintragungAenderung ⟨2026, 3, 1⟩ .einleitungErneuerung = some .besteht ∧
    eintragungAenderung ⟨2026, 3, 1⟩ .erneuerung = some .besteht ∧ eintragungAenderung ⟨2026, 3, 1⟩ .beendigung = some .besteht ∧
    eintragungAenderung ⟨2026, 3, 1⟩ .bestellung = some .nichtGeregelt ∧ eintragungAenderung ⟨2018, 7, 31⟩ .beendigung = some .besteht ∧ eintragungAenderung ⟨2018, 7, 31⟩ .bestellung = some .nichtGeregelt ∧
    eintragungAenderung ⟨2018, 7, 31⟩ .einleitungErneuerung = some .nichtGeregelt ∧ eintragungAenderung ⟨2018, 8, 1⟩ .einleitungErneuerung = some .besteht ∧
    eintragungAenderung ⟨2018, 6, 30⟩ .einleitungErneuerung = none := by decide

theorem ausstr_kosten128 :
    kosten128 ⟨2026, 3, 1⟩ .einschraenkung = some .bund ∧ kosten128 ⟨2026, 3, 1⟩ .beendigung = some .bund ∧ kosten128 ⟨2026, 3, 1⟩ .erweiterung = some .nach124 ∧
    kosten128 ⟨2026, 3, 1⟩ .erneuerung = some .nach124 ∧ kosten128 ⟨2026, 3, 1⟩ .uebertragung = some .nach124 ∧ kosten128 ⟨2018, 6, 30⟩ .beendigung = none := by decide

theorem ausstr_clearing128_fassungen :
    let e : Lage128 := ⟨.erneuerung, false, false, false, .nein, false, false⟩
    schrittErforderlich128 ⟨2025, 6, 30⟩ e .abklaerung = some .besteht ∧ schrittErforderlich128 ⟨2025, 7, 1⟩ e .abklaerung = some .nichtGeregelt ∧
    schrittErforderlich128 ⟨2025, 11, 3⟩ { e with antragDerPerson := true } .abklaerung = some .nichtGeregelt ∧
    schrittErforderlich128 ⟨2025, 11, 4⟩ { e with antragDerPerson := true } .abklaerung = some .besteht ∧
    schrittErforderlich128 ⟨2025, 11, 4⟩ { e with anregungBetreuungsumfeld := true } .abklaerung = some .besteht ∧
    schrittErforderlich128 ⟨2025, 11, 4⟩ e .abklaerung = some .nichtGeregelt ∧ schrittErforderlich128 ⟨2025, 11, 4⟩ { e with erforderlich := .ja } .abklaerung = some .besteht ∧
    schrittErforderlich128 ⟨2025, 11, 4⟩ { e with erforderlich := .offen } .abklaerung = some .offen ∧
    schrittErforderlich128 ⟨2025, 11, 4⟩ e .persoenlicherEindruck = some .besteht ∧ schrittErforderlich128 ⟨2025, 7, 1⟩ e .persoenlicherEindruck = some .besteht ∧
    schrittErforderlich128 ⟨2018, 6, 30⟩ e .abklaerung = none := by decide

theorem ausstr_schritte128_beispiele :
    let w : Lage128 := ⟨.erweiterung, true, false, false, .nein, false, false⟩
    schrittErforderlich128 ⟨2026, 3, 1⟩ w .abklaerung = some .besteht ∧ schrittErforderlich128 ⟨2026, 3, 1⟩ w .persoenlicherEindruck = some .besteht ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ { w with erweiterungUmMedizinWohnortOderAusserordentlich := false } .abklaerung = some .nichtGeregelt ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ { w with erweiterungUmMedizinWohnortOderAusserordentlich := false } .persoenlicherEindruck = some .nichtGeregelt ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ ⟨.uebertragung, false, true, true, .ja, false, false⟩ .abklaerung = some .ausgeschlossen ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ ⟨.einschraenkung, false, true, true, .nein, true, true⟩ .abklaerung = some .nichtGeregelt ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ w .sachverstaendiger = some .nichtGeregelt ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ { w with erforderlich := .ja } .muendlicheVerhandlung = some .besteht ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ { w with antragSachverstaendiger := true } .sachverstaendiger = some .offen ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ { w with antragSachverstaendiger := true } .muendlicheVerhandlung = some .nichtGeregelt ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ { w with antragVerhandlung := true } .muendlicheVerhandlung = some .offen ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ { w with antragVerhandlung := true, erforderlich := .ja } .muendlicheVerhandlung = some .besteht ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ ⟨.erneuerung, false, false, false, .nein, true, false⟩ .sachverstaendiger = some .offen ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ ⟨.beendigung, false, false, false, .nein, true, true⟩ .sachverstaendiger = some .nichtGeregelt ∧
    schrittErforderlich128 ⟨2026, 3, 1⟩ ⟨.beendigung, false, false, false, .nein, true, true⟩ .muendlicheVerhandlung = some .nichtGeregelt := by decide

theorem ausstr_erneuerung128 :
    informationBis ⟨2026, 3, 1⟩ ⟨2029, 8, 31⟩ = some ⟨2029, 2, 28⟩ ∧ informationBis ⟨2026, 3, 1⟩ ⟨2029, 5, 10⟩ = some ⟨2028, 11, 10⟩ ∧
    informationBis ⟨2026, 3, 1⟩ ⟨2029, 6, 30⟩ = some ⟨2028, 12, 30⟩ ∧ informationBis ⟨2026, 3, 1⟩ ⟨2029, 7, 31⟩ = some ⟨2029, 1, 31⟩ ∧
    informationBis ⟨2026, 3, 1⟩ ⟨2028, 8, 31⟩ = some ⟨2028, 2, 29⟩ ∧
    antragRechtzeitig128 kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧ antragRechtzeitig128 kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 3, 3⟩ = .nein ∧
    antragRechtzeitig128 kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen ∧
    erneuerungAnhaengig128 kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ false = .ja ∧ erneuerungAnhaengig128 kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true = .nein ∧
    bestaetigungAntrag ⟨2026, 3, 1⟩ true = some .besteht ∧ bestaetigungAntrag ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    beendigungFeststellen ⟨2026, 3, 1⟩ false = some .besteht ∧ beendigungFeststellen ⟨2026, 3, 1⟩ true = some .nichtGeregelt := by decide +kernel

theorem ausstr_genehmigungsvorbehalt129 :
    eindruck129 ⟨2026, 3, 1⟩ .anordnung .nein = some .besteht ∧ eindruck129 ⟨2026, 3, 1⟩ .aufhebung .nein = some .ausgeschlossen ∧
    eindruck129 ⟨2026, 3, 1⟩ .aufhebung .ja = some .besteht ∧ eindruck129 ⟨2026, 3, 1⟩ .aufhebung .offen = some .offen ∧
    weitererSchritt129 ⟨2026, 3, 1⟩ .sachverstaendiger .ja = some .besteht ∧ weitererSchritt129 ⟨2026, 3, 1⟩ .abklaerung .nein = some .nichtGeregelt ∧
    weitererSchritt129 ⟨2026, 3, 1⟩ .persoenlicherEindruck .ja = some .nichtGeregelt ∧
    vorbehaltVorAbklaerung129 ⟨2026, 3, 1⟩ true true .nein .nein = some .besteht ∧ vorbehaltVorAbklaerung129 ⟨2026, 3, 1⟩ true false .nein .ja = some .ausgeschlossen ∧
    vorbehaltVorAbklaerung129 ⟨2026, 3, 1⟩ false false .ja .ja = some .besteht ∧ vorbehaltVorAbklaerung129 ⟨2026, 3, 1⟩ false false .offen .ja = some .offen := by decide

/-- Am Tag vor dem Beginn gibt keine Funktion ein Ergebnis (30. Juni 2018). -/
theorem ausstr_beginn128_129 :
    let d : Datum := ⟨2018, 6, 30⟩
    bestellungsregelnSinngemaess d .erneuerung = none ∧ kosten128 d .erweiterung = none ∧ gilt125Bei128 d .erweiterung = none ∧
    gilt125Bei128 d .beendigung = none ∧ einleitungAufAntragDesVertreters d true = none ∧ rechtsbeistandDurchVertreter d .erweiterung false = none ∧
    andererRechtsbeistandBestellbar128 d .uebertragung .ja = none ∧ eintragungAenderung d .bestellung = none ∧ eintragungAenderung d .beendigung = none ∧
    informationBis d ⟨2029, 1, 1⟩ = none ∧ bestaetigungAntrag d true = none ∧ beendigungFeststellen d false = none ∧
    eindruck129 d .anordnung .ja = none ∧ vorbehaltVorAbklaerung129 d true true .ja .ja = none ∧ weitererSchritt129 d .abklaerung .ja = none := by decide

/-- Am ersten Geltungstag gibt jede Funktion ein Ergebnis (1. Juli bzw. 1. August 2018). -/
theorem ausstr_erstertag128_129 :
    (bestellungsregelnSinngemaess ⟨2018, 7, 1⟩ .erneuerung).isSome = true ∧ (kosten128 ⟨2018, 7, 1⟩ .erweiterung).isSome = true ∧ (gilt125Bei128 ⟨2018, 7, 1⟩ .erweiterung).isSome = true ∧
    (gilt125Bei128 ⟨2018, 7, 1⟩ .beendigung).isSome = true ∧ (einleitungAufAntragDesVertreters ⟨2018, 7, 1⟩ true).isSome = true ∧ (rechtsbeistandDurchVertreter ⟨2018, 7, 1⟩ .erweiterung false).isSome = true ∧
    (informationBis ⟨2018, 7, 1⟩ ⟨2029, 1, 1⟩).isSome = true ∧ (bestaetigungAntrag ⟨2018, 7, 1⟩ true).isSome = true ∧ (beendigungFeststellen ⟨2018, 7, 1⟩ false).isSome = true ∧
    (eindruck129 ⟨2018, 7, 1⟩ .anordnung .ja).isSome = true ∧ (vorbehaltVorAbklaerung129 ⟨2018, 7, 1⟩ true true .ja .ja).isSome = true ∧ (weitererSchritt129 ⟨2018, 7, 1⟩ .abklaerung .ja).isSome = true ∧
    (andererRechtsbeistandBestellbar128 ⟨2018, 7, 1⟩ .uebertragung .ja).isSome = true ∧ (eintragungAenderung ⟨2018, 7, 1⟩ .erneuerung).isSome = true ∧ (eintragungAenderung ⟨2018, 7, 1⟩ .einleitungErneuerung).isSome = true ∧ (eintragungAenderung ⟨2018, 7, 1⟩ .bestellung).isSome = true := by decide

end AustrianLawLean.AussStrG.ErwachsenenvertretungAenderung
