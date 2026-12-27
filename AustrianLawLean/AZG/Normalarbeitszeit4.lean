import AustrianLawLean.AZG.Geltungsbereich1
import AustrianLawLean.AZG.Nachtarbeit12a

/-!
# Andere Verteilung der Normalarbeitszeit, Gleitzeit, Dekade, Arbeitsbereitschaft (§§ 4 bis 5a AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 4 (`NOR40206198`), § 4a
(`NOR40090333`), § 4b (`NOR40206199`), § 4c (`NOR12095956`), § 5 (`NOR12113692`), § 5a (`NOR40090335`), § 6 (`NOR40090336`), § 32c (`NOR40206211`).

Stichtage: `hoechstNormal`, `schichtTag`, `schichtWochenHoechst` und `zweiterArzt` antworten ab dem 1. Jänner 2008 (§ 1a, § 4, § 4a
Abs 2 und 4, § 5a Abs 4 in der Fassung BGBl. I Nr. 61/2007, § 34 Abs 21); `gleitzeitTag`, `gleitzeitSchnittOk`, `gleitzeitUeberstunden`
und `guthabenKeineUeberstunde` ab dem 1. September 2018 (§ 4 Abs 7, § 4b Abs 4 und 5 in der Fassung BGBl. I Nr. 53/2018, § 34 Abs 37).
Davor geben sie `none`; alte Fassungen werden nicht nachgerechnet. Die übrigen Funktionen sind Hilfsrechnungen ohne Datum.

Übergang (§ 32c Abs 10): „Bestehende Gleitzeitvereinbarungen bleiben aufrecht.“ Günstigere Regelungen in Kollektivverträgen und
Betriebsvereinbarungen bleiben unberührt. `gleitzeitTag` fragt daher, ob eine ältere Vereinbarung die Tagesgrenze bei zehn Stunden
hält; die Begründung des Abänderungsantrags AA-34 XXVI. GP (zu I) sagt, dass eine solche Begrenzung nicht von selbst auf zwölf Stunden
steigt.

Zitate:
* **§ 4 AZG:**
  * § 4 Abs 1 Satz 1: „Der Kollektivvertrag kann eine tägliche Normalarbeitszeit von bis zu zehn Stunden zulassen, soweit nach diesem Bundesgesetz eine kürzere Normalarbeitszeit vorgesehen ist.“
  * § 4 Abs 1 Satz 2: „Darüber hinaus gehende Verlängerungsmöglichkeiten bleiben unberührt.“
  * § 4 Abs 2 Satz 1: „Zur Erreichung einer längeren Freizeit, die mit der wöchentlichen Ruhezeit oder einer Ruhezeit gemäß § 12 zusammenhängen muss, kann die Normalarbeitszeit an einzelnen Tagen regelmäßig gekürzt und die ausfallende Normalarbeitszeit auf die übrigen Tage der Woche verteilt werden.“
  * § 4 Abs 2 Satz 2: „Die Betriebsvereinbarung, für Arbeitnehmer in Betrieben, in denen kein Betriebsrat errichtet ist, das Arbeitsinspektorat, kann eine andere ungleichmäßige Verteilung der Normalarbeitszeit innerhalb der Woche zulassen, soweit dies die Art des Betriebes erfordert.“
  * § 4 Abs 2 Satz 3: „Die tägliche Normalarbeitszeit darf neun Stunden nicht überschreiten.“
  * § 4 Abs 3 Satz 1: „Fällt in Verbindung mit Feiertagen die Arbeitszeit an Werktagen aus, um den Arbeitnehmern eine längere zusammenhängende Freizeit zu ermöglichen, so kann die ausfallende Normalarbeitszeit auf die Werktage von höchstens 13 zusammenhängenden, die Ausfallstage einschließenden Wochen verteilt werden.“
  * § 4 Abs 3 Satz 2: „Der Kollektivvertrag kann den Einarbeitungszeitraum verlängern.“
  * § 4 Abs 3 Satz 3: „Die tägliche Normalarbeitszeit darf“
  * § 4 Abs 3 Z 1: „bei einem Einarbeitungszeitraum von bis zu 13 Wochen zehn Stunden“
  * § 4 Abs 3 Z 2: „bei einem längeren Einarbeitungszeitraum neun Stunden“
  * § 4 Abs 3 Schlussteil: „nicht überschreiten.“
  * § 4 Abs 4 Satz 1: „Die wöchentliche Normalarbeitszeit des Personals von Verkaufsstellen im Sinne des Öffnungszeitengesetzes 2003, BGBl. I Nr. 48/2003, und sonstiger Arbeitnehmer des Handels kann in den einzelnen Wochen eines Durchrechnungszeitraumes von vier Wochen bis auf 44 Stunden ausgedehnt werden, wenn innerhalb dieses Zeitraumes die durchschnittliche wöchentliche Normalarbeitszeit 40 Stunden bzw. die durch Kollektivvertrag festgelegte Normalarbeitszeit nicht überschreitet.“
  * § 4 Abs 4 Satz 2: „Der Kollektivvertrag kann eine Verlängerung des Durchrechnungszeitraumes zulassen.“
  * § 4 Abs 4 Satz 3: „Die tägliche Normalarbeitszeit darf neun Stunden nicht überschreiten.“
  * § 4 Abs 5 Satz 1: „Der zur Erreichung der durchschnittlichen Normalarbeitszeit nach Abs. 4 im Durchrechnungszeitraum erforderliche Zeitausgleich ist unter Berücksichtigung der jeweiligen Betriebserfordernisse zusammenhängend zu gewähren.“
  * § 4 Abs 5 Satz 2: „Ein Zeitausgleich von mehr als vier Stunden kann in zwei Teilen gewährt werden, wobei ein Teil mindestens vier Stunden zu betragen hat.“
  * § 4 Abs 6 Satz 1: „Für Arbeitnehmer, die nicht unter Abs. 4 fallen, kann der Kollektivvertrag zulassen, dass in einzelnen Wochen eines Durchrechnungszeitraumes von bis zu einem Jahr die Normalarbeitszeit“
  * § 4 Abs 6 Z 1: „bei einem Durchrechnungszeitraum von bis zu acht Wochen auf höchstens 50 Stunden,“
  * § 4 Abs 6 Z 2: „bei einem längeren Durchrechnungszeitraum auf höchstens 48 Stunden,“
  * § 4 Abs 6 Schlussteil Satz 1: „ausgedehnt wird, wenn sie innerhalb dieses Zeitraumes im Durchschnitt 40 Stunden bzw. die durch Kollektivvertrag festgelegte Normalarbeitszeit nicht überschreitet.“
  * § 4 Abs 6 Schlussteil Satz 2: „Der Kollektivvertrag kann einen längeren Durchrechnungszeitraum unter der Bedingung zulassen, dass der zur Erreichung der durchschnittlichen Normalarbeitszeit erforderliche Zeitausgleich jedenfalls in mehrwöchigen zusammenhängenden Zeiträumen verbraucht wird.“
  * § 4 Abs 6 Schlussteil Satz 3: „Die tägliche Normalarbeitszeit darf neun Stunden nicht überschreiten.“
  * § 4 Abs 7: „Der Kollektivvertrag kann bei einer Arbeitszeitverteilung gemäß Abs. 4 und 6 eine mehrmalige Übertragung von Zeitguthaben und Zeitschulden in die nächsten Durchrechnungszeiträume zulassen.“
  * § 4 Abs 8 Satz 1: „Die Betriebsvereinbarung kann eine tägliche Normalarbeitszeit von bis zu zehn Stunden zulassen, wenn die gesamte Wochenarbeitszeit regelmäßig auf vier Tage verteilt wird.“
  * § 4 Abs 8 Satz 2: „In Betrieben, in denen kein Betriebsrat errichtet ist, kann eine solche Arbeitszeitverteilung schriftlich vereinbart werden.“
  * § 4 Abs 9: „Für Arbeitnehmer in Betrieben gemäß § 2 Abs. 2a des Bauarbeiter-Urlaubs- und Abfertigungsgesetzes, BGBl. Nr. 414/1972, gilt Abs. 3 mit der Maßgabe, dass die tägliche Normalarbeitszeit bei Verlängerung des Einarbeitungszeitraumes durch Kollektivvertrag zehn Stunden nicht überschreiten darf. Abs. 8 ist nicht anzuwenden.“
* **§ 4a AZG:**
  * § 4a Abs 1 Satz 1: „Bei mehrschichtiger Arbeitsweise ist ein Schichtplan zu erstellen.“
  * § 4a Abs 1 Satz 2: „Die wöchentliche Normalarbeitszeit darf“
  * § 4a Abs 1 Z 1: „innerhalb des Schichtturnusses oder“
  * § 4a Abs 1 Z 2: „bei Durchrechnung der Normalarbeitszeit gemäß § 4 Abs. 6 innerhalb des Durchrechnungszeitraumes“
  * § 4a Abs 1 Schlussteil: „im Durchschnitt 40 Stunden bzw. die durch Kollektivvertrag festgelegte Normalarbeitszeit nicht überschreiten.“
  * § 4a Abs 2: „Die tägliche Normalarbeitszeit darf neun Stunden nicht überschreiten, soweit nicht nach § 4 eine längere Normalarbeitszeit zulässig ist.“
  * § 4a Abs 3 Satz 1: „Bei durchlaufender mehrschichtiger Arbeitsweise mit Schichtwechsel kann die tägliche Normalarbeitszeit bis auf zwölf Stunden ausgedehnt werden,“
  * § 4a Abs 3 Z 1: „am Wochenende (Beginn der Nachtschicht zum Samstag bis zum Ende der Nachtschicht zum Montag), wenn dies durch Betriebsvereinbarung geregelt ist, oder“
  * § 4a Abs 3 Z 2: „wenn dies mit einem Schichtwechsel in Verbindung steht.“
  * § 4a Abs 4 Satz 1: „Der Kollektivvertrag kann zulassen, dass“
  * § 4a Abs 4 Z 1: „die Normalarbeitszeit in einzelnen Wochen bis auf 56 Stunden ausgedehnt wird;“
  * § 4a Abs 4 Z 2 Satz 1: „die tägliche Normalarbeitszeit bis auf zwölf Stunden unter der Bedingung ausgedehnt wird, dass die arbeitsmedizinische Unbedenklichkeit dieser Arbeitszeitverlängerung für die betreffenden Tätigkeiten durch einen Arbeitsmediziner festgestellt wird.“
  * § 4a Abs 4 Z 2 Satz 2: „Auf Verlangen des Betriebsrates, in Betrieben ohne Betriebsrat auf Verlangen der Mehrheit der betroffenen Arbeitnehmer, ist ein weiterer, einvernehmlich bestellter Arbeitsmediziner zu befassen.“
* **§ 4b AZG:**
  * § 4b Abs 1: „Gleitende Arbeitszeit liegt vor, wenn der Arbeitnehmer innerhalb eines vereinbarten zeitlichen Rahmens Beginn und Ende seiner täglichen Normalarbeitszeit selbst bestimmen kann.“
  * § 4b Abs 2: „Die gleitende Arbeitszeit muß durch Betriebsvereinbarung, in Betrieben, in denen kein Betriebsrat errichtet ist, durch schriftliche Vereinbarung geregelt werden (Gleitzeitvereinbarung).“
  * § 4b Abs 3 Satz 1: „Die Gleitzeitvereinbarung hat zu enthalten:“
  * § 4b Abs 3 Z 1: „die Dauer der Gleitzeitperiode,“
  * § 4b Abs 3 Z 2: „den Gleitzeitrahmen,“
  * § 4b Abs 3 Z 3: „das Höchstausmaß allfälliger Übertragungsmöglichkeiten von Zeitguthaben und Zeitschulden in die nächste Gleitzeitperiode und“
  * § 4b Abs 3 Z 4: „Dauer und Lage der fiktiven Normalarbeitszeit.“
  * § 4b Abs 4 Satz 1: „Die tägliche Normalarbeitszeit darf zehn Stunden nicht überschreiten.“
  * § 4b Abs 4 Satz 2: „Eine Verlängerung der täglichen Normalarbeitszeit auf bis zu zwölf Stunden ist zulässig, wenn die Gleitzeitvereinbarung vorsieht, dass ein Zeitguthaben ganztägig verbraucht werden kann und ein Verbrauch in Zusammenhang mit einer wöchentlichen Ruhezeit nicht ausgeschlossen ist.“
  * § 4b Abs 4 Satz 3: „Die wöchentliche Normalarbeitszeit darf innerhalb der Gleitzeitperiode die wöchentliche Normalarbeitszeit gemäß § 3 im Durchschnitt nur insoweit überschreiten, als Übertragungsmöglichkeiten von Zeitguthaben vorgesehen sind.“
  * § 4b Abs 5: „Ordnet die Arbeitgeberin bzw. der Arbeitgeber Arbeitsstunden an, die über die Normalarbeitszeit gemäß § 3 Abs. 1 hinausgehen, gelten diese als Überstunden.“
* **§ 4c AZG:**
  * § 4c Abs 1: „Für Arbeitnehmer, die auf im öffentlichen Interesse betriebenen Großbaustellen oder auf Baustellen der Wildbach- und Lawinenverbauung in Gebirgsregionen beschäftigt sind, kann der Kollektivvertrag zulassen, daß die wöchentliche Normalarbeitszeit mehr als 40 Stunden beträgt, wenn innerhalb eines Durchrechnungszeitraumes von zwei Wochen die wöchentliche Normalarbeitszeit im Durchschnitt die Normalarbeitszeit gemäß § 3 nicht überschreitet.“
  * § 4c Abs 2: „Die tägliche Normalarbeitszeit darf neun Stunden nicht überschreiten.“
* **§ 5 AZG:**
  * § 5 Abs 1 Satz 1: „Die wöchentliche Normalarbeitszeit kann bis auf 60 Stunden, die tägliche Normalarbeitszeit bis auf zwölf Stunden ausgedehnt werden, wenn“
  * § 5 Abs 1 Z 1: „der Kollektivvertrag oder die Betriebsvereinbarung dies zuläßt und“
  * § 5 Abs 1 Z 2: „darüber hinaus in die Arbeitszeit des Arbeitnehmers regelmäßig und in erheblichem Umfang Arbeitsbereitschaft fällt.“
  * § 5 Abs 2 Satz 1: „Eine Betriebsvereinbarung gemäß Abs. 1 ist nur zulässig, wenn“
  * § 5 Abs 2 Z 1: „der Kollektivvertrag die Betriebsvereinbarung dazu ermächtigt, oder“
  * § 5 Abs 2 Z 2: „für die betroffenen Arbeitnehmer kein Kollektivvertrag wirksam ist.“
  * § 5 Abs 3 Satz 1: „Das Arbeitsinspektorat kann für Betriebe, in denen kein Betriebsrat errichtet ist, eine Verlängerung der wöchentlichen Normalarbeitszeit bis auf 60 Stunden, der täglichen Normalarbeitszeit bis auf zwölf Stunden für Arbeitnehmer zulassen, wenn“
  * § 5 Abs 3 Z 1: „für die betroffenen Arbeitnehmer kein Kollektivvertrag wirksam ist und“
  * § 5 Abs 3 Z 2: „darüber hinaus in die Arbeitszeit des Arbeitnehmers regelmäßig und in erheblichem Umfang Arbeitsbereitschaft fällt.“
* **§ 5a AZG:**
  * § 5a Abs 1: „Besteht die Arbeitszeit überwiegend aus Arbeitsbereitschaft (§ 5) und bestehen für den Arbeitnehmer während der Arbeitszeit besondere Erholungsmöglichkeiten, kann der Kollektivvertrag für solche Arbeiten die Betriebsvereinbarung ermächtigen, dreimal pro Woche eine Ausdehnung der täglichen Normalarbeitszeit bis auf 24 Stunden zuzulassen, wenn durch ein arbeitsmedizinisches Gutachten festgestellt wurde, daß wegen der besonderen Arbeitsbedingungen der Arbeitnehmer im Durchschnitt nicht stärker gesundheitlich belastet wird als bei Ausübung der selben Tätigkeit im Rahmen einer Verlängerung der Normalarbeitszeit gemäß § 5.“
  * § 5a Abs 2: „Der Kollektivvertrag und die Betriebsvereinbarung haben alle Bedingungen festzulegen, unter denen die Verlängerung der täglichen Normalarbeitszeit im Einzelfall zulässig ist.“
  * § 5a Abs 3: „Innerhalb eines durch Kollektivvertrag festzusetzenden Durchrechnungszeitraumes darf die wöchentliche Normalarbeitszeit im Durchschnitt 60 Stunden, in einzelnen Wochen des Durchrechnungszeitraumes 72 Stunden nicht überschreiten.“
  * § 5a Abs 4: „§ 1a Z 2 ist anzuwenden.“
* **§ 6 AZG:**
  * § 6 Abs 1a: „Am Ende einer Gleitzeitperiode bestehende Zeitguthaben, die nach der Gleitzeitvereinbarung in die nächste Gleitzeitperiode übertragen werden können, sowie am Ende eines Durchrechnungszeitraumes bestehende Zeitguthaben, die gemäß § 4 Abs. 7 in den nächsten Durchrechnungszeitraum übertragen werden können, gelten nicht als Überstunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz: ‚AZG §4‘ 6 Treffer, ‚§4a‘ 0, ‚§4b‘ 1, ‚§4c‘ 0, ‚§5‘ 16 (10 gelesen), ‚§5a‘ 0. VwGH zu diesen
Paragraphen nicht abgefragt. Zur Frage, was eine unvollständige Gleitzeitvereinbarung bewirkt, fand die Suche nach den Worten
‚Gleitzeitvereinbarung Überstunden Pflichtangaben‘ in den Rechtssätzen (Justiz) 0 Treffer.

* **RS0116967** (`ECLI:AT:OGH0002:2002:RS0116967`): »Die Arbeitsbereitschaft muss für jeden Arbeitstag zumindest vorgesehen sein, damit
  es zur Verlängerung der Normalarbeitszeit kommen kann.«
* **RS0051351** (`ECLI:AT:OGH0002:1994:RS0051351`): »Arbeitsbereitschaft ist der Aufenthalt an einem vom Arbeitgeber bestimmten Ort mit
  der Bereitschaft zur jederzeitigen Aufnahme der Arbeitsleistung im Bedarfsfall.«
* **RS0051396** (`ECLI:AT:OGH0002:1983:RS0051396`, zu § 4a): »Eine mehrschichtige Arbeitsweise oder ein Schichtbetrieb liegen dann vor,
  wenn an einem oder mehreren Arbeitsplätzen innerhalb eines Tages verschiedene Arbeitnehmer in zeitlicher Aufeinanderfolge ihre
  Tagesarbeit ("Schicht") absolvieren, sodaß die Arbeitszeit des einen Arbeitnehmers zumindest teilweise mit der Ruhezeit des anderen
  zusammenfällt.«
* **RS0118761** (`ECLI:AT:OGH0002:2004:RS0118761`): »Bei Bestehen einer Gleitzeitvereinbarung gebührt die Entgeltfortzahlung für die
  Dauer der versäumten fiktiven Normalarbeitszeit.«
* **RS0109405** (`ECLI:AT:OGH0002:1998:RS0109405`): »Für eine zulässigerweise verlängerte Normalarbeitszeit gebührt nur der Normallohn
  (hier: Chauffeur - Verlängerung auf 55 Wochenstunden).«

## Spannungen

**Wortlautfragen.**
* § 4 Abs 6 spricht von ‚bis zu einem Jahr‘, gerechnet wird in Wochen. Bis 52 Wochen gilt Z 2, ab 54 braucht es die Bedingung des
  zweiten Satzes des Schlussteils; bei 53 Wochen ist das Ergebnis `offen`.
* § 4a Abs 4 Z 2 Satz 2 sagt nicht, was gilt, wenn der zweite Arbeitsmediziner die Unbedenklichkeit verneint.
* § 4b Abs 3 sagt nicht, was gilt, wenn eine Pflichtangabe fehlt: `offen`.
* § 4 Abs 2 Satz 1 sagt nur, dass gekürzt werden ‚kann‘, nicht, wer das darf; `ebenen` nennt dort keine Ebene.

## Befunde

* **Zwölf Stunden in der Gleitzeit brauchen den ganztägigen Verbrauch (`azg_gleitzeit_zwoelf_braucht_beides`):** Die Vereinbarung muss ihn
  vorsehen und darf den Verbrauch am Wochenende nicht ausschließen; sonst zehn Stunden.
* **Angeordnetes über acht und vierzig Stunden ist Überstunde (`azg_gleitzeit_angeordnet`).**
* **Die Viertagewoche braucht eine Vereinbarung (`azg_viertagewoche`):** Betriebsvereinbarung, ohne Betriebsrat eine schriftliche
  Vereinbarung; für Baubetriebe gilt Abs 8 nicht.
* **Ohne Voraussetzungen bleibt es bei acht und vierzig (`azg_ohne_voraussetzung_acht_vierzig`).**

**Annahmen:** Stunden in ganzen Stunden; die Woche Montag bis Sonntag. Die Kollektivvertragslage ist `KvLage`; § 1a wird einheitlich
über `kvOderBv` angewendet. Höchstwerte sind Obergrenzen der Normalarbeitszeit, nicht Zahlen, die jemand arbeiten muss. Wer mit
durch Kollektivvertrag verkürzter Normalarbeitszeit rechnet, gibt sie als vergleichbare Wochenzahl ein.

## Nicht modelliert

* Die Lage der Arbeitszeit im Einzelnen, die Änderung eines Schichtplans (RS0051196) und der Schichtplan selbst (§ 4a Abs 1 Satz 1
  ist als Pflicht ohne Rechenfolge nur zitiert).
* @nicht-modelliert p32c/abs1: Übergangsrecht zu früheren Novellen ohne Bedeutung für die §§ 4 bis 6.
* @nicht-modelliert p32c/abs2: Übergangsrecht zu früheren Novellen ohne Bedeutung für die §§ 4 bis 6.
* @nicht-modelliert p32c/abs3: Übergangsrecht zu früheren Novellen ohne Bedeutung für die §§ 4 bis 6.
* @nicht-modelliert p32c/abs4: Übergangsrecht zu früheren Novellen ohne Bedeutung für die §§ 4 bis 6.
* @nicht-modelliert p32c/abs5: Übergangsrecht zu früheren Novellen ohne Bedeutung für die §§ 4 bis 6.
* @nicht-modelliert p32c/abs6: Übergangsrecht zu früheren Novellen ohne Bedeutung für die §§ 4 bis 6.
* @nicht-modelliert p32c/abs7: Übergangsrecht zu früheren Novellen ohne Bedeutung für die §§ 4 bis 6.
* @nicht-modelliert p32c/abs9: Übergangsrecht zu früheren Novellen ohne Bedeutung für die §§ 4 bis 6.
* @nicht-modelliert p4a/abs1/satz1: Pflicht zum Schichtplan ohne Rechenregel.
* @nicht-modelliert p4/abs7: Ermächtigung an den Kollektivvertrag zur mehrmaligen Übertragung; die Mehrmaligkeit und die Zeitschulden
  haben keine Rechenfolge, ob ein Guthaben übertragbar ist, wird eingegeben (`guthabenKeineUeberstunde`).
* @nicht-modelliert p5a/abs2: Die Pflicht von Kollektivvertrag und Betriebsvereinbarung, alle Bedingungen festzulegen, ist als
  Voraussetzung `alleBedingungenFestgelegt` geführt; ihr Inhalt wird nicht nachgeprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 4a, 4b, 4c, 5, 5a, 6 Abs 1a AZG, OGH RS0116967, RS0051396 | `azg_gleitzeit_zwoelf_braucht_beides`, `azg_gleitzeit_angeordnet`, `azg_viertagewoche`, `azg_ohne_voraussetzung_acht_vierzig`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Normalarbeitszeit4

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Geltungsbereich1 (KvLage kvOderBv Regelungsebene reformTag)

/-- Höchstwerte der Normalarbeitszeit: je Tag und je Woche in Stunden; `none` bei der Woche heißt: Die Bestimmung nennt keine
    Wochengrenze. -/
structure Grenze where
  taeglich : Nat
  woechentlich : Option Nat
  deriving DecidableEq, Repr

/-- Ab diesem Tag gelten §§ 1a, 4, 4a Abs 2 und 4 und 5a Abs 4 in der Fassung BGBl. I Nr. 61/2007 (§ 34 Abs 21). -/
def reform2008 : Datum := ⟨2008, 1, 1⟩

/-- § 3 Abs 1: acht Stunden täglich, vierzig wöchentlich. -/
def regel : Grenze := ⟨8, some 40⟩

/-- Die Modelle der §§ 4 bis 5a mit ihren Voraussetzungen. -/
inductive Modell where
  /-- § 3 Abs 1. -/
  | standard
  /-- § 4 Abs 1: Kollektivvertrag (auch nach § 1a). -/
  | kvZehn (kv : KvLage)
  /-- § 4 Abs 2 Satz 1: regelmäßige Kürzung einzelner Tage zugunsten einer längeren Freizeit, die mit der Wochenruhe oder einer Ruhezeit
      zusammenhängt. -/
  | freizeitVerteilung (regelmaessig : Wertung) (haengtMitRuhezeitZusammen : Bool)
  /-- § 4 Abs 2 Satz 2: andere Verteilung durch Betriebsvereinbarung, ohne Betriebsrat durch das Arbeitsinspektorat, soweit die Art des
      Betriebs sie erfordert. -/
  | artDesBetriebes (zugelassen erfordert : Bool)
  /-- § 4 Abs 3 und 9: Einarbeiten von Werktagen rund um Feiertage; `laengereFreizeit`: Der Ausfall soll eine längere
      zusammenhängende Freizeit ermöglichen. -/
  | einarbeiten (wochen : Nat) (kv : KvLage) (feiertagsausfall bau : Bool) (laengereFreizeit : Wertung)
  /-- § 4 Abs 4: Verkaufsstellen und Handel; `zehn`: Zulassung von zehn Stunden durch Kollektivvertrag (§ 4 Abs 1). -/
  | handel (wochen : Nat) (kvVerlaengert zehn : KvLage)
  /-- § 4 Abs 6: Durchrechnung für Arbeitnehmer, die nicht unter Abs 4 fallen; `zehn` wie bei `handel`. -/
  | durchrechnung (wochen : Nat) (kv zehn : KvLage) (ausgleichInWochenbloecken faelltUnterAbs4 : Bool)
  /-- § 4 Abs 8 und 9: Viertagewoche. -/
  | viertage (betriebsrat betriebsvereinbarung schriftlich : Bool) (aufVierTage : Wertung) (bau : Bool)
  /-- § 4c: Dekadenarbeit auf Großbaustellen oder bei der Wildbach- und Lawinenverbauung. -/
  | dekade (kv : KvLage) (baustelleErfasst : Bool)
  /-- § 5 Abs 1 und 2: Arbeitsbereitschaft. -/
  | arbeitsbereitschaft (kvLaesstZu bvLaesstZu kvErmaechtigtBv keinKvWirksam : Bool) (regelmaessigErheblich : Wertung)
  /-- § 5 Abs 3: Zulassung durch das Arbeitsinspektorat in Betrieben ohne Betriebsrat. -/
  | arbeitsbereitschaftAmt (zugelassen betriebsrat keinKvWirksam : Bool) (regelmaessigErheblich nachtarbeitnehmer : Wertung)
  /-- § 5a: besondere Erholungsmöglichkeiten. -/
  | erholung (ueberwiegendBereitschaft erholungsmoeglichkeiten : Wertung) (kvErmaechtigtBv keineKvFaehigeKoerperschaft bvLaesstZu gutachten alleBedingungenFestgelegt : Bool)
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Tagesgrenze beim Einarbeiten: bis 13 Wochen zehn Stunden, länger (nur durch Kollektivvertrag) neun, bei Baubetrieben
    zehn (§ 4 Abs 9).
    @key p4/abs3/satz1
    @key p4/abs3/satz2
    @key p4/abs3/satz3
    @key p4/abs3/z1
    @key p4/abs3/z2
    @key p4/abs3/s1
    @key p4/abs9 -/
def einarbeitenTag (wochen : Nat) (kv : KvLage) (bau : Bool) : Option Nat :=
  if wochen ≤ 13 then some 10
  else if kvOderBv kv then some (if bau then 10 else 9) else none

/-- § 4 Abs 6 Z 1 und 2: Wochengrenze bei Durchrechnung: bis acht Wochen 50, länger 48 Stunden.
    @key p4/abs6/z1
    @key p4/abs6/z2 -/
def durchrechnungWoche (wochen : Nat) : Nat := if wochen ≤ 8 then 50 else 48

/-- § 4 Abs 6: Ist der Durchrechnungszeitraum zulässig? Bis 52 Wochen mit Kollektivvertrag; darüber nur unter der Bedingung des
    Zeitausgleichs in mehrwöchigen zusammenhängenden Zeiträumen; 53 Wochen bleiben offen.
    @key p4/abs6/satz1
    @key p4/abs6/s1/satz2 -/
def durchrechnungZeitraum (wochen : Nat) (kv : KvLage) (ausgleichInWochenbloecken : Bool) : Wertung :=
  .und (.ofBool (kvOderBv kv && decide (0 < wochen)))
    (if wochen ≤ 52 then .ja else if wochen = 53 then .offen else .ofBool ausgleichInWochenbloecken)

/-- § 4 Abs 1 Satz 2: Verlängerungen über Abs 1 hinaus bleiben unberührt: Von zwei Tagesgrenzen gilt die höhere.
    @key p4/abs1/satz2 -/
def mitWeiterer (kvGrenze weitere : Nat) : Nat := max kvGrenze weitere

/-- § 4 Abs 1 Satz 1 mit Satz 2: Die höhere von zwei Tagesgrenzen (`mitWeiterer`): Lässt der Kollektivvertrag zehn Stunden zu,
    gelten zehn statt neun. -/
def tagesgrenzeMitKv (zehn : KvLage) : Nat := if kvOderBv zehn then mitWeiterer 10 9 else 9

/-- Die höchste Normalarbeitszeit je Modell am Tag `tag`. Fehlt eine Voraussetzung, bleibt es bei `regel`; ist sie offen, oder liegt der
    Tag vor dem 1. Jänner 2008, ist das Ergebnis `none`. Beim Handel ist ein Zeitraum unter vier Wochen nicht erfasst (`none`).
    § 12a Abs 7: § 5 Abs 3 gilt nicht für Nachtarbeitnehmer.
    @key p4/abs1/satz1
    @key p4/abs2/satz1
    @key p4/abs2/satz2
    @key p4/abs2/satz3
    @key p4/abs4/satz1
    @key p4/abs4/satz2
    @key p4/abs4/satz3
    @key p4/abs6/s1/satz3
    @key p4/abs8/satz1
    @key p4/abs8/satz2
    @key p4c/abs1
    @key p4c/abs2
    @key p5/abs1/satz1
    @key p5/abs1/z1
    @key p5/abs1/z2
    @key p5/abs2/satz1
    @key p5/abs2/z1
    @key p5/abs2/z2
    @key p5/abs3/satz1
    @key p5/abs3/z1
    @key p5/abs3/z2
    @key p5a/abs1
    @key p5a/abs3
    @key p5a/abs4 -/
def hoechstNormal (tag : Datum) : Modell → Option Grenze
  | m => if Datum.lt tag reform2008 then none else match m with
  | .standard => some regel
  | .kvZehn kv => some (if kvOderBv kv then ⟨10, some 40⟩ else regel)
  | .freizeitVerteilung r z =>
    if z then match r with
      | .ja => some ⟨9, some 40⟩
      | .nein => some regel
      | .offen => none
    else some regel
  | .artDesBetriebes zu erf => some (if zu && erf then ⟨9, some 40⟩ else regel)
  | .einarbeiten w kv aus bau zweck =>
    if aus then match zweck with
      | .ja => some (match einarbeitenTag w kv bau with | some t => ⟨t, none⟩ | none => regel)
      | .nein => some regel
      | .offen => none
    else some regel
  | .handel w kv zehn =>
    if w < 4 then none else some (if w ≤ 4 || kvOderBv kv then ⟨tagesgrenzeMitKv zehn, some 44⟩ else regel)
  | .durchrechnung w kv zehn block abs4 =>
    if abs4 then some regel else match durchrechnungZeitraum w kv block with
    | .ja => some ⟨tagesgrenzeMitKv zehn, some (durchrechnungWoche w)⟩
    | .nein => some regel
    | .offen => none
  | .viertage br bv schr vier bau =>
    if bau || !(if br then bv else schr) then some regel
    else match vier with
      | .ja => some ⟨10, some 40⟩
      | .nein => some regel
      | .offen => none
  | .dekade kv erfasst => some (if kvOderBv kv && erfasst then ⟨9, none⟩ else regel)
  | .arbeitsbereitschaft kvZu bvZu erm kein bereit =>
    if kvZu || (bvZu && (erm || kein)) then match bereit with
      | .ja => some ⟨12, some 60⟩
      | .nein => some regel
      | .offen => none
    else some regel
  | .arbeitsbereitschaftAmt zu br kein bereit nacht =>
    if zu && !br && kein then match Wertung.und bereit (Nachtarbeit12a.paragraf5Abs3Anwendbar nacht) with
      | .ja => some ⟨12, some 60⟩
      | .nein => some regel
      | .offen => none
    else some regel
  | .erholung ub em erm kein bvZu gut alle =>
    if bvZu && (erm || kein) && gut && alle then match Wertung.und ub em with
      | .ja => some ⟨24, some 72⟩
      | .nein => some regel
      | .offen => none
    else some regel

/-- Welche Ebenen die Verlängerung zulassen oder vereinbaren können. `[]`: Die Bestimmung nennt keine (§ 4 Abs 2 Satz 1).
    § 4 Abs 4 Satz 1 erlaubt vier Wochen unmittelbar; nur die Verlängerung des Zeitraums braucht den Kollektivvertrag. -/
def ebenen : Modell → List Regelungsebene
  | .standard => [.gesetz]
  | .freizeitVerteilung .. => []
  | .handel w .. => if w ≤ 4 then [.gesetz] else [.kollektivvertrag, .betriebsvereinbarung]
  | .kvZehn _ | .durchrechnung .. | .dekade .. => [.kollektivvertrag, .betriebsvereinbarung]
  | .einarbeiten w .. => if w ≤ 13 then [.gesetz] else [.kollektivvertrag, .betriebsvereinbarung]
  | .artDesBetriebes .. => [.betriebsvereinbarung, .arbeitsinspektorat]
  | .viertage br .. => if br then [.betriebsvereinbarung] else [.einzelvereinbarung]
  | .arbeitsbereitschaft .. => [.kollektivvertrag, .betriebsvereinbarung]
  | .arbeitsbereitschaftAmt .. => [.arbeitsinspektorat]
  | .erholung .. => [.kollektivvertrag, .betriebsvereinbarung]

/-! ## Durchschnitte über Wochenlisten -/

/-- Summe der Wochenstunden. -/
def summe (w : List Nat) : Nat := w.foldl (· + ·) 0

/-- Halten die Wochen jede Höchstzahl und im Durchschnitt `naz` Stunden ein? -/
def durchschnittOk (hoechst naz : Nat) (wochen : List Nat) : Bool :=
  wochen.all (fun w => decide (w ≤ hoechst)) && decide (summe wochen ≤ naz * wochen.length)

/-- § 4 Abs 4: Handel: jede Woche höchstens 44 Stunden, im Durchschnitt höchstens die Normalarbeitszeit `naz` (40 oder die des
    Kollektivvertrags). -/
def handelOk (naz : Nat) (wochen : List Nat) : Bool := durchschnittOk 44 naz wochen

/-- § 4 Abs 6: Durchrechnung: jede Woche höchstens `durchrechnungWoche`, im Schnitt höchstens `naz`.
    @key p4/abs6/s1/satz1 -/
def durchrechnungOk (naz : Nat) (wochen : List Nat) : Bool := durchschnittOk (durchrechnungWoche wochen.length) naz wochen

/-- § 4a Abs 1: Schichtarbeit: im Durchschnitt des Schichtturnusses oder des Durchrechnungszeitraums höchstens `naz`.
    @key p4a/abs1/satz2
    @key p4a/abs1/z1
    @key p4a/abs1/z2
    @key p4a/abs1/s1 -/
def schichtDurchschnittOk (naz : Nat) (wochen : List Nat) : Bool := decide (summe wochen ≤ naz * wochen.length)

/-- § 4c Abs 1: Dekade: zwei Wochen mit durchschnittlich höchstens 40 Stunden. -/
def dekadeOk (woche1 woche2 : Nat) : Bool := decide (woche1 + woche2 ≤ 80)

/-- § 5a Abs 3: Jede Woche höchstens 72, im Schnitt höchstens 60 Stunden; die Ausdehnung bis 24 Stunden höchstens dreimal je Woche
    (Abs 1). -/
def erholungOk (verlaengerteTageJeWoche : List Nat) (wochen : List Nat) : Bool :=
  verlaengerteTageJeWoche.all (fun d => decide (d ≤ 3)) && durchschnittOk 72 60 wochen

/-! ## § 4 Abs 5 und 7: Zeitausgleich und Übertragung -/

/-- § 4 Abs 5 Satz 2: Zeitausgleich in Stunden je Teil: ein Stück, oder bei mehr als vier Stunden zwei Teile, einer davon mindestens vier.
    @key p4/abs5/satz1
    @key p4/abs5/satz2 -/
def zeitausgleichTeilungOk (teile : List Nat) : Bool :=
  match teile with
  | [_] => true
  | [a, b] => decide (4 < a + b) && (decide (4 ≤ a) || decide (4 ≤ b))
  | _ => false

/-- § 6 Abs 1a: Wie viele Stunden eines Zeitguthabens am Ende des Zeitraums gelten nicht als Überstunden? Die übertragbaren (bei
    Gleitzeit nach der Vereinbarung, bei § 4 Abs 4 und 6, wenn der Kollektivvertrag es zulässt, § 4 Abs 7). Über den Rest sagt der
    Absatz nichts. Vor dem 1. September 2018 `none`.
    @key p6/abs1a -/
def guthabenKeineUeberstunde (tag : Datum) (guthaben uebertragbar : Nat) : Option Nat :=
  if Datum.lt tag reformTag then none else some (min guthaben uebertragbar)

/-! ## § 4a: tägliche Normalarbeitszeit bei Schichtarbeit -/

/-- § 4a Abs 2 bis 4: höchste tägliche Normalarbeitszeit bei Schichtarbeit. `nachParagraph4` ist eine nach § 4 zulässige längere Zeit
    (Abs 2); Wochenende und Schichtwechsel geben zwölf Stunden bei durchlaufender mehrschichtiger Arbeitsweise (Abs 3); der
    Kollektivvertrag mit arbeitsmedizinisch festgestellter Unbedenklichkeit ebenso (Abs 4 Z 2).
    @key p4a/abs2
    @key p4a/abs3/satz1
    @key p4a/abs3/z1
    @key p4a/abs3/z2
    @key p4a/abs4/satz1
    @key p4a/abs4/z2/satz1 -/
def schichtTag (tag : Datum) (nachParagraph4 : Nat) (durchlaufend wochenendeMitBv schichtwechsel : Bool) (kv : KvLage)
    (unbedenklich : Bool) : Option Nat :=
  if Datum.lt tag reform2008 then none
  else some (if (durchlaufend && (wochenendeMitBv || schichtwechsel)) || (kvOderBv kv && unbedenklich) then 12
    else max 9 nachParagraph4)

/-- § 4a Abs 4 Z 1: In einzelnen Wochen bis 56 Stunden, wenn der Kollektivvertrag es zulässt. Ohne ihn gibt es aus dieser Ziffer keine
    Wochengrenze (`none`): Abs 1 begrenzt nur den Durchschnitt (`schichtDurchschnittOk`). Vor dem 1. Jänner 2008 ebenfalls `none`.
    @key p4a/abs4/z1 -/
def schichtWochenHoechst (tag : Datum) (kv : KvLage) : Option Nat :=
  if Datum.lt tag reform2008 then none else if kvOderBv kv then some 56 else none

/-- § 4a Abs 4 Z 2 Satz 2: Ein zweiter, einvernehmlich bestellter Arbeitsmediziner ist auf Verlangen des Betriebsrats, ohne Betriebsrat
    auf Verlangen der Mehrheit der Betroffenen zu befassen (`verlangende` von `betroffene`). Vor dem 1. Jänner 2008 `none`.
    @key p4a/abs4/z2/satz2 -/
def zweiterArzt (tag : Datum) (betriebsrat brVerlangt : Bool) (verlangende betroffene : Nat) : Option Bool :=
  if Datum.lt tag reform2008 then none
  else some (if betriebsrat then brVerlangt else decide (betroffene < 2 * verlangende))

/-! ## § 4b: Gleitende Arbeitszeit -/

/-- § 4b Abs 3: die vier Pflichtangaben. -/
structure Gleitzeitvereinbarung where
  dauerDerPeriode : Bool
  rahmen : Bool
  uebertragungHoechstausmass : Bool
  fiktiveNormalarbeitszeit : Bool
  deriving DecidableEq, Repr

/-- § 4b Abs 3: Sind alle vier Pflichtangaben da?
    @key p4b/abs3/satz1
    @key p4b/abs3/z1
    @key p4b/abs3/z2
    @key p4b/abs3/z3
    @key p4b/abs3/z4 -/
def Gleitzeitvereinbarung.vollstaendig (v : Gleitzeitvereinbarung) : Bool :=
  v.dauerDerPeriode && v.rahmen && v.uebertragungHoechstausmass && v.fiktiveNormalarbeitszeit

/-- § 4b Abs 1 bis 3: Liegt gleitende Arbeitszeit vor? Selbstbestimmung von Beginn und Ende im Rahmen; Regelung durch
    Betriebsvereinbarung, ohne Betriebsrat schriftlich. Fehlt nur eine Pflichtangabe, ist es `offen`.
    @key p4b/abs1
    @key p4b/abs2 -/
def gleitzeitLiegtVor (selbstBestimmt betriebsrat betriebsvereinbarung schriftlich : Bool) (v : Gleitzeitvereinbarung) : Wertung :=
  if selbstBestimmt && (if betriebsrat then betriebsvereinbarung else schriftlich) then
    (if v.vollstaendig then .ja else .offen)
  else .nein

/-- § 4b Abs 4 Satz 1 und 2 (ab 1. September 2018): höchste tägliche Normalarbeitszeit in der Gleitzeit; vor dem Reformtag keine
    Antwort. `aeltereBegrenztZehn`: Eine ältere Gleitzeitvereinbarung oder günstigere Regelung hält die Grenze bei zehn Stunden
    (§ 32c Abs 10); ist das offen und das neue Recht erlaubte zwölf, ist das Ergebnis `none`.
    @key p4b/abs4/satz1
    @key p4b/abs4/satz2
    @key p32c/abs10/satz1
    @key p32c/abs10/satz2 -/
def gleitzeitTag (tag : Datum) (ganztaegigVerbrauch amWochenendeNichtAusgeschlossen : Bool) (aeltereBegrenztZehn : Wertung) :
    Option Nat :=
  if Datum.lt tag reformTag then none
  else if ganztaegigVerbrauch && amWochenendeNichtAusgeschlossen then
    (match aeltereBegrenztZehn with | .ja => some 10 | .nein => some 12 | .offen => none)
  else some 10

/-- § 4b Abs 4 Satz 3: Die Wochenarbeitszeit darf in der Gleitzeitperiode im Schnitt 40 Stunden nur insoweit überschreiten, als
    Übertragungsmöglichkeiten vorgesehen sind (`uebertragStunden` je Periode). Vor dem 1. September 2018 `none`.
    @key p4b/abs4/satz3 -/
def gleitzeitSchnittOk (tag : Datum) (wochen : List Nat) (uebertragStunden : Nat) : Option Bool :=
  if Datum.lt tag reformTag then none else some (decide (summe wochen ≤ 40 * wochen.length + uebertragStunden))

/-- § 4b Abs 5: Angeordnete Stunden über acht am Tag oder vierzig in der Woche sind Überstunden (ab 1. September 2018); `woche` sind die
    Tage mit den angeordneten Zeiten.
    @key p4b/abs5 -/
def gleitzeitUeberstunden (tag : Datum) (angeordnet : Arbeitszeit.Woche) : Option Nat :=
  if Datum.lt tag reformTag then none else some (Arbeitszeit.ueberstunden 8 40 angeordnet)

/-! ## Sätze -/

/-- Befund (§ 4b Abs 4): Zwölf Stunden verlangen beide Bedingungen und keine ältere Begrenzung; vor dem 1. September 2018 keine
    Antwort. -/
theorem azg_gleitzeit_zwoelf_braucht_beides :
    gleitzeitTag ⟨2026, 1, 1⟩ true true .nein = some 12 ∧ gleitzeitTag ⟨2026, 1, 1⟩ true false .nein = some 10 ∧
    gleitzeitTag ⟨2026, 1, 1⟩ false true .nein = some 10 ∧ gleitzeitTag ⟨2018, 9, 1⟩ false false .nein = some 10 ∧
    gleitzeitTag ⟨2018, 8, 31⟩ true true .nein = none ∧ gleitzeitTag ⟨2026, 1, 1⟩ true true .ja = some 10 ∧
    gleitzeitTag ⟨2026, 1, 1⟩ true true .offen = none ∧ gleitzeitTag ⟨2026, 1, 1⟩ false true .offen = some 10 := by
  decide

/-- Befund (§ 4b Abs 5): Angeordnete Stunden über acht am Tag oder 40 in der Woche sind Überstunden. -/
theorem azg_gleitzeit_angeordnet :
    gleitzeitUeberstunden ⟨2026, 1, 1⟩ [10, 8, 8, 8, 8, 0, 0] = some 2 ∧
    gleitzeitUeberstunden ⟨2026, 1, 1⟩ [8, 8, 8, 8, 8, 5, 0] = some 5 ∧
    gleitzeitUeberstunden ⟨2026, 1, 1⟩ [8, 8, 8, 8, 8, 0, 0] = some 0 ∧
    gleitzeitUeberstunden ⟨2017, 1, 1⟩ [12, 0, 0, 0, 0, 0, 0] = none := by
  decide

/-- Befund (§ 4 Abs 8, 9): Mit Betriebsrat braucht die Viertagewoche die Betriebsvereinbarung, ohne ihn die schriftliche Vereinbarung;
    für Baubetriebe gibt es sie nicht. -/
theorem azg_viertagewoche :
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage false false true .ja false) = some ⟨10, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage false true false .ja false) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage true true false .ja false) = some ⟨10, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage true false true .ja false) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage false false true .ja true) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage false false true .nein false) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.viertage false false true .offen false) = none ∧
    ebenen (.viertage false false true .ja false) = [.einzelvereinbarung] := by
  decide

/-- Befund: Ohne die Voraussetzungen bleibt es bei acht Stunden am Tag und vierzig in der Woche. -/
theorem azg_ohne_voraussetzung_acht_vierzig :
    hoechstNormal ⟨2026, 1, 1⟩ (.kvZehn ⟨false, true, false, false⟩) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.freizeitVerteilung .ja false) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.artDesBetriebes true false) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.einarbeiten 14 ⟨false, false, false, false⟩ true false .ja) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.einarbeiten 13 ⟨false, false, false, false⟩ false false .ja) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.einarbeiten 13 ⟨true, false, false, false⟩ true false .nein) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.einarbeiten 13 ⟨true, false, false, false⟩ true false .offen) = none ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.handel 5 ⟨false, false, false, false⟩ ⟨true, false, false, false⟩) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.durchrechnung 8 ⟨true, false, false, false⟩ ⟨true, false, false, false⟩ false true) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.dekade ⟨true, false, false, false⟩ false) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaft false true false false .ja) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaftAmt true true true .ja .nein) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.erholung .ja .ja false false true true true) = some regel := by
  decide

/-- Befund (§ 12a Abs 7): Für Nachtarbeitnehmer gibt es die Verlängerung durch das Arbeitsinspektorat nach § 5 Abs 3 nicht. -/
theorem azg_amt_nachtarbeit :
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaftAmt true false true .ja .nein) = some ⟨12, some 60⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaftAmt true false true .ja .ja) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaftAmt true false true .ja .offen) = none ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaftAmt true false true .nein .offen) = some regel := by
  decide

/-- Befund (§ 4 Abs 1): Lässt der Kollektivvertrag zehn Stunden zu, gelten sie auch im Handel und bei Durchrechnung. -/
theorem azg_kv_zehn_bei_handel_und_durchrechnung :
    hoechstNormal ⟨2026, 1, 1⟩ (.handel 4 ⟨false, false, false, false⟩ ⟨true, false, false, false⟩) = some ⟨10, some 44⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.durchrechnung 8 ⟨true, false, false, false⟩ ⟨true, false, false, false⟩ false false) = some ⟨10, some 50⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.handel 3 ⟨true, false, false, false⟩ ⟨true, false, false, false⟩) = none := by
  decide

/-- Stichtag: Vor dem 1. Jänner 2008 antwortet die Tabelle nicht. -/
theorem azg_normalzeit_stichtag :
    hoechstNormal ⟨2007, 12, 31⟩ .standard = none ∧ hoechstNormal ⟨2008, 1, 1⟩ .standard = some regel ∧
    schichtTag ⟨2007, 12, 31⟩ 9 true true true ⟨false, false, false, false⟩ false = none ∧ schichtTag ⟨2008, 1, 1⟩ 9 true true true ⟨false, false, false, false⟩ false = some 12 ∧
    schichtWochenHoechst ⟨2007, 12, 31⟩ ⟨true, false, false, false⟩ = none ∧ schichtWochenHoechst ⟨2008, 1, 1⟩ ⟨true, false, false, false⟩ = some 56 ∧
    zweiterArzt ⟨2007, 12, 31⟩ true true 0 0 = none ∧ zweiterArzt ⟨2008, 1, 1⟩ true true 0 0 = some true := by
  decide

/-- Beispiele zur Tabelle der §§ 4 bis 5a, je Modell die zulässigen Höchstwerte. -/
theorem azg_tabelle_beispiele :
    hoechstNormal ⟨2026, 1, 1⟩ (.kvZehn ⟨true, false, false, false⟩) = some ⟨10, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.freizeitVerteilung .ja true) = some ⟨9, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.artDesBetriebes true true) = some ⟨9, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.einarbeiten 13 ⟨false, false, false, false⟩ true false .ja) = some ⟨10, none⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.einarbeiten 14 ⟨true, false, false, false⟩ true false .ja) = some ⟨9, none⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.einarbeiten 14 ⟨true, false, false, false⟩ true true .ja) = some ⟨10, none⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.handel 4 ⟨false, false, false, false⟩ ⟨false, false, false, false⟩) = some ⟨9, some 44⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.durchrechnung 8 ⟨true, false, false, false⟩ ⟨false, false, false, false⟩ false false) = some ⟨9, some 50⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.durchrechnung 9 ⟨true, false, false, false⟩ ⟨false, false, false, false⟩ false false) = some ⟨9, some 48⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.durchrechnung 52 ⟨true, false, false, false⟩ ⟨false, false, false, false⟩ false false) = some ⟨9, some 48⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.durchrechnung 53 ⟨true, false, false, false⟩ ⟨false, false, false, false⟩ true false) = none ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.durchrechnung 54 ⟨true, false, false, false⟩ ⟨false, false, false, false⟩ false false) = some regel ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.durchrechnung 54 ⟨true, false, false, false⟩ ⟨false, false, false, false⟩ true false) = some ⟨9, some 48⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.dekade ⟨true, false, false, false⟩ true) = some ⟨9, none⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaft false true true false .ja) = some ⟨12, some 60⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaft false true false true .ja) = some ⟨12, some 60⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.erholung .ja .ja true false true true true) = some ⟨24, some 72⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.erholung .ja .offen true false true true true) = none := by
  decide

/-- Beispiele zu den Durchschnitten, beidseitig an der Grenze. -/
theorem azg_durchschnitt_beispiele :
    handelOk 40 [44, 36, 44, 36] = true ∧ handelOk 40 [44, 37, 44, 36] = false ∧ handelOk 40 [45, 35, 40, 40] = false ∧
    durchrechnungOk 40 [50, 30, 50, 30, 50, 30, 50, 30] = true ∧ durchrechnungOk 40 [51, 29, 40, 40, 40, 40, 40, 40] = false ∧
    durchrechnungOk 40 [50, 30, 50, 30, 50, 30, 50, 30, 40] = false ∧ durchrechnungOk 40 [48, 32, 48, 32, 48, 32, 48, 32, 40] = true ∧
    schichtDurchschnittOk 40 [56, 24] = true ∧ schichtDurchschnittOk 40 [56, 25] = false ∧
    dekadeOk 50 30 = true ∧ dekadeOk 50 31 = false ∧
    erholungOk [3, 3] [72, 48] = true ∧ erholungOk [4, 0] [60, 60] = false ∧ erholungOk [0, 0] [73, 47] = false ∧
    erholungOk [3, 3] [72, 49] = false ∧
    zeitausgleichTeilungOk [8] = true ∧ zeitausgleichTeilungOk [4, 1] = true ∧ zeitausgleichTeilungOk [2, 2] = false ∧
    zeitausgleichTeilungOk [3, 3] = false ∧ zeitausgleichTeilungOk [1, 4] = true ∧ zeitausgleichTeilungOk [2, 2, 2] = false ∧
    zeitausgleichTeilungOk [] = false ∧
    guthabenKeineUeberstunde ⟨2026, 1, 1⟩ 10 10 = some 10 ∧ guthabenKeineUeberstunde ⟨2026, 1, 1⟩ 10 6 = some 6 ∧
    guthabenKeineUeberstunde ⟨2026, 1, 1⟩ 6 10 = some 6 ∧ guthabenKeineUeberstunde ⟨2018, 8, 31⟩ 10 6 = none ∧
    guthabenKeineUeberstunde ⟨2018, 9, 1⟩ 10 6 = some 6 ∧
    mitWeiterer 10 12 = 12 ∧ mitWeiterer 10 9 = 10 := by
  decide

/-- Beispiele zu § 4a: neun Stunden in der Schicht, zwölf am Wochenende (mit Betriebsvereinbarung) oder beim Schichtwechsel der
    durchlaufenden Schichtarbeit, oder mit Kollektivvertrag und ärztlicher Unbedenklichkeit; 56 Stunden nur mit Kollektivvertrag. -/
theorem azg_schicht_beispiele :
    schichtTag ⟨2026, 1, 1⟩ 9 false true true ⟨false, false, false, false⟩ true = some 9 ∧
    schichtTag ⟨2026, 1, 1⟩ 9 true true false ⟨false, false, false, false⟩ false = some 12 ∧
    schichtTag ⟨2026, 1, 1⟩ 9 true false true ⟨false, false, false, false⟩ false = some 12 ∧
    schichtTag ⟨2026, 1, 1⟩ 9 true false false ⟨false, false, false, false⟩ false = some 9 ∧
    schichtTag ⟨2026, 1, 1⟩ 9 false false false ⟨true, false, false, false⟩ true = some 12 ∧
    schichtTag ⟨2026, 1, 1⟩ 9 false false false ⟨true, false, false, false⟩ false = some 9 ∧
    schichtTag ⟨2026, 1, 1⟩ 10 false false false ⟨false, false, false, false⟩ false = some 10 ∧
    schichtWochenHoechst ⟨2026, 1, 1⟩ ⟨true, false, false, false⟩ = some 56 ∧ schichtWochenHoechst ⟨2026, 1, 1⟩ ⟨false, false, false, false⟩ = none ∧
    zweiterArzt ⟨2026, 1, 1⟩ true true 0 10 = some true ∧ zweiterArzt ⟨2026, 1, 1⟩ true false 10 10 = some false ∧
    zweiterArzt ⟨2026, 1, 1⟩ false false 6 10 = some true ∧ zweiterArzt ⟨2026, 1, 1⟩ false true 5 10 = some false := by
  decide

/-- Beispiele zu § 4b Abs 1 bis 3 und 4 Satz 3. -/
theorem azg_gleitzeit_beispiele :
    gleitzeitLiegtVor true false false true ⟨true, true, true, true⟩ = .ja ∧
    gleitzeitLiegtVor true true false true ⟨true, true, true, true⟩ = .nein ∧
    gleitzeitLiegtVor true true true false ⟨true, true, true, true⟩ = .ja ∧
    gleitzeitLiegtVor false false false true ⟨true, true, true, true⟩ = .nein ∧
    gleitzeitLiegtVor true false false true ⟨false, true, true, true⟩ = .offen ∧
    gleitzeitLiegtVor true false false true ⟨true, false, true, true⟩ = .offen ∧
    gleitzeitLiegtVor true false false true ⟨true, true, false, true⟩ = .offen ∧
    gleitzeitLiegtVor true false false true ⟨true, true, true, false⟩ = .offen ∧
    gleitzeitSchnittOk ⟨2026, 1, 1⟩ [50, 40, 40, 40] 10 = some true ∧ gleitzeitSchnittOk ⟨2026, 1, 1⟩ [50, 41, 40, 40] 10 = some false ∧
    gleitzeitSchnittOk ⟨2026, 1, 1⟩ [40, 40, 40, 40] 0 = some true ∧ gleitzeitSchnittOk ⟨2026, 1, 1⟩ [40, 40, 40, 41] 0 = some false ∧
    gleitzeitSchnittOk ⟨2018, 8, 31⟩ [40] 0 = none ∧
    gleitzeitSchnittOk ⟨2018, 9, 1⟩ [40] 0 = some true := by
  decide

/-- § 3 Abs 1 ist die Regel; wo ein Modell an einem `nein` scheitert, bleibt es bei acht und vierzig Stunden. -/
theorem azg_regel_bleibt :
    regel = ⟨8, some 40⟩ ∧ hoechstNormal ⟨2026, 1, 1⟩ .standard = some ⟨8, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.freizeitVerteilung .nein true) = some ⟨8, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.durchrechnung 8 ⟨false, false, false, false⟩ ⟨false, false, false, false⟩ false false) = some ⟨8, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaft true false false false .nein) = some ⟨8, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.arbeitsbereitschaftAmt true false true .nein .nein) = some ⟨8, some 40⟩ ∧
    hoechstNormal ⟨2026, 1, 1⟩ (.erholung .ja .nein true false true true true) = some ⟨8, some 40⟩ ∧
    durchrechnungZeitraum 1 ⟨true, false, false, false⟩ false = .ja ∧ durchrechnungZeitraum 0 ⟨true, false, false, false⟩ false = .nein ∧
    durchrechnungZeitraum 8 ⟨false, false, false, false⟩ false = .nein := by
  decide

/-- Welche Ebene je Modell entscheidet. -/
theorem azg_ebenen_beispiele :
    ebenen (.kvZehn ⟨true, false, false, false⟩) = [.kollektivvertrag, .betriebsvereinbarung] ∧
    ebenen (.freizeitVerteilung .ja true) = [] ∧
    ebenen (.handel 4 ⟨false, false, false, false⟩ ⟨false, false, false, false⟩) = [.gesetz] ∧ ebenen (.handel 5 ⟨true, false, false, false⟩ ⟨false, false, false, false⟩) = [.kollektivvertrag, .betriebsvereinbarung] ∧
    ebenen (.einarbeiten 13 ⟨true, false, false, false⟩ true false .ja) = [.gesetz] ∧
    ebenen (.einarbeiten 14 ⟨true, false, false, false⟩ true false .ja) = [.kollektivvertrag, .betriebsvereinbarung] ∧
    ebenen (.artDesBetriebes true true) = [.betriebsvereinbarung, .arbeitsinspektorat] ∧
    ebenen (.arbeitsbereitschaft true false false false .ja) = [.kollektivvertrag, .betriebsvereinbarung] ∧
    ebenen (.erholung .ja .ja true false true true true) = [.kollektivvertrag, .betriebsvereinbarung] := by
  decide

/-- Grenzen: vier Stunden sind nicht mehr als vier; neun Stunden in der Schicht auch bei kürzerer Zeit nach § 4; die neunte Stunde ist
    bei angeordneter Gleitzeit eine Überstunde, ab dem 1. September 2018. -/
theorem azg_normalzeit_grenzen :
    zeitausgleichTeilungOk [4, 0] = false ∧ schichtTag ⟨2026, 1, 1⟩ 8 false false false ⟨false, false, false, false⟩ false = some 9 ∧
    gleitzeitUeberstunden ⟨2026, 1, 1⟩ [9] = some 1 ∧ gleitzeitUeberstunden ⟨2018, 9, 1⟩ [9] = some 1 ∧
    gleitzeitUeberstunden ⟨2018, 8, 31⟩ [9] = none := by
  decide

end AustrianLawLean.AZG.Normalarbeitszeit4
