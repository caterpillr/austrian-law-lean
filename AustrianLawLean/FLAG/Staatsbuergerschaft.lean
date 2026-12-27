import AustrianLawLean.FLAG.Ausschluss
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Familienbeihilfe ohne österreichische Staatsbürgerschaft (§ 3 FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 3 (`NOR40280893`) in Kraft ab 17. Oktober 2026. § 53 (`NOR40246368`), § 55 (`NOR40280955`), Vertriebenen-Verordnung § 4 (`NOR40250753`, Gesetzesnummer `20011842`).

* **Beide müssen passen:** Wer die Beihilfe will und das Kind müssen jeweils österreichische Staatsbürger sein oder ein Aufenthaltsrecht haben, das § 3 nennt.
* **Es genügt** ein Aufenthaltstitel nach dem Niederlassungs- und Aufenthaltsgesetz (NAG) oder nach § 54 Asylgesetz, das Aufenthaltsrecht als EWR- oder Schweizer Bürger, Asyl, subsidiärer Schutz oder das Aufenthaltsrecht für Vertriebene aus der Ukraine.
* **Es genügt nicht** ein laufendes Asylverfahren, ein Visum oder eine Duldung.
* **Grundversorgung schließt aus** (§ 2 Abs 10), siehe `FLAG.Ausschluss`.
* **Kinder, die später geboren werden,** bekommen die Beihilfe rückwirkend, sobald ihr Aufenthaltsrecht da ist.

## Rechtsprechung

Gesucht in der Judikatur des VwGH (Norm `FamLAG 1967 §3`) und des VfGH (`FamilienlastenausgleichsG §3`). Zur Fassung seit 17. Oktober 2026 gibt es noch keine Entscheidung.

* **VwGH Ra 2024/16/0082** (`ECLI:AT:VWGH:2025:RA2024160082.L01`), zur früheren Fassung: Die Person muss ihre Voraussetzungen erfüllen. »Zudem muss aber auch das Kind« seine erfüllen.
* **VwGH Ro 2014/16/0067** (`ECLI:AT:VWGH:2016:RO2014160067.J02`): Für Personen, für die die Verordnung (EG) 883/2004 gilt, finden § 3 Abs 1 und 2 »keine Anwendung«.
* **VwGH 2009/16/0253** (Dokumentnummer `JWR_2009160253_20121121X01`): Auch der Beschluss ARB 3/80 »verdrängt insoweit § 3 Abs. 1 und 2 FLAG«. Er stellt türkische Staatsangehörige, für die er gilt, österreichischen Staatsbürgern gleich.
* **VwGH Ra 2021/16/0040** (`ECLI:AT:VWGH:2024:RA2021160040.L01`): Das Aufenthaltsrecht von EU-Bürgern wird »nicht verliehen«, sondern »lediglich dokumentiert«. Eine unrichtige Bescheinigung hilft daher nicht zwingend.
* **VwGH 2010/16/0175** (Dokumentnummer `JWR_2010160175_20130529X01`): Ein nachgeborenes Kind muss nicht in Österreich geboren sein. Alle anderen Voraussetzungen müssen in jedem Monat erfüllt sein, für den rückwirkend gezahlt wird.
* **VfGH B 1397/06** (Dokumentnummer `JFR_09929684_06B01397_01`): Der VfGH hat die Behandlung der Beschwerde eines Asylwerbers abgelehnt und die Regelung dabei als unbedenklich bezeichnet. Das ist keine Entscheidung in der Sache.

## Befunde

* **Ein Elternteil mit Pass genügt nicht** (`flag_staat_beide`): Hat das Kind kein Aufenthaltsrecht nach § 3, gibt es für dieses Kind nichts, auch wenn die Mutter Österreicherin ist.
* **Falscher Verweis** (`flag_staat_nachgeboren`): Abs 5 verweist für subsidiär Schutzberechtigte auf „Abs. 4 letzter Satz“. Bis 11. Juni 2026 stand dort der Anspruch der Kinder (`NOR40272259`). In der Fassung, die rückwirkend ab 12. Juni 2026 galt, war der letzte Satz schon ein anderer, die Ausnahme für Personen mit erheblich behindertem Kind (`NOR40280892`). Seit 17. Oktober 2026 gibt es Abs 4 nicht mehr, an seine Stelle trat Abs 4a. Satz 3 nennt subsidiär Schutzberechtigte weiter. Ob ihre nachgeborenen Kinder die Beihilfe noch rückwirkend bekommen, ist nach dem Wortlaut offen. Die Erläuterungen (ErläutRV 590 BlgNR XXVIII. GP, zu Z 2, 3 und 8) nennen als Ziel nur den ‚Entfall des Erwerbstätigkeitserfordernisses‘ und sagen zu Abs 5 nichts. Das spricht für ein Versehen.
* **Vertriebene fehlen in Abs 5** (`flag_staat_nachgeboren`): Das Gesetz sagt nicht, ob für ihre später geborenen Kinder rückwirkend gezahlt wird. Das Modell antwortet `offen`. Hat das Kind das Aufenthaltsrecht nach der Verordnung schon ab der Geburt, stellt sich die Frage nicht.

## Auslegung

* **EWR- und Schweizer Bürger:** § 9 NAG handelt von der Bescheinigung ihres Aufenthaltsrechts. Das Modell fragt, ob das Aufenthaltsrecht besteht, nicht ob es bescheinigt ist. Gilt für sie die Verordnung 883/2004, kommt es auf § 3 nicht an.
* **Rückwirkung für Adoptiv- und Pflegekinder:** Das Gesetz begrenzt sie mit dem Tag, ab dem Elternteil und Kind den Mittelpunkt der Lebensinteressen in Österreich haben. Beide zusammen heißt: ab dem späteren der zwei Tage.
* **Höchstens fünf Jahre:** Die Grenze des § 10 Abs 3 gilt nach dem Modell auch hier, siehe `FLAG.Familienbeihilfe`.

## Zeitlicher Bereich

* Titel und Asyl (Abs 1 bis 3) rechnet das Modell ab 12. März 2022. Seither sind diese Absätze wortgleich (verglichen mit `NOR40246366`, `NOR40272259` und `NOR40280892`). Davor ist das Ergebnis `offen`.
* Der Lebensmittelpunkt der Vertriebenen (Abs 7) gilt in der heutigen Form ab 30. Juni 2026 (§ 55 Abs 73 Z 5). Davor stellte das Gesetz auf die Zeit des bewaffneten Konflikts ab; das Modell gibt dann `offen`.
* Die Rückwirkung nach Abs 5 rechnet das Modell nur in der Fassung seit 17. Oktober 2026.
* Subsidiär Schutzberechtigte und Vertriebene rechnet das Modell ab 17. Oktober 2026. Davor kam es nach den Erläuterungen auch auf Erwerbstätigkeit an, bei Vertriebenen auch auf eine Vormerkung beim Arbeitsmarktservice. Rückwirkend ab 12. Juni 2026 (subsidiärer Schutz) und ab 1. Juli 2026 (Vertriebene) zählte stattdessen, ob jemand Grundversorgung bekam. Das rechnet das Modell nicht; das Ergebnis ist dann `offen`.
* Das Recht der Vertriebenen endet mit ihrem Aufenthaltsrecht nach der Vertriebenen-Verordnung. Es besteht laut Anmerkung im RIS „bis 4. März 2028“; das Modell rechnet diesen Tag mit. Verlängert der Rat der EU noch einmal, verschiebt sich das Ende.
* Fällt eine Voraussetzung weg, gibt es die Beihilfe noch bis zum Ende des Monats (§ 10 Abs 2), siehe `FLAG.Kalender`.

## Nicht modelliert

* Ob jemand den Aufenthaltstitel bekommt; siehe die Module zum NAG und zum Asylgesetz.
* Wann die Verordnung (EG) 883/2004, der Beschluss ARB 3/80 oder ein Abkommen für jemanden gilt.
* @nicht-modelliert 20011842/p4/abs1: überholt durch die Beschlüsse des Rates nach Abs 2
* @nicht-modelliert 10008220/p3/abs3/satz3: Anmerkung im RIS zum früheren Abs 4
* @nicht-modelliert 10008220/p3/abs5/satz4: Anmerkung im RIS zum früheren Abs 6

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 FLAG 1967, VwGH Ra 2024/16/0082, Ro 2014/16/0067, 2009/16/0253, Ra 2021/16/0040, 2010/16/0175, VfGH B 1397/06 | `flag_staat_wer`, `flag_staat_beide`, `flag_staat_ab_2022`, `flag_staat_vertriebene_bis`, `flag_staat_nachgeboren`, `flag_staat_rueckwirkend_ab`

namespace AustrianLawLean.FLAG.Staatsbuergerschaft

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Was einem Menschen den Aufenthalt in Österreich erlaubt. -/
inductive Status where
  | oesterreich
  /-- EWR- oder Schweizer Bürger oder Angehöriger mit Aufenthaltsrecht nach dem Unionsrecht (§ 9 NAG). `besteht`: Das Recht besteht wirklich. -/
  | unionsrecht (besteht : Wertung)
  /-- Aufenthaltstitel nach § 8 NAG, etwa Rot-Weiß-Rot-Karte, Aufenthaltsbewilligung oder Daueraufenthalt. -/
  | aufenthaltstitel
  /-- Aufenthaltstitel aus berücksichtigungswürdigen Gründen (§ 54 AsylG 2005). -/
  | titelNachAsylgesetz
  | asyl
  | subsidiaererSchutz
  /-- Vorübergehendes Aufenthaltsrecht nach der Vertriebenen-Verordnung, vor allem Menschen aus der Ukraine. `verlassen`: Der Mensch hat Österreich seither nicht bloß kurzfristig verlassen; dann erlischt das Recht. -/
  | vertrieben (verlassen : Wertung)
  /-- Laufendes Asylverfahren. -/
  | asylwerber
  /-- Visum, Duldung, visumfreier Aufenthalt oder kein Aufenthaltsrecht. -/
  | sonst
  deriving DecidableEq, Repr

/-- Seit diesem Tag gelten § 3 Abs 1 bis 3 in der heutigen Form (`NOR40246366`). -/
def abFassung : Datum := ⟨2022, 3, 12⟩

/-- Seit diesem Tag gilt § 3 Abs 7 in der heutigen Form (§ 55 Abs 73 Z 5). -/
def mittelpunktVertriebeneSeit : Datum := ⟨2026, 6, 30⟩

/-- Seit diesem Tag gelten § 3 Abs 4a und 6a. -/
def neueFassungSeit : Datum := ⟨2026, 10, 17⟩

/-- Bis zu diesem Tag besteht das Aufenthaltsrecht der Vertriebenen (§ 4 Vertriebenen-Verordnung samt Anmerkung im RIS: Durchführungsbeschluss (EU) 2026/1912 des Rates). -/
def vertriebeneBis : Datum := ⟨2028, 3, 4⟩

/-- § 3 Abs 1 bis 4a, 6a: Erfüllt dieser Mensch an diesem Tag die Voraussetzung? Sie gilt für die Person, die die Beihilfe will, und für das Kind.
    * @key 10008220/p3/abs1
    * @key 10008220/p3/abs2
    * @key 10008220/p3/abs3/satz1
    * @key 10008220/p3/abs3/satz2
    * @key 10008220/p3/abs4a/satz1
    * @key 10008220/p3/abs4a/satz2
    * @key 10008220/p3/abs6a/satz1
    * @key 10008220/p3/abs6a/satz2
    * @key 20011842/p4/abs2
    * @key 20011842/p4/abs3 -/
def Status.genuegt (s : Status) (tag : Datum) : Wertung := match s with
  | .oesterreich => ja
  | .aufenthaltstitel | .titelNachAsylgesetz | .asyl => if Datum.lt tag abFassung then offen else ja
  | .unionsrecht besteht => if Datum.lt tag abFassung then offen else besteht
  | .subsidiaererSchutz => if Datum.lt tag neueFassungSeit then offen else ja
  | .vertrieben verlassen => if Datum.lt tag neueFassungSeit then offen else und (ofBool (Datum.le tag vertriebeneBis)) (nicht verlassen)
  | .asylwerber | .sonst => nein

/-- § 3: Steht die Staatsbürgerschaft dem Anspruch für dieses Kind nicht entgegen? Person und Kind müssen die Voraussetzung erfüllen. -/
def beideGenuegen (person kind : Status) (tag : Datum) : Wertung := und (person.genuegt tag) (kind.genuegt tag)

/-- § 3 Abs 7: Gilt der Mittelpunkt der Lebensinteressen als in Österreich gelegen? Für Vertriebene immer, für andere zählen die Umstände (§ 2 Abs 8).
    * @key 10008220/p3/abs7 -/
def Status.lebensmittelpunktInOesterreich (s : Status) (tag : Datum) (nachUmstaenden : Wertung) : Wertung := match s with
  | .vertrieben _ => if Datum.lt tag mittelpunktVertriebeneSeit then offen else ja
  | _ => nachUmstaenden

/-- § 3 Abs 5 Satz 3: Nennt das Gesetz diesen Status des Elternteils? Unionsrecht, Vertriebenenrecht und österreichische Staatsbürgerschaft nennt es nicht; was dann gilt, ist `offen`.
    * @key 10008220/p3/abs5/satz3 -/
def Status.zusammenfuehrend : Status → Wertung
  | .aufenthaltstitel | .titelNachAsylgesetz | .asyl | .subsidiaererSchutz => ja
  | .oesterreich | .unionsrecht _ | .vertrieben _ => offen
  | .asylwerber | .sonst => nein

/-- § 3 Abs 5 Satz 1 und 3: Gibt es für ein Kind, das nach dem Titel oder Status des Elternteils geboren ist, die Beihilfe rückwirkend? `kind`: Status, den das Kind später bekommen hat. `nein` heißt nur: nicht nach Abs 5. Ein österreichisches Kind braucht die Regel nicht, für seine Staatsbürgerschaft gilt Abs 2 von vornherein nicht.
    * @key 10008220/p3/abs5/satz1
    * @key 10008220/p3/abs5/satz3 -/
def rueckwirkendFuerNachgeborene (elternteil kind : Status) (elternteilSeit geboren : Datum) : Wertung := und (und elternteil.zusammenfuehrend (ofBool (Datum.lt elternteilSeit geboren))) (match kind with
  | .unionsrecht besteht => besteht
  | .aufenthaltstitel | .titelNachAsylgesetz | .asyl => ja
  | .subsidiaererSchutz | .vertrieben _ => offen
  | .oesterreich | .asylwerber | .sonst => nein)

/-- § 3 Abs 5 Satz 2: Ab welchem Tag kann es für ein Adoptiv- oder Pflegekind rückwirkend Beihilfe geben? Ab dem Tag, seit dem beide ihren Lebensmittelpunkt in Österreich haben.
    * @key 10008220/p3/abs5/satz2 -/
def rueckwirkendAb (elternteilSeit kindSeit : Datum) : Datum := if Datum.lt elternteilSeit kindSeit then kindSeit else elternteilSeit

/-- Befund: Titel, Asyl, subsidiärer Schutz und Vertriebenenrecht genügen, ein laufendes Asylverfahren und ein Visum nicht. -/
theorem flag_staat_wer :
    [Status.oesterreich, .aufenthaltstitel, .titelNachAsylgesetz, .asyl, .subsidiaererSchutz, .vertrieben nein, .vertrieben ja, .vertrieben offen, .unionsrecht ja, .unionsrecht nein, .unionsrecht offen, .asylwerber, .sonst].map (·.genuegt ⟨2027, 1, 11⟩) = [ja, ja, ja, ja, ja, ja, nein, offen, ja, nein, offen, nein, nein] := by
  decide

/-- Befund: Erfüllt nur einer von beiden die Voraussetzung, gibt es für dieses Kind keine Beihilfe. -/
theorem flag_staat_beide (s : Status) (tag : Datum) :
    beideGenuegen s .asylwerber tag = nein ∧ beideGenuegen .sonst s tag = nein ∧ beideGenuegen .oesterreich s tag = s.genuegt tag ∧ beideGenuegen s .oesterreich tag = s.genuegt tag := by
  have h1 : Status.asylwerber.genuegt tag = nein := rfl
  have h2 : Status.sonst.genuegt tag = nein := rfl
  have h3 : Status.oesterreich.genuegt tag = ja := rfl
  simp only [beideGenuegen, h1, h2, h3]
  cases s.genuegt tag <;> decide

/-- Subsidiär Schutzberechtigte und Vertriebene: ab 17. Oktober 2026 sicher, davor offen. Für Vertriebene endet es nach heutigem Stand am 4. März 2028. -/
theorem flag_staat_vertriebene_bis :
    Status.subsidiaererSchutz.genuegt ⟨2026, 10, 16⟩ = offen ∧ Status.subsidiaererSchutz.genuegt ⟨2026, 10, 17⟩ = ja ∧ (Status.vertrieben nein).genuegt ⟨2026, 10, 16⟩ = offen ∧ (Status.vertrieben nein).genuegt ⟨2026, 10, 17⟩ = ja ∧
    (Status.vertrieben nein).genuegt ⟨2028, 3, 4⟩ = ja ∧ (Status.vertrieben nein).genuegt ⟨2028, 3, 5⟩ = nein ∧ (Status.vertrieben nein).lebensmittelpunktInOesterreich ⟨2026, 6, 30⟩ nein = ja ∧ (Status.vertrieben nein).lebensmittelpunktInOesterreich ⟨2026, 6, 29⟩ nein = offen ∧
    Status.asyl.lebensmittelpunktInOesterreich ⟨2027, 1, 11⟩ nein = nein ∧ Status.asyl.lebensmittelpunktInOesterreich ⟨2027, 1, 11⟩ ja = ja := by
  decide

/-- Titel, Asyl und Unionsrecht rechnet das Modell ab 12. März 2022, für österreichische Staatsbürger spielt der Tag keine Rolle. -/
theorem flag_staat_ab_2022 :
    [Status.oesterreich, .aufenthaltstitel, .titelNachAsylgesetz, .asyl, .unionsrecht ja, .sonst].map (·.genuegt ⟨2022, 3, 11⟩) = [ja, offen, offen, offen, offen, nein] ∧
    [Status.oesterreich, .aufenthaltstitel, .titelNachAsylgesetz, .asyl, .unionsrecht ja, .sonst].map (·.genuegt ⟨2022, 3, 12⟩) = [ja, ja, ja, ja, ja, nein] := by
  decide

/-- Befund: Für nachgeborene Kinder mit Aufenthaltstitel oder Asyl gibt es die Beihilfe rückwirkend. Bei subsidiärem Schutz ist es wegen des falschen Verweises offen, für Vertriebene, weil Abs 5 sie nicht nennt. Dasselbe gilt für den Elternteil: Hat er keinen der genannten Titel, ist es offen. -/
theorem flag_staat_nachgeboren :
    let f (s : Status) := rueckwirkendFuerNachgeborene .asyl s ⟨2026, 11, 2⟩ ⟨2026, 11, 3⟩
    let g (s : Status) := rueckwirkendFuerNachgeborene s .aufenthaltstitel ⟨2026, 11, 2⟩ ⟨2026, 11, 3⟩
    [f .aufenthaltstitel, f .titelNachAsylgesetz, f .asyl, f (.unionsrecht ja), f .subsidiaererSchutz, f (.vertrieben nein), f .oesterreich, f .asylwerber, f .sonst] = [ja, ja, ja, ja, offen, offen, nein, nein, nein] ∧
    [g .aufenthaltstitel, g .titelNachAsylgesetz, g .asyl, g .subsidiaererSchutz, g (.unionsrecht ja), g (.vertrieben nein), g .oesterreich, g .asylwerber, g .sonst] = [ja, ja, ja, ja, offen, offen, offen, nein, nein] ∧
    rueckwirkendFuerNachgeborene .asyl .aufenthaltstitel ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ = nein ∧ rueckwirkendFuerNachgeborene .asyl .subsidiaererSchutz ⟨2026, 11, 2⟩ ⟨2026, 11, 1⟩ = nein := by
  decide

/-- Bei Adoptiv- und Pflegekindern zählt der spätere der beiden Tage. -/
theorem flag_staat_rueckwirkend_ab :
    rueckwirkendAb ⟨2025, 3, 1⟩ ⟨2026, 5, 4⟩ = ⟨2026, 5, 4⟩ ∧ rueckwirkendAb ⟨2026, 5, 4⟩ ⟨2025, 3, 1⟩ = ⟨2026, 5, 4⟩ := by
  decide

end AustrianLawLean.FLAG.Staatsbuergerschaft
