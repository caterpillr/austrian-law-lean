import AustrianLawLean.VersVG.Beendigung
import AustrianLawLean.VersVG.Gefahrerhoehung
import AustrianLawLean.VersVG.KrankenAnpassung

/-!
# Für welche Verträge das Gesetz gilt, alte und neue Fassungen (§§ 186 bis 192 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 186 (`NOR12037726`, bis 1994 `NOR12026625`), § 187 (`NOR12026626`), § 189 (`NOR12026628`), § 190 (`NOR12026629`), § 191 (`NOR12026630`), § 191a (`NOR12026631`), § 191b (`NOR12039292`, 1994 bis 1996 `NOR12037803`, davor `NOR12037727`), § 191c (`NOR40279618`), § 191d (`NOR40279619`), § 192 (`NOR12026632`), Anlage A (`NOR40244233`, 2019 bis Juni 2022 `NOR40204679`). Aufgehoben: § 188 (`NOR12026627`, bis 11. Juni 2003).

* **Fast alle privaten Versicherungen** fallen unter das Gesetz. Ausgenommen sind die Seeversicherung und Verträge, mit denen sich Versicherer selbst versichern.
* **Schutz des Kunden:** Von vielen Regeln darf der Vertrag nicht zum Nachteil des Kunden abweichen. Das gilt nicht für den Transport von Gütern, die Kreditversicherung, Kursverluste und Rahmenverträge, bei denen einzelne Waren oder Geschäfte später gemeldet werden. Ob es für Waren im Lager gilt, die nebenbei transportiert werden, ist nicht entschieden.
* **Alter Vertrag, altes Recht:** Viele neue Regeln gelten nur für Verträge ab einem bestimmten Tag. Andere hängen am Tag einer Erklärung, eines Verzugs oder eines Insolvenzverfahrens.
* **Alter Vertrag, neuer Schutz:** Die Regeln zum Schutz von Menschen mit Behinderung gelten auch für alte Verträge, wenn der Versicherer sie seit 2013 ändert oder kündigt. Wer seit 2019 von einer alten Lebensversicherung zurücktritt, bekommt sein Geld nach den neuen Regeln zurück.
* **Sehr alte lange Verträge:** Verbraucher können Verträge aus der Zeit vor April 1994 mit einer Frist von sechs Monaten zum Ende jeder Versicherungsperiode kündigen, wenn sie für mehr als drei Jahre abgeschlossen wurden.

## Rechtsprechung

Abfrage wie in `VersVG.Unfall`.

*Welche Versicherungen*

* **OGH RS0128578** (`ECLI:AT:OGH0002:2012:RS0128578`): In der Kreditversicherung darf der Vertrag von § 6 Abs 1 bis 3 (Folgen verletzter Pflichten) abweichen. Das Gesetz gilt aber weiter, solange der Vertrag nichts anderes sagt (**OGH 7 Ob 158/12d** (`ECLI:AT:OGH0002:2012:0070OB00158.12D.1128.000`)).
* **OGH RS0080424** (`ECLI:AT:OGH0002:1984:RS0080424`): Bei der laufenden Versicherung entstehen aus einem Vertrag »unbestimmt viele Haftungsverhältnisse«. Dort darf der Vertrag auch bei den Folgen unbezahlter Prämien abweichen. **OGH RS0080996** (`ECLI:AT:OGH0002:1979:RS0080996`): Die Speditionsversicherung ist ein Beispiel.
* **Deutscher Bundesgerichtshof, im RIS als RS0103682** (`ECLI:AT:AUSL000:1971:RS0103682`): Deckt der Vertrag auch »alle Risiken im ruhenden Zustand der Güter«, etwa im Lager eines Juweliers, gilt die Ausnahme für den Transport nicht. Österreichische Entscheidungen dazu fanden sich nicht, das Modell gibt `offen`.

*Alte und neue Fassungen*

* **OGH RS0008745** (`ECLI:AT:OGH0002:1976:RS0008745`): Neue Gesetze gelten bei Dauerrechtsverhältnissen für das, was nach ihrem Beginn geschieht (zum Unterhalt).
* **OGH RS0086389** (`ECLI:AT:OGH0002:1996:RS0086389`): § 6 Abs 3 in der Fassung von 1995 ist »auf Schadensfälle vor dem 01.01.1995« nicht anzuwenden.
* **OGH RS0112255** (`ECLI:AT:OGH0002:1999:RS0112255`): Alte Verträge kann nach § 8 Abs 3 nur ein Verbraucher vorzeitig kündigen. Der Versicherer darf dann auch den Unterschied zur Prämie für eine kürzere Laufzeit nachverlangen.

## Befunde

* **Der Tag des Vertrags entscheidet oft** (`versvg_geltung_vertrag`): Zwei Nachbarn mit demselben Schaden können verschiedene Rechte haben.
* **„Nach diesem Zeitpunkt“** (`versvg_geltung_zweifel`): Bei drei Novellen lässt das Gesetz offen, was am Tag des Inkrafttretens selbst gilt.
* **Altes Muster, neuer Vertrag** (`versvg_geltung_muster`): Seit August 2022 sichert das frühere Muster der Belehrung den Versicherer nicht mehr ab.

## Auslegung

* **Güter mit Lagerung (§ 187 Abs 1):** Das Gesetz nimmt die Transportversicherung von Gütern aus und sagt nichts über das Lager. Der Fall ist `offen`.
* **Tag des Inkrafttretens:** § 191c Abs 11, 12 und 16 erfassen, was „nach diesem Zeitpunkt“ geschieht. Meint das den Beginn des Tages, gehört er dazu, meint es den Tag, nicht: `offen`.
* **Neue Regeln ohne eigene Übergangsregel:** Für Verträge von früher schweigt das Gesetz. Nach RS0008745 gilt bei einem Dauerrechtsverhältnis neues Recht für das, was danach geschieht. Dass das auch hier gilt, ist eine Folgerung. Für die Regeln von 1995 zählt § 191b Abs 2 selbst auf, was für alte Verträge nicht gilt.
* **Ende des ersten § 5a (1997):** Bis dahin mussten bestimmte Urkunden die Anschrift des Versicherers nennen. Für alte Verträge schweigt das Gesetz auch hier. Im Modell zählt der Tag der Urkunde.
* **Was schon geschehen ist,** etwa ein Unfall oder eine Erklärung vor dem Stichtag, bleibt beim alten Recht.
* **Alte Verträge kündigen (§ 191b Abs 3):** Der Satz verweist auf § 8 Abs 3. Das Modell verlangt deshalb auch hier einen Verbraucher und eine Dauer von mehr als drei Jahren. Kam die Kündigung kurz vor dem letzten Tag und liegt dort ein freier Tag, ist es `offen`, wie bei § 8 Abs 3.
* **Neues Muster vor August 2022:** Für diese Verträge nennt das Gesetz nur das alte. Ob auch das neue genügt, ist `offen`.
* **Muster nicht verwendet:** Dann kommt es darauf an, ob die Belehrung selbst alles Nötige sagt (`nichtGeregelt`).

## Zeitlicher Bereich

Das Gesetz gilt seit 6. April 1959. Die Tabelle umfasst alle Novellen, für die §§ 191a bis 191c etwas sagen, bis zum Stand Dezember 2026.

## Nicht modelliert

* @nicht-modelliert p189/t1/satz1: Wo alte Gesetze das Gesetz über den Versicherungsvertrag nennen, ist dieses Gesetz gemeint.
* @nicht-modelliert p190: hebt die Gesetze von 1908 und 1917 auf.
* @nicht-modelliert p191d: nennt die Richtlinien der EU, die das Gesetz umsetzt.
* @nicht-modelliert p192/t1/satz1: Zuständig ist das Justizministerium, im Einvernehmen mit dem Finanzministerium.
* @nicht-modelliert p191b/abs5: Übergang bei der Gruppenversicherung, siehe `VersVG.KrankenAnpassung.alterFuerPraemie`.
* @nicht-modelliert p191c/abs22/satz2: Ende der §§ 5b und 165a; sie gelten für ältere Verträge weiter (`VersVG.RuecktrittAlt`, `VersVG.RuecktrittLeben`).
* @nicht-modelliert p191c/abs24/satz3: Der Rückkaufswert ist nach so einem Rücktritt nicht maßgeblich, siehe `VersVG.RuecktrittLeben`.
* @nicht-modelliert p191c/abs19/satz2: Ende einzelner Vorschriften mit 30. September 2018.
* @nicht-modelliert p188: Kleine Vereine und Versicherungen mit kleinen Beträgen: Die Aufsicht konnte bis Juni 2003 abweichende Bedingungen erlauben. Aufgehoben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 186, 187, 191 bis 191c VersVG, Anlage A (Seeversicherung und Rückversicherung, freie Klauseln, Übergangsrecht seit 1994, Kündigung alter Verträge, Muster der Belehrung), OGH RS0128578, RS0080424, RS0008745, RS0086389, RS0112255 | `versvg_geltung_zweig`, `versvg_geltung_frei`, `versvg_geltung_beginn`, `versvg_geltung_1995`, `versvg_geltung_vertrag`, `versvg_geltung_alte_vertraege`, `versvg_geltung_zweifel`, `versvg_geltung_sofort`, `versvg_geltung_altvertrag`, `versvg_geltung_nachzahlung`, `versvg_geltung_krankenklausel`, `versvg_geltung_muster`

namespace AustrianLawLean.VersVG.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich klauselHaelt)
open AustrianLawLean.VersVG.KrankenAnpassung (Grund grundErlaubt)

/-! ## Welche Versicherungen -/

/-- Art der Versicherung, soweit es hier darauf ankommt. -/
inductive Zweig where
  /-- Seeversicherung. -/
  | see
  /-- Ein Versicherer versichert sich selbst. -/
  | rueck
  /-- Transport von Gütern. -/
  | gueter
  /-- Güter beim Transport und auch in Ruhe, etwa im Lager oder Geschäft. -/
  | gueterUndLager
  /-- Kreditversicherung: Ein Schuldner zahlt nicht. -/
  | kredit
  /-- Kursverluste. -/
  | kurs
  /-- Schadensversicherung als Rahmenvertrag: Beim Abschluss ist nur die Gattung bezeichnet, das Einzelne wird später gemeldet. -/
  | laufend
  /-- Alles andere. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 186:** Gilt das Versicherungsvertragsgesetz?

* @key p186/t1/satz1 -/
def anwendbar (z : Zweig) : Bool := z ≠ .see && z ≠ .rueck

/-- **§ 187:** Gelten die Verbote, zum Nachteil des Kunden abzuweichen, hier nicht? `ja`: Die Klausel ist von ihnen frei. Umfasst der Vertrag auch das Lager, ist es `offen`. Andere Gesetze, etwa § 879 ABGB, schützen auch dann.

* @key p187/abs1
* @key p187/abs2 -/
def klauselnFrei (z : Zweig) : Wertung :=
  match z with
  | .sonst => .nein
  | .gueterUndLager => .offen
  | _ => .ja

/-- **§ 191:** Der erste Tag des Gesetzes, drei Monate nach der Kundmachung.

* @key p191/t1/satz1 -/
def ersterTag (kundmachung : Datum) : Datum := (kundmachung.plusMonate 3).folgetag

/-! ## Alte und neue Fassung -/

/-- Welcher Tag darüber entscheidet, ob eine neue Regel gilt. -/
inductive Woran where
  /-- Der Tag des Vertrags oder der Vereinbarung. -/
  | vertrag
  /-- Der Tag des Vertrags, seiner Änderung oder seiner Kündigung, je nachdem, worum es geht. -/
  | vertragAenderungKuendigung
  /-- Der Tag des Ereignisses, das zu beurteilen ist; ältere Verträge sind mit erfasst. -/
  | ereignis
  /-- Der Tag, an dem eine Erklärung abgegeben wurde. -/
  | erklaerung
  /-- Der Tag, an dem die Frist begann. -/
  | fristbeginn
  /-- Der Tag, an dem der Verzug eintrat. -/
  | verzug
  /-- Der Tag des Antrags des Kunden. -/
  | antrag
  /-- Der Tag, an dem das Unternehmen verkauft oder übernommen wurde. -/
  | uebernahme
  /-- Der Tag, an dem das Insolvenzverfahren bei Gericht anhängig wurde. -/
  | insolvenz
  deriving DecidableEq, Repr

/-- Eine neue Regel mit eigenem Übergang. -/
inductive Regel where
  /-- EWR 1994: §§ 5a, 158i bis 158m, 165a, 178 Abs 1. -/
  | ewr
  /-- Kündigung langer Verträge durch Verbraucher, § 8 Abs 3. -/
  | langeVertraege
  /-- 1995, nur neue Verträge: etwa falsche Angaben (§§ 16, 18, 21), Prämie bei vorzeitigem Ende (§ 40), Wegfall des Risikos (§ 68), Rückkaufswert (§§ 172 bis 176). -/
  | neueVertraege1995
  /-- 1995: Verjährung und Klagefrist (§ 12). -/
  | verjaehrung
  /-- 1995: Vollmacht der Vermittler (§§ 43, 44, 47). -/
  | vermittler
  /-- 1995: Rechtsschutz bei Übernahme eines Unternehmens (§ 158o). -/
  | rechtsschutz
  /-- 1995: Bindung an den Antrag und Rücktritt (§ 1a Abs 1, § 5b). -/
  | antrag
  /-- 1995: Verzug mit der Prämie (§§ 38, 39, 39a). -/
  | praemienverzug
  /-- 1995: alles andere aus dieser Novelle, etwa Zahlung und Auskunft (§ 11). -/
  | uebrige1995
  /-- Krankenversicherung September 1994: Wartezeit, Neugeborene, Lebenszeit, drei Jahre (§§ 178d, 178e, 178i Abs 1, § 178k). -/
  | krankenNeu
  /-- Krankenversicherung: Zusage der Kosten (§ 178c). -/
  | kostenzusage
  /-- Krankenversicherung 1994: alles andere (§§ 178a bis 178n), ohne den Wechsel aus der Gruppe (§ 178m), für den § 191b Abs 5 gilt. -/
  | krankenUebrige
  /-- Zahnversicherung (§ 178i Abs 2). -/
  | zahn
  /-- 1996: weitere Pflicht bei der Kostenzusage (§ 178c Abs 2). -/
  | zusage1996
  /-- 1997: Rücktritt (§§ 5b, 165a). -/
  | ruecktritt1997
  /-- 1997: Ende des ersten § 5a (Anschrift des Versicherers in den Urkunden). -/
  | ende5a1997
  /-- 2000: Gesundheitsdaten (§ 11a). -/
  | daten2000
  /-- September 2001: Prämienerhöhung in der Krankenversicherung (§ 178g). -/
  | kranken2001
  /-- 2002: kleiner Rückstand bei der Prämie (§ 39a), § 178g. -/
  | rueckstand2002
  /-- Oktober 2004: Rücktritt von der Lebensversicherung (§ 165a). -/
  | ruecktritt2004
  /-- 15. Jänner 2005: Vermittler (§ 43), Auskunft zur Lebensversicherung. -/
  | vermittler2005
  /-- 2007: Lebensversicherung, Abschlusskosten (§ 176 Abs 5, 6). -/
  | leben2007
  /-- Dezember 2007: Krankenversicherung, Schwangerschaft und Geschlecht (§§ 178b, 178n). -/
  | kranken2007
  /-- August 2010: Insolvenz (§§ 14, 43, 77, 157, 177). -/
  | insolvenz2010
  /-- Juli 2012: geschriebene Form, elektronische Kommunikation, Rücktritt (§§ 3 bis 6, 15a und andere). -/
  | form2012
  /-- Juli 2012: Welche Form für Erklärungen genügt (§ 1b Abs 2). -/
  | erklaerung2012
  /-- Oktober 2012: Gesundheitsdaten (§§ 11a bis 11d). -/
  | daten2012
  /-- 21. Dezember 2012: gleiche Prämie für Frauen und Männer (§ 1c). -/
  | geschlecht
  /-- 2013: Menschen mit Behinderung (§ 1d), auch bei Änderung oder Kündigung älterer Verträge. -/
  | behinderung
  /-- 2013: Gebühren (§ 41b), § 178g Abs 1. -/
  | gebuehren2013
  /-- Februar 2013: Wie die Prämie zu zahlen ist (§ 36). -/
  | zahlung2013
  /-- 2016: Anpassungen an die neue Versicherungsaufsicht. -/
  | aufsicht2016
  /-- Juli 2016: elektronische Unterschrift (§ 1b Abs 1). -/
  | signatur2016
  /-- 2017: Gesundheitsdaten (§ 11a Abs 1). -/
  | daten2017
  /-- 25. Mai 2018: Datenschutz (§§ 11a bis 11c). -/
  | daten2018
  /-- Juni 2018: Gebühren (§ 41b). -/
  | gebuehren2018
  /-- Juli 2018: Zustimmung des Versicherten (§§ 159, 179). -/
  | zustimmung2018
  /-- Oktober 2018: Vermittler und elektronische Kommunikation (§§ 5a, 43 bis 48). -/
  | vermittler2018
  /-- 2019: einheitlicher Rücktritt (§ 5c). -/
  | ruecktritt2019
  /-- 2019: Folgen eines Rücktritts von einer Lebensversicherung (§ 176 Abs 1a, 2), auch bei älteren Verträgen. Bei Verträgen ab 2019 auch § 5c Abs 3 und 5 in der Fassung von 2022. -/
  | ruecktrittsfolgen2019
  /-- 2019: §§ 5a Abs 2, 15a Abs 2, 176 Abs 5 und 6, 178 Abs 1. -/
  | uebrige2019
  /-- Oktober 2026: Rücktritt beim Kauf im Internet oder am Telefon (§ 5c Abs 7). -/
  | fernabsatz2026
  deriving DecidableEq, Repr

/-- Der Übergang einer Regel. -/
structure Uebergang where
  /-- Ab diesem Tag gilt sie. -/
  ab : Datum
  /-- Welcher Tag zählt. -/
  woran : Woran
  /-- Das Gesetz sagt „nach diesem Zeitpunkt“; ob der Tag selbst dazugehört, ist zweifelhaft. -/
  zweifel : Bool
  deriving DecidableEq, Repr

/-- **§§ 191a, 191b, 191c:** Ab wann gilt die Regel, und welcher Tag entscheidet?

* @key p191a/abs1
* @key p191a/abs2
* @key p191b/abs1
* @key p191b/abs2
* @key p191b/abs3/satz1
* @key p191c/abs1-3
* @key p191c/abs3a
* @key p191c/abs4-18
* @key p191c/abs19/satz1
* @key p191c/abs20
* @key p191c/abs21
* @key p191c/abs22/satz1
* @key p191c/abs22/satz3
* @key p191c/abs22/satz4
* @key p191c/abs23
* @key p191c/abs24/satz1
* @key p191c/abs25 -/
def uebergang : Regel → Uebergang
  | .ewr => ⟨⟨1994, 1, 1⟩, .vertrag, false⟩
  | .langeVertraege => ⟨⟨1994, 4, 1⟩, .vertrag, false⟩
  | .neueVertraege1995 | .zahn => ⟨⟨1995, 1, 1⟩, .vertrag, false⟩
  | .verjaehrung => ⟨⟨1995, 1, 1⟩, .fristbeginn, false⟩
  | .vermittler => ⟨⟨1995, 1, 1⟩, .erklaerung, false⟩
  | .rechtsschutz => ⟨⟨1995, 1, 1⟩, .uebernahme, false⟩
  | .antrag => ⟨⟨1995, 1, 1⟩, .antrag, false⟩
  | .praemienverzug => ⟨⟨1995, 1, 1⟩, .verzug, false⟩
  | .uebrige1995 => ⟨⟨1995, 1, 1⟩, .ereignis, false⟩
  | .krankenNeu => ⟨⟨1994, 9, 1⟩, .vertrag, false⟩
  | .kostenzusage => ⟨⟨1994, 9, 1⟩, .erklaerung, false⟩
  | .krankenUebrige => ⟨⟨1994, 9, 1⟩, .ereignis, false⟩
  | .zusage1996 => ⟨⟨1996, 9, 1⟩, .ereignis, false⟩
  | .ruecktritt1997 => ⟨⟨1997, 1, 1⟩, .vertrag, false⟩
  | .ende5a1997 => ⟨⟨1997, 1, 1⟩, .ereignis, false⟩
  | .daten2000 => ⟨⟨2000, 1, 1⟩, .ereignis, false⟩
  | .kranken2001 => ⟨⟨2001, 9, 1⟩, .ereignis, false⟩
  | .rueckstand2002 => ⟨⟨2002, 1, 1⟩, .ereignis, false⟩
  | .ruecktritt2004 => ⟨⟨2004, 10, 1⟩, .vertrag, false⟩
  | .vermittler2005 => ⟨⟨2005, 1, 15⟩, .ereignis, false⟩
  | .leben2007 => ⟨⟨2007, 1, 1⟩, .vertrag, false⟩
  | .kranken2007 => ⟨⟨2007, 12, 1⟩, .vertrag, false⟩
  | .insolvenz2010 => ⟨⟨2010, 8, 1⟩, .insolvenz, false⟩
  | .form2012 => ⟨⟨2012, 7, 1⟩, .vertrag, true⟩
  | .erklaerung2012 => ⟨⟨2012, 7, 1⟩, .erklaerung, false⟩
  | .daten2012 => ⟨⟨2012, 10, 1⟩, .vertrag, true⟩
  | .geschlecht => ⟨⟨2012, 12, 21⟩, .vertrag, false⟩
  | .behinderung => ⟨⟨2013, 1, 1⟩, .vertragAenderungKuendigung, false⟩
  | .gebuehren2013 => ⟨⟨2013, 1, 1⟩, .ereignis, false⟩
  | .zahlung2013 => ⟨⟨2013, 2, 1⟩, .vertrag, false⟩
  | .aufsicht2016 => ⟨⟨2016, 1, 1⟩, .ereignis, false⟩
  | .signatur2016 => ⟨⟨2016, 7, 1⟩, .erklaerung, true⟩
  | .daten2017 => ⟨⟨2017, 1, 1⟩, .ereignis, false⟩
  | .daten2018 => ⟨⟨2018, 5, 25⟩, .ereignis, false⟩
  | .gebuehren2018 => ⟨⟨2018, 6, 1⟩, .ereignis, false⟩
  | .zustimmung2018 => ⟨⟨2018, 7, 1⟩, .ereignis, false⟩
  | .vermittler2018 => ⟨⟨2018, 10, 1⟩, .ereignis, false⟩
  | .ruecktritt2019 => ⟨⟨2019, 1, 1⟩, .vertrag, false⟩
  | .ruecktrittsfolgen2019 => ⟨⟨2019, 1, 1⟩, .erklaerung, false⟩
  | .uebrige2019 => ⟨⟨2019, 1, 1⟩, .ereignis, false⟩
  | .fernabsatz2026 => ⟨⟨2026, 10, 1⟩, .vertrag, false⟩

/-- **§§ 191a bis 191c, sonst § 5 ABGB:** Gilt die neue Regel? `tag`: der Tag, auf den es nach `uebergang` ankommt. -/
def gilt (r : Regel) (tag : Datum) : Wertung :=
  let u := uebergang r
  if Datum.lt tag u.ab then .nein else if u.zweifel && tag = u.ab then .offen else .ja

/-! ## Lange Verträge aus der Zeit vor April 1994 -/

/-- **§ 191b Abs 3 Satz 2:** Kann ein Verbraucher einen für mehr als drei Jahre geschlossenen Vertrag zum Ende dieser Versicherungsperiode kündigen? `zugang`: Tag, an dem die Kündigung beim Versicherer ankam. Vertrag ab 1. April 1994: kein Ergebnis, dann gilt § 8 Abs 3 (`Beendigung.verbraucherKuendigungZulaessig`).

* @key p191b/abs3/satz2 -/
def altvertragKuendbar (verbraucher : Bool) (laufzeitMonate : Nat) (vertrag periodenende zugang : Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.le ⟨1994, 4, 1⟩ vertrag then none
  else if !verbraucher || laufzeitMonate ≤ 36 || Datum.lt periodenende ⟨1999, 12, 31⟩ then some .nein
  else
    let v := Grundlagen.DatumZurueck.monateZurueck periodenende 6
    let letzter : Datum := if periodenende.tag = Datum.tageImMonat periodenende.jahr periodenende.monat then ⟨v.jahr, v.monat, Datum.tageImMonat v.jahr v.monat⟩ else v
    some ((Grundlagen.Fristende.Fristfunktion.rueckwaerts.ende k letzter.toTag).rechtzeitig zugang.toTag)

/-- **§ 191b Abs 3 Satz 3:** Was der Versicherer nach der Kündigung eines Vertrags aus der Zeit vor 1995 nachverlangen kann, weil die Prämie wegen der langen Dauer niedriger war, zusätzlich zu anderen Vorteilen nach § 8 Abs 3 Satz 2. `tarifKurz`: Summe der Prämien nach seinem damaligen Tarif für die tatsächliche Dauer, falls es so einen Tarif gab. In Cent. Vertrag ab 1995: kein Ergebnis.

* @key p191b/abs3/satz3 -/
def nachzahlung (vertrag : Datum) (tarifKurz : Option Nat) (vereinbart : Nat) : Option Nat :=
  if Datum.le ⟨1995, 1, 1⟩ vertrag then none else some (tarifKurz.elim 0 (· - vereinbart))

/-! ## Krankenversicherung und Muster -/

/-- **§ 191b Abs 4:** Aus welchen Gründen darf der Versicherer die Prämie erhöhen, wenn der alte Vertrag eine Erhöhung nur mit Zustimmung der Aufsichtsbehörde erlaubte? Ein Index zählt nicht, denn § 191b nennt nur die Z 2 bis 6 des § 178f Abs 2.

* @key p191b/abs4 -/
def grundImAltvertrag (g : Grund) : Bool := grundErlaubt false g && g ≠ .index

/-- Welches Muster der Belehrung (Anlage A) der Versicherer verwendet hat. -/
inductive Muster where
  /-- Das von 2019. -/
  | von2019
  /-- Das vom August 2022. Es sagt auch, dass eine sehr fehlerhafte Belehrung die Frist nicht beendet. -/
  | von2022
  /-- Keines, ein eigener Text. -/
  | keines
  deriving DecidableEq, Repr

/-- Ob die Belehrung schon wegen des Musters genügt. -/
inductive Belehrung where
  /-- Ja. -/
  | genuegt
  /-- Nicht wegen des Musters; es kommt auf ihren Inhalt an (§ 5c Abs 3). -/
  | nichtGeregelt
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 191c Abs 24 Satz 2 mit § 5c Abs 3:** Belehrt der Versicherer schon deshalb richtig, weil er das Muster verwendet? Vertrag vor 2019: kein Ergebnis.

* @key p191c/abs24/satz2 -/
def musterGenuegt (vertrag : Datum) (m : Muster) : Option Belehrung :=
  if Datum.lt vertrag ⟨2019, 1, 1⟩ then none
  else some (match m, decide (Datum.lt vertrag ⟨2022, 8, 1⟩) with
    | .keines, _ | .von2019, false => .nichtGeregelt
    | .von2019, true | .von2022, false => .genuegt
    | .von2022, true => .offen)

/-! ## Sätze -/

/-- **Ausgenommen** sind nur Seeversicherung und Rückversicherung. -/
theorem versvg_geltung_zweig :
    anwendbar .see = false ∧ anwendbar .rueck = false ∧ anwendbar .gueter = true ∧ anwendbar .gueterUndLager = true ∧ anwendbar .kredit = true ∧ anwendbar .kurs = true ∧ anwendbar .laufend = true ∧ anwendbar .sonst = true := by decide

/-- **Freie Klauseln:** Wer Güter transportieren lässt, muss auch eine schlechtere Klausel gegen sich gelten lassen, soweit nicht andere Gesetze helfen. Bei einer gewöhnlichen Versicherung nicht. Ist auch das Lager versichert, ist es nicht entschieden. -/
theorem versvg_geltung_frei :
    ([Zweig.see, .rueck, .gueter, .kredit, .kurs, .laufend].all fun z => klauselnFrei z = .ja) = true ∧ klauselnFrei .sonst = .nein ∧ klauselnFrei .gueterUndLager = .offen ∧
    klauselHaelt .schlechter (klauselnFrei .gueter = .ja) = true ∧ klauselHaelt .schlechter (klauselnFrei .sonst = .ja) = false := by decide

/-- **Beginn:** Kundgemacht am 5. Jänner 1959, in Kraft seit 6. April 1959. -/
theorem versvg_geltung_beginn : ersterTag ⟨1959, 1, 5⟩ = ⟨1959, 4, 6⟩ := by decide

/-- **Die Novelle 1995** knüpft an verschiedene Tage an: Vertrag, Beginn der Frist, Handlung des Vermittlers, Übernahme, Antrag, Verzug. Die Krankenversicherung begann schon im September 1994. -/
theorem versvg_geltung_1995 :
    ([Regel.neueVertraege1995, .zahn, .verjaehrung, .vermittler, .rechtsschutz, .antrag, .praemienverzug, .uebrige1995].all fun r =>
      gilt r ⟨1994, 12, 31⟩ = .nein && gilt r ⟨1995, 1, 1⟩ = .ja) = true ∧
    ([Regel.krankenNeu, .kostenzusage, .krankenUebrige].all fun r => gilt r ⟨1994, 8, 31⟩ = .nein && gilt r ⟨1994, 9, 1⟩ = .ja) = true ∧
    (uebergang .neueVertraege1995).woran = .vertrag ∧ (uebergang .zahn).woran = .vertrag ∧ (uebergang .verjaehrung).woran = .fristbeginn ∧ (uebergang .vermittler).woran = .erklaerung ∧
    (uebergang .rechtsschutz).woran = .uebernahme ∧ (uebergang .antrag).woran = .antrag ∧ (uebergang .praemienverzug).woran = .verzug ∧ (uebergang .uebrige1995).woran = .ereignis ∧
    (uebergang .krankenNeu).woran = .vertrag ∧ (uebergang .kostenzusage).woran = .erklaerung ∧ (uebergang .krankenUebrige).woran = .ereignis := by decide

/-- **Nur neue Verträge:** Diese Novellen gelten ab dem genannten Tag und nicht für Verträge vom Tag davor. -/
theorem versvg_geltung_vertrag :
    ([(Regel.ewr, (⟨1993, 12, 31⟩ : Datum), (⟨1994, 1, 1⟩ : Datum)), (.langeVertraege, ⟨1994, 3, 31⟩, ⟨1994, 4, 1⟩), (.ruecktritt1997, ⟨1996, 12, 31⟩, ⟨1997, 1, 1⟩),
      (.ruecktritt2004, ⟨2004, 9, 30⟩, ⟨2004, 10, 1⟩), (.leben2007, ⟨2006, 12, 31⟩, ⟨2007, 1, 1⟩), (.kranken2007, ⟨2007, 11, 30⟩, ⟨2007, 12, 1⟩),
      (.geschlecht, ⟨2012, 12, 20⟩, ⟨2012, 12, 21⟩), (.zahlung2013, ⟨2013, 1, 31⟩, ⟨2013, 2, 1⟩),
      (.ruecktritt2019, ⟨2018, 12, 31⟩, ⟨2019, 1, 1⟩), (.fernabsatz2026, ⟨2026, 9, 30⟩, ⟨2026, 10, 1⟩)].all fun (r, davor, ab) =>
        (uebergang r).woran = .vertrag && gilt r davor = .nein && gilt r ab = .ja) = true := by decide

/-- **Alter Vertrag, neues Recht:** Kündigt der Versicherer einen Vertrag von 2010 ab 1. Jänner 2013 wegen einer Behinderung, gilt schon der neue Schutz. Tritt ein Kunde ab 1. Jänner 2019 von einer Lebensversicherung von 2010 zurück, gelten die neuen Folgen, auch wenn für den Vertrag selbst noch das alte Rücktrittsrecht gilt. -/
theorem versvg_geltung_alte_vertraege :
    (uebergang .behinderung).woran = .vertragAenderungKuendigung ∧ gilt .behinderung ⟨2010, 5, 3⟩ = .nein ∧ gilt .behinderung ⟨2012, 12, 31⟩ = .nein ∧ gilt .behinderung ⟨2013, 1, 1⟩ = .ja ∧
    (uebergang .ruecktrittsfolgen2019).woran = .erklaerung ∧ gilt .ruecktrittsfolgen2019 ⟨2018, 12, 31⟩ = .nein ∧ gilt .ruecktrittsfolgen2019 ⟨2019, 1, 1⟩ = .ja ∧
    gilt .ruecktritt2019 ⟨2010, 5, 3⟩ = .nein := by decide

/-- **Der Tag des Inkrafttretens selbst** ist bei drei Novellen zweifelhaft. Bei der Form von Erklärungen im Juli 2012 und bei Insolvenzen ab August 2010 nicht. -/
theorem versvg_geltung_zweifel :
    ([(Regel.form2012, (⟨2012, 6, 30⟩ : Datum), (⟨2012, 7, 1⟩ : Datum), (⟨2012, 7, 2⟩ : Datum)), (.daten2012, ⟨2012, 9, 30⟩, ⟨2012, 10, 1⟩, ⟨2012, 10, 2⟩),
      (.signatur2016, ⟨2016, 6, 30⟩, ⟨2016, 7, 1⟩, ⟨2016, 7, 2⟩)].all fun (r, davor, tag, danach) =>
        gilt r davor = .nein && gilt r tag = .offen && gilt r danach = .ja) = true ∧
    gilt .erklaerung2012 ⟨2012, 6, 30⟩ = .nein ∧ gilt .erklaerung2012 ⟨2012, 7, 1⟩ = .ja ∧
    gilt .insolvenz2010 ⟨2010, 7, 31⟩ = .nein ∧ gilt .insolvenz2010 ⟨2010, 8, 1⟩ = .ja ∧
    (uebergang .form2012).woran = .vertrag ∧ (uebergang .daten2012).woran = .vertrag ∧ (uebergang .signatur2016).woran = .erklaerung ∧
    (uebergang .erklaerung2012).woran = .erklaerung ∧ (uebergang .insolvenz2010).woran = .insolvenz := by decide

/-- **Novellen ohne Übergangsregel:** Sie gelten für alles, was ab dem genannten Tag geschieht, auch bei älteren Verträgen. -/
theorem versvg_geltung_sofort :
    ([(Regel.zusage1996, (⟨1996, 8, 31⟩ : Datum), (⟨1996, 9, 1⟩ : Datum)), (.daten2000, ⟨1999, 12, 31⟩, ⟨2000, 1, 1⟩), (.kranken2001, ⟨2001, 8, 31⟩, ⟨2001, 9, 1⟩),
      (.rueckstand2002, ⟨2001, 12, 31⟩, ⟨2002, 1, 1⟩), (.vermittler2005, ⟨2005, 1, 14⟩, ⟨2005, 1, 15⟩), (.gebuehren2013, ⟨2012, 12, 31⟩, ⟨2013, 1, 1⟩),
      (.aufsicht2016, ⟨2015, 12, 31⟩, ⟨2016, 1, 1⟩), (.daten2017, ⟨2016, 12, 31⟩, ⟨2017, 1, 1⟩), (.daten2018, ⟨2018, 5, 24⟩, ⟨2018, 5, 25⟩),
      (.gebuehren2018, ⟨2018, 5, 31⟩, ⟨2018, 6, 1⟩), (.zustimmung2018, ⟨2018, 6, 30⟩, ⟨2018, 7, 1⟩), (.vermittler2018, ⟨2018, 9, 30⟩, ⟨2018, 10, 1⟩),
      (.ende5a1997, ⟨1996, 12, 31⟩, ⟨1997, 1, 1⟩), (.uebrige2019, ⟨2018, 12, 31⟩, ⟨2019, 1, 1⟩)].all fun (r, davor, ab) =>
        gilt r davor = .nein && gilt r ab = .ja && (uebergang r).woran = .ereignis) = true := by decide

/-- **Sehr alter langer Vertrag:** Ein Vertrag von 1990 mit Periodenende 31. Dezember 2027 ist mit einer Kündigung bis 30. Juni 2027 zu beenden. -/
theorem versvg_geltung_altvertrag :
    let v : Datum := ⟨1990, 5, 2⟩
    altvertragKuendbar true 600 v ⟨2027, 12, 31⟩ ⟨2027, 6, 30⟩ = some .ja ∧ altvertragKuendbar true 600 v ⟨2027, 12, 31⟩ ⟨2027, 7, 1⟩ = some .nein ∧
    altvertragKuendbar true 600 v ⟨2027, 11, 5⟩ ⟨2027, 5, 5⟩ = some .ja ∧ altvertragKuendbar true 600 v ⟨2027, 11, 5⟩ ⟨2027, 5, 6⟩ = some .nein ∧
    altvertragKuendbar true 600 v ⟨2027, 6, 30⟩ ⟨2026, 12, 31⟩ = some .ja ∧ altvertragKuendbar true 600 v ⟨2027, 6, 30⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    altvertragKuendbar false 600 v ⟨2027, 12, 31⟩ ⟨2027, 6, 30⟩ = some .nein ∧ altvertragKuendbar true 36 v ⟨2027, 12, 31⟩ ⟨2027, 6, 30⟩ = some .nein ∧
    altvertragKuendbar true 37 v ⟨1999, 12, 31⟩ ⟨1999, 6, 1⟩ = some .ja ∧ altvertragKuendbar true 37 v ⟨1999, 12, 30⟩ ⟨1999, 6, 1⟩ = some .nein ∧
    altvertragKuendbar true 600 ⟨1994, 3, 31⟩ ⟨2027, 12, 31⟩ ⟨2027, 6, 30⟩ = some .ja ∧ altvertragKuendbar true 600 ⟨1994, 4, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 6, 30⟩ = none := by decide +kernel

/-- **Nachzahlung:** Hätte ein kürzerer Vertrag nach dem damaligen Tarif 3.300 Euro gekostet und wurden 3.000 gezahlt, sind es 300. Ohne solchen Tarif nichts. -/
theorem versvg_geltung_nachzahlung :
    nachzahlung ⟨1990, 5, 2⟩ (some 330000) 300000 = some 30000 ∧ nachzahlung ⟨1990, 5, 2⟩ none 300000 = some 0 ∧ nachzahlung ⟨1994, 12, 31⟩ (some 330000) 300000 = some 30000 ∧
    nachzahlung ⟨1995, 1, 1⟩ (some 330000) 300000 = none := by decide

/-- **Alte Krankenversicherung:** Mehr Behandlungen im Tarif sind ein Grund für eine höhere Prämie, ein bloßer Index oder das Alter nicht. -/
theorem versvg_geltung_krankenklausel :
    grundImAltvertrag .index = false ∧ ([Grund.lebenserwartung, .inanspruchnahme, .sozialversicherung, .entgelte, .gesundheitswesen].all grundImAltvertrag) = true ∧
    grundImAltvertrag .alter = false ∧ grundImAltvertrag .gruppe = false := by decide

/-- **Muster:** Das von 2019 genügt für Verträge bis 31. Juli 2022, das neue ab 1. August 2022. -/
theorem versvg_geltung_muster :
    musterGenuegt ⟨2022, 7, 31⟩ .von2019 = some .genuegt ∧ musterGenuegt ⟨2022, 8, 1⟩ .von2019 = some .nichtGeregelt ∧ musterGenuegt ⟨2022, 8, 1⟩ .von2022 = some .genuegt ∧
    musterGenuegt ⟨2022, 7, 31⟩ .von2022 = some .offen ∧ musterGenuegt ⟨2019, 1, 1⟩ .von2019 = some .genuegt ∧ musterGenuegt ⟨2018, 12, 31⟩ .von2019 = none ∧
    musterGenuegt ⟨2020, 5, 5⟩ .keines = some .nichtGeregelt ∧ musterGenuegt ⟨2024, 5, 5⟩ .keines = some .nichtGeregelt := by decide

end AustrianLawLean.VersVG.Geltung
