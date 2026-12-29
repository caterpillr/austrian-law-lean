import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Grundversorgungsgesetz: Zielgruppe, Anspruch, Verweigerung, Kürzung, Kostenersatz, Verjährung

Fassung: RIS, Gesetzesnummer 20000959, Dokumentnummer des Gesetzes LNO40072755, geltende Fassung am 28. Dezember 2026
(zuletzt geändert durch LGBl. Nr. 41/2024, § 7 Abs 1, § 24 in der Fassung vom 1. März 2024). CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 2 Abs 1 Z 1 (LNO40072723):** „Fremde: Personen, die nicht Staatsangehörige eines Mitgliedstaates der Europäischen Union
  oder einer Vertragspartei des Europäischen Wirtschaftsraumes sind, sowie Staatenlose“.
* **§ 3 Abs 1 (LNO40015352):** Das Land gewährt Grundversorgung, „sofern 1. die Fremden ihren Aufenthalt und Hauptwohnsitz in
  Niederösterreich haben oder unmittelbar begründen; 2. die in Abs. 2 angeführten Tatsachen nicht entgegenstehen und 3. keine
  Gründe für die Verweigerung, Einstellung oder Einschränkung der Grundversorgung nach § 8 vorliegen.“
* **§ 3 Abs 2 (LNO40015352), Auszug:** „Trotz Aufenthalts und Hauptwohnsitzes im Land Niederösterreich besteht kein Anspruch auf
  Grundversorgung für Fremde: 1. die in einer Betreuungseinrichtung des Bundes oder eines anderen Bundeslandes untergebracht sind;
  2. die […] einem anderen Bundesland als Niederösterreich zur Betreuung zugewiesen wurden; 3. die Grundversorgungsleistungen in
  Niederösterreich beantragen, ohne dass die […] Zuweisung vorgenommen oder abgewartet wurde; 4. nach § 4 Abs. 2 Z 4, wenn a) von
  der Fremdenpolizeibehörde über die Nichtabschiebbarkeit keine entsprechende Feststellung oder Mitteilung getroffen wurde oder b)
  die Nichtabschiebbarkeit von der Hilfe suchenden Person schuldhaft herbeigeführt wurde […]“.
* **§ 4 Abs 1 (LNO40063205), Auszug:** „Hilfsbedürftig ist, wer den Lebensbedarf“ im Sinn der §§ 5 und 6 nicht oder nicht ausreichend aus eigenen Kräften und Mitteln beschaffen kann. Und: „Hilfsbedürftigkeit liegt nicht vor, wenn der Bund, ein anderes Bundesland oder sonstige Personen, Einrichtungen bzw. Stellen aufgrund gesetzlicher oder vertraglicher Regelung zur Erbringung von Grundversorgungsleistungen“ verpflichtet sind; „ausgenommen Leistungen nach dem NÖ Mindestsicherungsgesetz“ gilt nicht als solche Verpflichtung.
* **§ 4 Abs 2 (LNO40063205), Auszug:** Schutzbedürftig sind Z 1 Fremde „ab Einbringung eines Antrages auf internationalen Schutz
  oder eines Asylantrages bis zum rechtskräftigen Abschluss“; Z 4 „Fremde ohne Aufenthaltsrecht, die aus rechtlichen oder
  tatsächlichen Gründen nicht abschiebbar sind“; Z 5 Fremde, denen „der Status des subsidiär Schutzberechtigten zuerkannt“
  wurde; Z 6 „Asylberechtigte während der ersten vier Monate nach Asylgewährung“.
* **§ 5 Abs 1 (LNO40072726), Auszug:** Leistungen können gewährt werden, darunter Z 4 „Mittel für Sonderbedarf“.
* **§ 7 Abs 2 und 4 (LNO40072728), Auszug:** „Bei jedem Wechsel der Unterkunft bedarf es für die Weitergewährung von Leistungen
  der vorangehenden Zustimmung der Landesregierung.“ Und: „Art und Ausmaß der Leistungen können insbesondere […] davon abhängig
  gemacht werden, dass sie […] ihre Arbeitskraft in zumutbarer Weise einsetzen […].“
* **§ 7a Abs 4 (LNO40049870):** „Kommt die Hilfe suchende Person ihren Verpflichtungen gemäß Abs. 1 und 3 schuldhaft nicht
  fristgerecht nach, sind die Leistungen der Grundversorgung um 25 % zu kürzen. Leistungskürzungen wirken für die Dauer der
  Pflichtverletzung, jedoch mindestens für drei Monate. Die Mindestdauer der Kürzung erhöht sich mit jeder weiteren schuldhaften
  Pflichtverletzung um einen Monat, sofern seit der letzten Pflichtverletzung nicht zumindest sechs Monate vergangen sind.“
* **§ 7a Abs 5 (LNO40049870), Auszug:** „Eine schuldhafte Pflichtverletzung liegt jedenfalls nicht vor, wenn die Hilfe suchende
  Person aufgrund der nachstehenden Umstände an der fristgerechten Erfüllung einzelner oder mehrerer Verpflichtungen
  nachweislich gehindert war:“ Z 1 bis 6 (u. a. Regelpensionsalter, Betreuung eines Kindes unter drei Jahren, Pflege, Invalidität).
* **§ 8 Abs 1 (LNO40072733), Auszug:** „Grundversorgungsleistungen können verweigert, eingestellt oder eingeschränkt werden, wenn
  die Hilfe suchende bzw. leistungsempfangende Person: 1. keinen Nachweis darüber erbracht hat, dass der Antrag auf
  internationalen Schutz innerhalb von vier Wochen nach der Ankunft in Österreich gestellt wurde; […] 9. Niederösterreich nicht
  nur vorübergehend verlassen hat, es sei denn, es sprechen besondere berücksichtigungswürdige Umstände gegen die Entziehung von
  Grundversorgungsleistungen, oder einen Wohnsitz außerhalb Niederösterreichs begründet; […]“.
* **§ 8 Abs 3 (LNO40072733):** „Grundversorgungsleistungen sind zu verweigern, einzustellen oder einzuschränken, sofern die
  Leistungsvoraussetzungen des § 3 Abs. 1 Z 1 oder 2 nicht oder nicht mehr vorliegen.“
* **§ 9 (LNO40009752):** Die Verweigerung, Einstellung und Einschränkung „hat verhältnismäßig zu erfolgen.“
* **§ 10 (LNO40009753):** „Grundversorgungsleistungen ruhen während einer Haft. Nach dem Ende der Anhaltung ist für die
  Fortführung der Grundversorgung ein persönliches Erscheinen der Hilfe suchenden Person bei der Landesregierung erforderlich.“
* **§ 12 (LNO40009755), Auszug:** Die leistungsempfangende Person ist zum Ersatz verpflichtet, „wenn 1. nachträglich bekannt wird,
  dass […] Einkommen oder verwertbares Vermögen vorlag; 2. die Leistung durch falsche Angaben […] erreicht wurde oder 3. sie zu
  hinreichendem Einkommen oder Vermögen gelangt.“
* **§ 14 Abs 1 (LNO40009757):** „Die Ansprüche auf Kostenbeiträge und Kostenersätze verjähren, wenn seit dem Ablauf des
  Kalenderjahres, in dem die Grundversorgungsleistungen erbracht wurden, mehr als drei Jahre verstrichen sind.“
* **§ 17 Abs 1 und 2 (LNO40072742), Auszug:** Die Landesregierung entscheidet „im Wege der Privatwirtschaftsverwaltung, ausgenommen in
  den in Abs. 2 angeführten Fällen“; „Die Landesregierung entscheidet mit Bescheid:“ über Verweigerung, Kürzung oder Einschränkung
  der Unterbringung, Verpflegung und Bekleidung sowie über Kostenbeiträge, Kostenersätze, Ersatzansprüche Dritter und Leistungskürzungen.
* **§ 22 (LNO40009765):** Anzeige aller maßgeblichen Umstände „binnen zwei Wochen ab Eintritt des Umstandes“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in der Normsuche der RIS-Judikatur (VwGH, VfGH, LVwG) mit ‚GrundversorgungsG NÖ 2007‘: VfGH keine Treffer, VwGH und LVwG mit Rechtssätzen (von 87 LVwG-Treffern wurden zehn gelesen).

* **LVwG Niederösterreich LVwG-AV-1671/001-2026, 16. November 2026, ECLI:AT:LVWGNI:2026:LVwG.AV.1671.001.2026.** »§ 12 Z 1 NÖ
  Grundversorgungsgesetz stellt rein auf das objektive Faktum der Überzahlung im Leistungszeitraum ab und es ist daher für die
  Entstehung der Kostenersatzpflicht ein Verschulden der leistungsempfangenden Person oder eine Täuschungsabsicht gesetzlich nicht
  erforderlich.« Deshalb hat `kostenersatzPflicht` kein Verschuldensmerkmal. Ein weiterer Rechtssatz derselben Entscheidung sagt, dass
  § 14 Abs 2 beim Absehen vom Kostenersatz ein Ermessen einräumt (nicht modelliert).
* **VwGH Ra 2017/10/0134, 29. November 2018, ECLI:AT:VWGH:2018:RA2017100134.L05.** Die Hilfsbedürftigkeit ist zentrale
  Voraussetzung nach § 3 Abs 1 (Fassung LGBl. 2015/80).

## Geltungsbeginn

§§ 2, 8 und 17 gelten in der modellierten Fassung seit 3. August 2024, § 4 seit 8. November 2022, § 3 seit 20. August 2015, § 7a seit
18. August 2020, §§ 12, 14 und 22 seit 1. Jänner 2015. Vor dem jeweiligen Stichtag `offen` oder `none`. Die früheren Fassungen sind
nicht verglichen. Die Übergangsregeln des § 27 Abs 3 bis 5 (laufende Fristen der alten §§ 7c und 7d, Kürzung) sind nicht modelliert.

## Befunde

* **Fremde sind keine EU- oder EWR-Bürger (`eu_nicht_fremd`):** § 2 Abs 1 Z 1; Schweizer nennt die Bestimmung nicht.
* **Nicht abschiebbar:** Ohne Feststellung der Fremdenpolizei oder bei schuldhafter Herbeiführung ausgeschlossen (§ 3 Abs 2 Z 4).
* **Verpflichtung eines anderen (`verpflichtung_ausser_mindestsicherung`):** Sie nimmt die Hilfsbedürftigkeit, ausgenommen Leistungen
  nach dem NÖ Mindestsicherungsgesetz. Dieses Gesetz ist nicht mehr in Geltung; ob die Ausnahme auf die Leistungen nach seinem
  Nachfolger passt, ist nicht geklärt.
* **Ermessensgruppe:** Wer nur ein Aufenthaltsrecht aus berücksichtigungswürdigen Gründen hat, kann Leistungen bekommen (§ 4 Abs 3);
  das Modell sagt `offen`, nicht `nein`.
* **Verweigerungsgründe:** § 8 Abs 1 und 2 sind Befugnisse („können“), Abs 3 ist Pflicht („sind“) und betrifft nur
  fehlende Voraussetzungen des § 3 Abs 1 Z 1 oder 2, die hier ohnehin den Anspruch ausschließen. § 3 Abs 1 Z 3 verlangt,
  dass „keine Gründe“ nach § 8 „vorliegen“. Zwei Lesarten: **wörtlich** hindert schon jeder vorliegende Grund des § 8
  Abs 1 oder 2 den Anspruch; nach der **Ermessenslesart** erst ein Grund, der nach Ermessen und § 9 zur Maßnahme führt.
  Das Modell antwortet nur, wo beide übereinstimmen, sonst `offen` (`keinHindernis`).
* **Pflicht nach § 8 Abs 3 (`abs3_pflicht`):** Fehlt der Wohnsitz oder eine Voraussetzung (bewiesen für den Wohnsitz), muss verweigert, eingestellt oder eingeschränkt
  werden.
* **Kürzung (`kuerzung_mindestens_drei_monate`, `gehindert_keine_kuerzung`):** Sie trifft nur subsidiär Schutzberechtigte und
  Asylberechtigte; die Zählung der weiteren Verletzungen ist eine Lesart.
* **Verjährung (`verjaehrung_grenze`):** Mehr als drei Jahre seit Ablauf des Leistungsjahres; fällt der 31. Dezember auf ein
  Wochenende, ist der erste Werktag danach `offen`. Unterbrechung (§ 1497 ABGB): `offen`.
* **Anzeige (`anzeige_zwei_wochen`):** Ob die Verschiebung eines Fristendes (§ 33 Abs 2 AVG) gilt, ist offen.

**Annahmen:** Tatsachen sind Eingaben, Wertungen ohne Voreinstellung; Monate nach Asylgewährung vollendet (Lesart).

## Nicht modelliert

* Umfang und Höhe (§§ 5 bis 7), die Sechsmonatsfrist des § 7a Abs 3 und die Pflichten nach § 7a Abs 1 und 2.
* § 9 nur als Eingabe bei der Kürzung, § 11 (Kostenbeiträge), § 13 (Dritte), § 14 Abs 2 bis 4, § 15 (Ersatzansprüche Dritter).
* §§ 18 bis 26 (Beratung, Gebühren, Auskunft, Datenschutz, Strafen, Jahresbericht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 Z 1, § 3 Abs 1 und 2, § 4 Abs 1 und 2, § 7a Abs 4 und 5, § 8 Abs 1 und 3, § 10, § 16 Abs 1, § 14 Abs 1, § 17 Abs 2 NÖ GVG | `eu_nicht_fremd`, `verpflichtung_ausser_mindestsicherung`, `kuerzung_mindestens_drei_monate`, `gehindert_keine_kuerzung`, `verjaehrung_grenze`, `abs3_pflicht`

namespace AustrianLawLean.NOeGrvG.Gesetz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen Grundlagen.Fristende

/-- Schutzgruppe nach § 4 Abs 2 Z 1 bis 6 (Tatsachen). -/
inductive Schutz where
  /-- Z 1: Asylverfahren bis zum rechtskräftigen Abschluss, zur Einstellung oder zur Gegenstandslosigkeit. -/
  | asylverfahren
  /-- Z 2: Aufenthaltsrecht nach § 57 Abs 1 Z 1 oder 2 AsylG 2005 oder Verordnung nach § 62. -/
  | aufenthaltsrecht
  /-- Z 3: Wiederaufleben der vorläufigen Aufenthaltsberechtigung nach aufschiebender Wirkung. -/
  | wiederaufgelebt
  /-- Z 4: ohne Aufenthaltsrecht, nicht abschiebbar. -/
  | nichtAbschiebbar
  /-- Z 5: subsidiär Schutzberechtigte. -/
  | subsidiaer
  /-- Z 6: Asylberechtigte, `monate` vollendete Monate nach Asylgewährung (Lesart: vollendete Monate). -/
  | asylberechtigt (monate : Nat)
  /-- Keine der Gruppen. -/
  | keiner
  /-- § 4 Abs 3: keine Gruppe des Abs 2, aber Aufenthaltsrecht aus berücksichtigungswürdigen Gründen (§§ 55, 56, 57 Abs 1 Z 3
      AsylG 2005): Die Leistungen „können“ gewährt werden. -/
  | ermessensgruppe
  deriving DecidableEq, Repr

/-- Steht die Gruppe aus den Tatsachen fest? Asylberechtigte nur in den ersten vier vollendeten Monaten (Z 6). -/
def schutzFeststehend : Schutz → Bool
  | .keiner => false
  | .ermessensgruppe => false
  | .asylberechtigt monate => decide (monate < 4)
  | _ => true

/-- Die Tatsachen und Wertungen eines Falls. Jedes Feld ist Pflicht; es gibt keine stille Voreinstellung. -/
structure Fall where
  /-- § 2 Abs 1 Z 1: kein Staatsangehöriger eines EU- oder EWR-Staates, oder staatenlos. -/
  fremd : Bool
  /-- § 3 Abs 1 Z 1: Aufenthalt und Hauptwohnsitz in Niederösterreich oder unmittelbare Begründung. -/
  wohnsitzOderBegruendung : Bool
  /-- § 4 Abs 2: Schutzgruppe. -/
  schutz : Schutz
  /-- § 3 Abs 2 Z 1: in einer Betreuungseinrichtung des Bundes oder eines anderen Landes untergebracht. -/
  betreuungAnders : Bool
  /-- § 3 Abs 2 Z 2: einem anderen Bundesland zugewiesen. -/
  zugewiesenAnders : Bool
  /-- § 3 Abs 2 Z 3: Leistung beantragt, ohne dass die Zuweisung vorgenommen oder abgewartet wurde. -/
  ohneZuweisung : Bool
  /-- § 3 Abs 2 Z 4 lit a: keine Feststellung oder Mitteilung der Fremdenpolizei über die Nichtabschiebbarkeit. -/
  keineFeststellung : Bool
  /-- § 3 Abs 2 Z 4 lit b: Nichtabschiebbarkeit schuldhaft herbeigeführt (Wertung). -/
  schuldhaftNichtabschiebbar : Wertung
  /-- § 4 Abs 1: hilfsbedürftig (Wertung). -/
  hilfsbeduerftig : Wertung
  /-- § 4 Abs 1 Satz 2: Der Bund, ein anderes Land oder eine andere Stelle ist zur Leistung verpflichtet. -/
  verpflichtetAnderer : Bool
  /-- § 4 Abs 1 Satz 2, Ausnahme: die Leistung ist eine nach dem NÖ Mindestsicherungsgesetz. -/
  nurMindestsicherung : Bool
  /-- § 3 Abs 1 Z 3 mit § 8 Abs 1 und 2: Ein Grund für die Verweigerung, Einstellung oder Einschränkung liegt vor
      (Tatsachen und Wertungen wie in `befugnisAusloeser`). -/
  verweigerungsgrund : Wertung
  /-- § 8 und § 9: Der Grund führt nach Ermessen und Verhältnismäßigkeit zur Maßnahme. -/
  massnahmeNachErmessen : Wertung
  /-- § 16 Abs 1: Die Leistungen werden nur auf Antrag gewährt. Kommt die Person der Zuweisung nach, gilt das als Antrag (Abs 1
      Satz 3); nach einer Unterbrechung ist ein neuer Antrag nötig (Abs 2). Beides gehört in diese Eingabe. -/
  antrag : Bool
  /-- § 10: Die Leistungen ruhen während einer Haft. -/
  inHaft : Bool
  /-- § 10 Satz 2: Nach dem Ende der Anhaltung ist die Person noch nicht persönlich bei der Landesregierung erschienen; bis
      dahin wird die Grundversorgung nicht fortgeführt. `false`, wenn es keine Anhaltung gab. -/
  nachHaftNichtErschienen : Bool

/-- § 2 Abs 1 Z 1 und § 3 Abs 2 Z 1 bis 3: Ausschluss aus den Tatsachen. -/
def ausschlussFeststeht (f : Fall) : Bool :=
  !f.fremd || f.betreuungAnders || f.zugewiesenAnders || f.ohneZuweisung

/-- § 4 Abs 1 Satz 2: Verpflichtung eines anderen, ausgenommen Leistungen des NÖ Mindestsicherungsgesetzes. -/
def verpflichtungFeststeht (f : Fall) : Bool :=
  f.verpflichtetAnderer && !f.nurMindestsicherung

/-- § 3 Abs 2 Z 4 für die Gruppe der Nichtabschiebbaren: lit a oder lit b schließen aus. Für andere Gruppen gibt es diesen
    Ausschluss nicht (`nein`). -/
def nichtAbschiebbarAusschluss (f : Fall) : Wertung :=
  if f.schutz = .nichtAbschiebbar then oder (ofBool f.keineFeststellung) f.schuldhaftNichtabschiebbar else nein

/-- § 2 (LNO40072723) und § 8 (LNO40072733) gelten seit 3. August 2024, § 4 (LNO40063205) seit 8. November 2022, § 3
    (LNO40015352) seit 20. August 2015. -/
def stand2und8 : Datum := ⟨2024, 8, 3⟩

/-- § 7a (LNO40049870) gilt seit 18. August 2020. -/
def stand7a : Datum := ⟨2020, 8, 18⟩

/-- §§ 12, 14 und 22 (LNO40009755, LNO40009757, LNO40009765) gelten seit 1. Jänner 2015. -/
def stand2015 : Datum := ⟨2015, 1, 1⟩

/-- Ein Tag im geltenden Stand, für die Beispiele. -/
def heute : Datum := ⟨2026, 12, 28⟩

/-- § 3 Abs 1 Z 3: „keine Gründe … vorliegen“. Wörtlich genügt jeder Grund des § 8, nach der Ermessenslesart nur einer,
    der auch zur Maßnahme führt. Stimmen beide Lesarten überein, gilt das Ergebnis, sonst `offen`. -/
def keinHindernis (grund massnahme : Wertung) : Wertung :=
  if nicht grund = nicht (und grund massnahme) then nicht grund else offen

example : keinHindernis nein offen = ja ∧ keinHindernis ja ja = nein ∧ keinHindernis ja nein = offen ∧
    keinHindernis ja offen = offen ∧ keinHindernis offen nein = offen ∧ keinHindernis offen ja = offen := by decide

/-- § 3 Abs 1 bis 2 und § 4: Anspruch auf Grundversorgung am Tag `tag`; vor `stand2und8` offen. Ein feststehender Ausschluss,
    eine Verpflichtung eines anderen, fehlender Wohnsitz oder fehlende Schutzgruppe ergeben `nein`. Die Ermessensgruppe des § 4
    Abs 3 hat keinen Anspruch, kann aber Leistungen bekommen: `offen`, wenn nichts anderes ausschließt. Sonst entscheiden die
    Wertungen. -/
def anspruch (stichtag : Datum) (f : Fall) : Wertung :=
  if Datum.lt stichtag stand2und8 then offen
  else if ausschlussFeststeht f || verpflichtungFeststeht f || !f.wohnsitzOderBegruendung || !f.antrag || f.inHaft
      || f.nachHaftNichtErschienen then nein
  else if f.schutz = .ermessensgruppe then und offen (und (keinHindernis f.verweigerungsgrund f.massnahmeNachErmessen) f.hilfsbeduerftig)
  else if !schutzFeststehend f.schutz then nein
  else und (nicht (nichtAbschiebbarAusschluss f)) (und (keinHindernis f.verweigerungsgrund f.massnahmeNachErmessen) f.hilfsbeduerftig)

/-- **Satz (EU-Staatsangehörige sind nicht „Fremde“):** Wer Staatsangehöriger eines EU- oder EWR-Staates ist, hat seit
    `stand2und8` keinen Anspruch nach diesem Gesetz. -/
theorem eu_nicht_fremd (stichtag : Datum) (ht : Datum.lt stichtag stand2und8 = false) (f : Fall) (h : f.fremd = false) :
    anspruch stichtag f = nein := by
  simp [anspruch, ausschlussFeststeht, ht, h]

/-- **Satz (Verpflichtung eines anderen):** Ist ein anderer zur Leistung verpflichtet, besteht kein Anspruch, es sei denn, die
    Verpflichtung betrifft nur Leistungen nach dem NÖ Mindestsicherungsgesetz. -/
theorem verpflichtung_ausser_mindestsicherung (stichtag : Datum) (ht : Datum.lt stichtag stand2und8 = false) (f : Fall)
    (h1 : f.verpflichtetAnderer = true) (h2 : f.nurMindestsicherung = false) : anspruch stichtag f = nein := by
  simp [anspruch, verpflichtungFeststeht, ht, h1, h2]

/-- Ein Asylwerber in Niederösterreich ohne Ausschluss. -/
def beispielAsylwerber : Fall :=
  { fremd := true, wohnsitzOderBegruendung := true, schutz := .asylverfahren, betreuungAnders := false,
    zugewiesenAnders := false, ohneZuweisung := false, keineFeststellung := false, schuldhaftNichtabschiebbar := nein,
    hilfsbeduerftig := ja, verpflichtetAnderer := false, nurMindestsicherung := false, verweigerungsgrund := nein,
    massnahmeNachErmessen := nein, antrag := true, inHaft := false,
    nachHaftNichtErschienen := false }

example : anspruch heute beispielAsylwerber = ja := by decide
example : anspruch ⟨2024, 8, 2⟩ beispielAsylwerber = offen ∧ anspruch ⟨2024, 8, 3⟩ beispielAsylwerber = ja := by decide
example : anspruch heute { beispielAsylwerber with fremd := false } = nein := by decide
example : anspruch heute { beispielAsylwerber with antrag := false } = nein ∧
    anspruch heute { beispielAsylwerber with inHaft := true } = nein ∧
    anspruch heute { beispielAsylwerber with schutz := .ermessensgruppe, hilfsbeduerftig := nein } = nein := by decide
example : anspruch heute { beispielAsylwerber with verpflichtetAnderer := true, nurMindestsicherung := true } = ja := by decide
example : anspruch heute { beispielAsylwerber with verpflichtetAnderer := true } = nein := by decide
example : anspruch heute { beispielAsylwerber with verweigerungsgrund := offen } = offen := by decide
example : anspruch heute { beispielAsylwerber with nachHaftNichtErschienen := true } = nein := by decide
example : anspruch heute { beispielAsylwerber with schutz := .ermessensgruppe } = offen ∧
    anspruch heute { beispielAsylwerber with schutz := .keiner } = nein := by decide

/-- Beispiel Nichtabschiebbarkeit: Nur bei der Gruppe Z 4 greift der Ausschluss. -/
example : anspruch heute { beispielAsylwerber with schutz := .nichtAbschiebbar, keineFeststellung := true } = nein := by decide
example : anspruch heute { beispielAsylwerber with schutz := .nichtAbschiebbar, schuldhaftNichtabschiebbar := offen } = offen := by
  decide
example : anspruch heute { beispielAsylwerber with schutz := .nichtAbschiebbar } = ja := by decide

/-- Asylberechtigte: drei vollendete Monate im Schutz, vier nicht mehr (Z 6). -/
example : anspruch heute { beispielAsylwerber with schutz := .asylberechtigt 3 } = ja := by decide
example : anspruch heute { beispielAsylwerber with schutz := .asylberechtigt 4 } = nein := by decide

/-- § 8 Abs 1: Verweigerungs- und Einschränkungsgründe. Eine Befugnis („können“), keine Pflicht. -/
structure Verhalten where
  /-- Z 1: kein Nachweis erbracht, dass der Antrag innerhalb von vier Wochen nach der Ankunft gestellt wurde. -/
  keinNachweisVierWochen : Bool
  /-- Z 2: neuerlicher Asylantrag innerhalb von sechs Monaten nach rechtskräftigem Abschluss. -/
  zweitantragSechsMonate : Bool
  /-- Z 2 zweiter Fall: ein Asylantrag wurde wegen entschiedener Sache zurückgewiesen. -/
  entschiedeneSache : Bool
  /-- Z 3: neuerlicher Antrag nach sechs Monaten, mit Tatsachen für Missbrauch (Wertung). -/
  zweitantragMissbrauch : Wertung
  /-- Z 4: Sachverhalt, der einen Asylausschlussgrund nach § 6 AsylG 2005 darstellt. -/
  ausschlussAsyl : Bool
  /-- Z 5: Gefährdung für Ruhe, Ordnung, Sicherheit, Vermögen oder Gesundheit in einer Unterkunft (Wertung). -/
  gefaehrdung : Wertung
  /-- Z 6: Pflichtverletzung nach Hinweis auf die Folgen. -/
  pflichtverletzungNachHinweis : Bool
  /-- Z 7: Auflage, Bedingung oder Anordnung nicht befolgt. -/
  auflageNichtBefolgt : Bool
  /-- Z 8: Geldleistungen wiederholt zweckwidrig verwendet. -/
  zweckwidrig : Bool
  /-- Z 9 erster Fall: Niederösterreich nicht nur vorübergehend verlassen, ohne dass besondere berücksichtigungswürdige Umstände
      gegen die Entziehung sprechen (Wertung). -/
  landVerlassen : Wertung
  /-- Z 9 zweiter Fall: Wohnsitz außerhalb Niederösterreichs begründet. -/
  wohnsitzAusserhalb : Bool
  /-- Z 10: eine die öffentliche Gesundheit gefährdende Krankheit: Untersuchung verweigert oder der Heilungsverlauf durch das
      Verhalten gefährdet. -/
  krankheitUntersuchung : Bool
  /-- Z 11: Waffen oder Munition entgegen dem WaffG 1996. -/
  waffen : Bool
  /-- Abs 2 Z 1: Entscheidung im Asylverfahren, dass ein anderer Staat zuständig ist, noch in Kraft. -/
  anderStaatZustaendig : Bool
  /-- Abs 2 Z 2: Asylverfahren eingestellt oder gegenstandslos. -/
  verfahrenEingestellt : Bool

/-- § 8 Abs 1 Z 1 bis 11 und Abs 2: die Gründe als eine Wertung (Befugnis, „können“); vor `stand2und8` offen. -/
def befugnisAusloeser (stichtag : Datum) (v : Verhalten) : Wertung :=
  let z1 := ofBool v.keinNachweisVierWochen
  let z2 := ofBool (v.zweitantragSechsMonate || v.entschiedeneSache)
  let z3 := v.zweitantragMissbrauch
  let z4 := ofBool v.ausschlussAsyl
  let z5 := v.gefaehrdung
  let z6 := ofBool v.pflichtverletzungNachHinweis
  let z7 := ofBool v.auflageNichtBefolgt
  let z8 := ofBool v.zweckwidrig
  let z9 := oder v.landVerlassen (ofBool v.wohnsitzAusserhalb)
  let z10 := ofBool v.krankheitUntersuchung
  let z11 := ofBool v.waffen
  let a2 := oder (ofBool v.anderStaatZustaendig) (ofBool v.verfahrenEingestellt)
  if Datum.lt stichtag stand2und8 then offen else [z1, z2, z3, z4, z5, z6, z7, z8, z9, z10, z11, a2].foldl oder nein

/-- Ein Fall ohne Gründe. -/
def ohneGrund : Verhalten :=
  { keinNachweisVierWochen := false, zweitantragSechsMonate := false, entschiedeneSache := false, zweitantragMissbrauch := nein, ausschlussAsyl := false,
    gefaehrdung := nein, pflichtverletzungNachHinweis := false, auflageNichtBefolgt := false, zweckwidrig := false,
    landVerlassen := nein, wohnsitzAusserhalb := false, krankheitUntersuchung := false, waffen := false,
    anderStaatZustaendig := false, verfahrenEingestellt := false }

example : befugnisAusloeser heute ohneGrund = nein ∧ befugnisAusloeser heute { ohneGrund with keinNachweisVierWochen := true } = ja ∧
    befugnisAusloeser heute { ohneGrund with wohnsitzAusserhalb := true } = ja ∧
    befugnisAusloeser heute { ohneGrund with entschiedeneSache := true } = ja ∧
    befugnisAusloeser heute { ohneGrund with verfahrenEingestellt := true } = ja ∧
    befugnisAusloeser heute { ohneGrund with landVerlassen := offen } = offen ∧
    befugnisAusloeser ⟨2024, 8, 2⟩ ohneGrund = offen := by decide

/-- Die zwei Lesarten zu § 3 Abs 1 Z 3 am Beispiel „Auflage nicht befolgt“: Der Grund liegt vor. Führt er nach Ermessen
    nicht zur Maßnahme, gehen die Lesarten auseinander (`offen`); führt er dazu, besteht kein Anspruch. -/
example : befugnisAusloeser heute { ohneGrund with auflageNichtBefolgt := true } = ja ∧
    anspruch heute { beispielAsylwerber with verweigerungsgrund := ja, massnahmeNachErmessen := nein } = offen ∧
    anspruch heute { beispielAsylwerber with verweigerungsgrund := ja, massnahmeNachErmessen := ja } = nein := by decide

/-- § 8 Abs 3: Sind die Leistungsvoraussetzungen des § 3 Abs 1 Z 1 oder 2 nicht oder nicht mehr gegeben, ist zu verweigern,
    einzustellen oder einzuschränken (eine dieser Maßnahmen ist Pflicht). `ja`: die Pflicht steht fest. -/
def abs3Pflicht (stichtag : Datum) (f : Fall) : Wertung :=
  if Datum.lt stichtag stand2und8 then offen
  else oder (ofBool (!f.wohnsitzOderBegruendung || f.betreuungAnders || f.zugewiesenAnders || f.ohneZuweisung))
    (nichtAbschiebbarAusschluss f)

/-- **Satz (Wohnsitz fehlt, Pflicht):** Fehlt der Hauptwohnsitz oder die Begründung in Niederösterreich, besteht die Pflicht nach
    § 8 Abs 3, auch wenn kein Befugnisgrund vorliegt. -/
theorem abs3_pflicht (stichtag : Datum) (ht : Datum.lt stichtag stand2und8 = false) (f : Fall) (h : f.wohnsitzOderBegruendung = false) :
    abs3Pflicht stichtag f = ja := by
  unfold abs3Pflicht
  rw [ht, h]
  show oder ja (nichtAbschiebbarAusschluss f) = ja
  cases nichtAbschiebbarAusschluss f <;> rfl

example : abs3Pflicht heute { beispielAsylwerber with wohnsitzOderBegruendung := false } = ja ∧
    abs3Pflicht heute beispielAsylwerber = nein ∧
    abs3Pflicht heute { beispielAsylwerber with schutz := .nichtAbschiebbar, keineFeststellung := true } = ja := by decide

/-- § 7a Abs 4 Satz 2 und 3: Die Mindestdauer der Kürzung in Monaten. `weitereOhneLuecke` zählt die weiteren schuldhaften
    Verletzungen, die nicht durch eine sechsmonatige Pause getrennt sind (Lesart der Zählung). `none` vor `stand7a`. -/
def kuerzungDauerMonate (stichtag : Datum) (weitereOhneLuecke : Nat) : Option Nat :=
  if Datum.lt stichtag stand7a then none else some (3 + weitereOhneLuecke)

/-- **Satz (Mindestens drei Monate):** Die Mindestdauer ist nie kürzer als drei Monate. -/
theorem kuerzung_mindestens_drei_monate (stichtag : Datum) (n m : Nat) (h : kuerzungDauerMonate stichtag n = some m) : 3 ≤ m := by
  unfold kuerzungDauerMonate at h
  split at h
  · exact absurd h (by simp)
  · injection h with h; omega

/-- Beispiel: Die erste Verletzung drei Monate, eine weitere ohne Pause vier. -/
example : kuerzungDauerMonate heute 0 = some 3 ∧ kuerzungDauerMonate heute 1 = some 4 ∧
    kuerzungDauerMonate ⟨2020, 8, 17⟩ 0 = none := by decide

/-- § 7a Abs 1, 3, 4 und 5: Die Kürzung um 25 % trifft nur subsidiär Schutzberechtigte und Asylberechtigte (§ 4 Abs 2 Z 5 und
    6) mit einer schuldhaft versäumten Verpflichtung. Nachweislich aus den Gründen des Abs 5 gehinderte Personen verletzen
    jedenfalls nicht schuldhaft. § 9 gilt sinngemäß (§ 7a Abs 4 letzter Satz): `paragraph9` steht dafür, dass die Kürzung
    verhältnismäßig ist und die dort geschützten Personen und die Notversorgung wahrt. Ob jemand noch zur Zielgruppe gehört
    (§ 4 Abs 2 Z 6), prüft diese Funktion nicht. -/
def kuerzungFaellig (stichtag : Datum) (schutz : Schutz) (versaeumt gehindert : Bool) (schuldhaft paragraph9 : Wertung) : Wertung :=
  if Datum.lt stichtag stand7a then offen
  else
    match schutz with
    | .subsidiaer | .asylberechtigt _ => und (ofBool versaeumt) (und (nicht (ofBool gehindert)) (und schuldhaft paragraph9))
    | _ => nein

/-- **Satz (Nachweislich gehindert):** Wer nachweislich gehindert war, dem wird nie nach § 7a Abs 4 gekürzt. -/
theorem gehindert_keine_kuerzung (stichtag : Datum) (ht : Datum.lt stichtag stand7a = false) (s : Schutz) (v : Bool) (w p : Wertung) :
    kuerzungFaellig stichtag s v true w p = nein := by
  unfold kuerzungFaellig
  rw [ht]
  cases s <;> cases v <;> cases w <;> cases p <;> rfl

example : kuerzungFaellig heute .subsidiaer true false ja ja = ja ∧ kuerzungFaellig heute .asylverfahren true false ja ja = nein ∧
    kuerzungFaellig heute .subsidiaer true false offen ja = offen ∧ kuerzungFaellig heute .subsidiaer true false ja nein = nein ∧
    kuerzungFaellig ⟨2020, 8, 17⟩ .subsidiaer true false ja ja = offen := by decide

/-- § 14 Abs 1: Ist der Anspruch auf Kostenbeiträge und Kostenersätze verjährt? Die Ansprüche verjähren, wenn seit Ablauf des
    Kalenderjahres der Leistung mehr als drei Jahre verstrichen sind. Bis zum 31. Dezember des dritten Folgejahres `nein`, nach
    dem nächsten Werktag `ja`, dazwischen `offen` (Verschiebung eines Endes am Wochenende: nicht angeordnet). Eine Unterbrechung
    (§ 1497 ABGB, nicht modelliert) verkürzt die Frist nie: Vor deren Ablauf bleibt es `nein`, danach ist es `offen`. Für
    Leistungen vor 2015 `offen`. Ob Fristen, die 2020 liefen, durch die COVID-19-Gesetze gehemmt waren, ist nicht geprüft. -/
def verjaehrt (leistung heute : Datum) (unterbrochen : Bool) : Wertung :=
  if Datum.lt leistung stand2015 then offen
  else
    let ohne := nicht (rechtzeitigMitOderOhneVerschiebung ⟨leistung.jahr + 3, 12, 31⟩ heute)
    if unterbrochen then und offen ohne else ohne

/-- **Satz (Verjährung nach drei Jahren):** Leistung 2025: am 31. Dezember 2028 noch nicht verjährt, im Februar 2029 verjährt
    (31. Dezember 2028 ist ein Sonntag, dazwischen offen). -/
theorem verjaehrung_grenze : verjaehrt ⟨2025, 6, 1⟩ ⟨2028, 12, 31⟩ false = nein ∧
    verjaehrt ⟨2025, 6, 1⟩ ⟨2029, 1, 1⟩ false = offen ∧ verjaehrt ⟨2025, 6, 1⟩ ⟨2029, 2, 1⟩ false = ja ∧
    verjaehrt ⟨2025, 6, 1⟩ ⟨2029, 2, 1⟩ true = offen ∧ verjaehrt ⟨2025, 6, 1⟩ ⟨2026, 1, 1⟩ true = nein ∧ verjaehrt ⟨2014, 6, 1⟩ ⟨2029, 2, 1⟩ false = offen := by
  decide

/-- § 22: Die Anzeige hat binnen zwei Wochen ab Eintritt des Umstands zu geschehen. `ja` bis zum vierzehnten Tag, `nein` nach dem
    nächsten Werktag, dazwischen `offen` (ob § 33 Abs 2 AVG auf diese Pflicht wirkt, ist offen); vor 2015 offen. -/
def anzeigeRechtzeitig (eintritt anzeige : Datum) : Wertung :=
  if Datum.lt eintritt stand2015 then offen else rechtzeitigMitOderOhneVerschiebung (eintritt.plusTage 14) anzeige

/-- **Satz (Anzeige nach zwei Wochen):** Umstand am 1. Juni 2026: am 15. Juni rechtzeitig, am 16. Juni nicht. -/
theorem anzeige_zwei_wochen : anzeigeRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = ja ∧
    anzeigeRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = nein ∧ anzeigeRechtzeitig ⟨2014, 6, 1⟩ ⟨2014, 6, 2⟩ = offen := by
  decide

/-- § 17 Abs 2: Gegenstände, über die die Landesregierung mit Bescheid entscheidet. Sonderbedarf (§ 5 Abs 1 Z 4) gehört nicht
    dazu und ist im Wege der Privatwirtschaftsverwaltung zu erledigen. -/
inductive Gegenstand where
  /-- § 17 Abs 2 Z 1: Verweigerung oder Einschränkung von Unterbringung, Verpflegung oder Bekleidung. -/
  | leistung
  /-- § 17 Abs 2 Z 2 lit a: Kostenbeiträge für organisierte Unterkünfte. -/
  | kostenbeitrag
  /-- § 17 Abs 2 Z 2 lit b: Kostenersätze nach §§ 12 und 13. -/
  | kostenersatz
  /-- § 17 Abs 2 Z 2 lit c: Ersatzansprüche Dritter (§ 15). -/
  | ersatzDritter
  /-- § 17 Abs 2 Z 2 lit d: Leistungskürzungen (§ 7a Abs 4). -/
  | kuerzung
  /-- § 5 Abs 1 Z 4: Mittel für Sonderbedarf, nicht in der Liste des Abs 2. -/
  | sonderbedarf
  deriving DecidableEq, Repr

/-- Ist ein Bescheid nach § 17 Abs 2 vorgeschrieben? Z 1 (Unterbringung, Verpflegung, Bekleidung) gilt nur für Personen nach
    § 4 Abs 2 Z 1 (Asylwerber), Z 2 für alle; vor `stand2und8` offen. -/
def bescheidVorgeschrieben (stichtag : Datum) (schutz : Schutz) (g : Gegenstand) : Wertung :=
  if Datum.lt stichtag stand2und8 then offen
  else ofBool (decide (g ≠ .sonderbedarf ∧ (g = .leistung → schutz = .asylverfahren)))

example : bescheidVorgeschrieben heute .asylverfahren .sonderbedarf = nein ∧ bescheidVorgeschrieben heute .subsidiaer .kuerzung = ja ∧
    bescheidVorgeschrieben heute .asylverfahren .leistung = ja ∧ bescheidVorgeschrieben heute .subsidiaer .leistung = nein ∧
    bescheidVorgeschrieben ⟨2024, 8, 2⟩ .asylverfahren .kuerzung = offen := by decide

/-- § 12: Ersatzpflicht bei nachträglich bekanntem Einkommen oder Vermögen (Z 1), falschen Angaben, Verschweigen oder
    Pflichtverletzung (Z 2) oder später erlangtem Einkommen (Z 3). Jeder Fall genügt. Die Nachsicht wegen sozialer Härte (§ 14
    Abs 2) und die Verjährung (§ 14 Abs 1) stehen daneben. -/
def kostenersatzPflicht (stichtag : Datum) (nachtraeglich falsch spaeter : Bool) : Wertung :=
  if Datum.lt stichtag stand2015 then offen else ofBool (nachtraeglich || falsch || spaeter)

/-- Beispiel: Jeder der drei Fälle allein begründet die Ersatzpflicht; ohne einen von ihnen entsteht keine. -/
example : kostenersatzPflicht heute true false false = ja ∧ kostenersatzPflicht heute false true false = ja ∧
    kostenersatzPflicht heute false false true = ja ∧ kostenersatzPflicht heute false false false = nein := by decide

end AustrianLawLean.NOeGrvG.Gesetz
