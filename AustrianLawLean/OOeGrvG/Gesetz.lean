import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Grundversorgungsgesetz 2006: Pflicht des Landes, Verweigerung, Rechtsberatung, Kostenersatz

Fassung: RIS, Gesetzesnummer 20000450, Dokumentnummer des Gesetzes LOO30000455, geltende Fassung am 28. Dezember 2026
(StF LGBl. Nr. 12/2007, zuletzt geändert durch LGBl. Nr. 7/2020, Fassung des RIS vom 28. Dezember 2026). CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 1 Abs 1 (LOO40017364):** Die Hilfen der Grundversorgungsvereinbarung „sind hilfs- und schutzbedürftigen Fremden, die ihren
  Hauptwohnsitz und Aufenthalt in Oberösterreich haben, vom Land zu erbringen.“ Dies gilt nicht, wenn die Art der Hilfeleistung
  den Aufenthalt außerhalb von Oberösterreich erfordert.
* **§ 1 Abs 2 (LOO40017364):** „Ein Anspruch auf eine bestimmte Form der Grundversorgung oder auf einen bestimmten Ort der
  Hilfeleistung besteht nicht.“
* **§ 2 Abs 1 (LOO40020559), Auszug:** Hilfsbedürftig sind Fremde, die „der Grundversorgung vergleichbare Leistungen für sich und die
  mit ihnen in Familiengemeinschaft lebenden unterhaltsberechtigten Angehörigen nicht oder nicht ausreichend aus eigenen Kräften
  und Mitteln beschaffen können“.
* **§ 2 Abs 4 (LOO40020559):** „Schutzbedürftig sind die im Art. 2 Abs. 1 der Grundversorgungsvereinbarung genannten Fremden.“
* **§ 3 Abs 2 (LOO40017731), Eingang und Auszug:** Grundversorgungsleistungen „können nach Maßgabe des Abs. 6 verweigert,
  eingeschränkt oder entzogen werden, wenn der oder die Fremde 1. eine angebotene Leistung ablehnt […] 4. nach einer rechtskräftigen
  Entscheidung in einem Asylverfahren innerhalb von sechs Monaten einen weiteren Asylantrag stellt […] 10. die Aufnahme einer
  zumutbaren Beschäftigung verweigert oder 11. ein Dritter gesetzlich oder vertraglich zur Erbringung gleichartiger Leistungen
  verpflichtet ist.“
* **§ 3 Abs 2a (LOO40017731):** „Grundversorgungsleistungen sind zu verweigern, einzuschränken oder zu entziehen, wenn Fremde mit Aufenthaltsrecht gemäß § 8 Asylgesetz 2005“ (gekürzt um die BGBl.-Angabe) „trotz nachweislicher vorheriger Ermahnung durch die Behörde die Integrationserklärung“ „nicht unterzeichnen oder nicht einhalten.“
* **§ 3 Abs 6 (LOO40017731), Auszug:** Die Entscheidungen „sind im Einzelfall […] unter Berücksichtigung der Verhältnismäßigkeit zu
  treffen. Der Entscheidung hat eine Anhörung des Betroffenen, soweit dies ohne Aufschub möglich ist, voranzugehen.“
* **§ 3 Abs 7 (LOO40017731):** „Bei Maßnahmen gemäß Abs. 2 und 2a ist der Zugang zu medizinischer Versorgung zu gewährleisten.“
* **§ 3 Abs 8 (LOO40017731):** „Nicht mehr in Anspruch genommene Leistungen gelten als eingestellt.“
* **§ 4 Abs 1 (LOO40017367):** Die Entscheidung über Verweigerung, Einschränkung oder Entzug für Drittstaatsangehörige oder
  Staatenlose mit einem Antrag auf internationalen Schutz, über den noch nicht endgültig entschieden wurde, „ist von der
  Landesregierung mit Bescheid zu treffen.“
* **§ 4 Abs 4 (LOO40017367):** „Ein Anspruch nach Abs. 2 besteht nicht, wenn die bzw. der Fremde über ausreichende finanzielle
  Mittel verfügt oder die Beschwerde keine konkrete Aussicht auf Erfolg hat.“
* **§ 5 Abs 1 und 2 (LOO40014604), Auszug:** Verfügt der Fremde über eigene Mittel, „ist ein angemessener Kostenbeitrag zu leisten“;
  kommt nachträglich hervor, dass eigene Mittel vorhanden waren oder ein Dritter verpflichtet war, „ist ein angemessener Kostenersatz
  zu leisten.“
* **§ 6 (LOO40017368):** Bei einem Massenzustrom von Vertriebenen „kann sich die Grundversorgung auf die Unterbringung in
  geeigneten Unterkünften, die Versorgung mit angemessener Verpflegung und die Sicherung der Krankenhilfe beschränken.“
* **§ 7 Abs 1 und 2 (LOO40017369), Auszug:** Personenkreis nach Art. 2 Abs 1 GVV hat „mit Ausnahme von Personen, denen Asyl gewährt wurde“ und „Personen mit einem Aufenthaltsrecht gemäß § 8 Asylgesetz 2005“ „keinen Anspruch auf Leistungen nach dem Oö. Sozialhilfegesetz 1998 und dem Oö. Mindestsicherungsgesetz.“ Und: „Leistungen der Grundversorgung sind zur Gänze auf Leistungen
  nach dem Oö. Sozialhilfegesetz 1998 oder dem Oö. Mindestsicherungsgesetz anzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 in der Normsuche der RIS-Judikatur mit ‚GrundversorgungsG OÖ 2006‘: VwGH 16 Treffer (zehn
Rechtssätze gezeigt und gelesen), VfGH und LVwG keine. Die übrigen sechs Treffer und die Entscheidungstexte wurden nicht gelesen.

* **VwGH Ra 2018/21/0154, 20. Dezember 2018:** Leistungen sind bei Vorliegen der Voraussetzungen vorläufig zu erbringen, bis ein
  Bescheid sie verweigert, einschränkt oder entzieht; wer sie nicht erhalten hat, kann Ersatz verlangen. § 6 (Massenzustrom) meint
  nur den durch Ratsbeschluss festgestellten Massenzustrom. Beides ist nicht modelliert und widerspricht keinem Ergebnis.
* **VwGH Ro 2019/21/0015, 21. Dezember 2021, und Ro 2024/17/0002, 23. März 2026:** Höhe von Geldleistungen anstelle
  vorenthaltener Sachleistungen (nicht modelliert).

## Geltungsbeginn

§§ 1, 4 und 7 gelten in der modellierten Fassung seit 28. Oktober 2016, § 2 seit 1. Jänner 2020, § 3 seit 1. April 2017, § 5 seit
1. Jänner 2014; vorher `offen`. Die früheren Fassungen sind nicht verglichen. § 3 Abs 2a und § 7 nennen das Oö.
Mindestsicherungsgesetz und das Oö. Sozialhilfegesetz 1998. Das Oö. Mindestsicherungsgesetz ist mit dem Inkrafttreten des Oö.
Sozialhilfe-Ausführungsgesetzes am 1. Jänner 2020 außer Kraft getreten; dieses regelt in § 4 selbst, wer Sozialhilfe bekommt
(nicht modelliert). Wie die Verweise seither zu lesen sind, ist nicht geklärt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 3 Abs 2a verlangt die Integrationserklärung nach § 11a Oö. Mindestsicherungsgesetz, das seit 1. Jänner 2020 nicht mehr gilt. Ob
  der Verweis die alte Fassung festhält oder leer geworden ist, sagt der Text nicht; `integrationPflicht` gibt ab 2020 dort `offen`,
  wo sonst die Pflicht feststünde.

## Befunde

* **Pflicht, kein Anspruch auf eine Form:** § 1 Abs 1 verpflichtet das Land; Abs 2 sagt, dass kein Anspruch auf eine bestimmte Form
  oder einen bestimmten Ort besteht. Ob die Hilfe einklagbar ist, regelt das Gesetz nicht.
* **Wohnsitz und Aufenthalt (`wohnsitz_und_aufenthalt`):** Beides ist verlangt.
* **Keine zwingenden Ausschlüsse im Landesgesetz:** Fehlende Zuweisung an Oberösterreich (§ 3 Abs 2 Z 2) und die
  Leistungspflicht eines Dritten (Z 11) sind dort Verweigerungsgründe (nicht modelliert); der Personenkreis kommt aus Art. 2
  Abs 1 der Grundversorgungsvereinbarung und ist Eingabe. Für Asylwerber sieht § 4 bei Verweigerung, Einschränkung und Entzug
  Bescheid und Beschwerde vor.
* **Sozialhilfe (`sozialhilfe_ausschluss`):** Ausschluss für den Personenkreis, außer Asylberechtigte und § 8 AsylG.
* **Integrationserklärung (`integration_nur_nach_ermahnung`):** Pflicht zur Maßnahme nur nach nachweislicher Ermahnung; seit 2020
  ist auch dann `offen`, ob es die verlangte Erklärung noch gibt.
* **Medizinische Versorgung (`massnahme_medizin_zuerst`):** Ohne sie ist eine Maßnahme nicht zulässig (§ 3 Abs 7).
* **Rechtsberatung:** Nur gegen Bescheide nach § 4 Abs 1 und soweit erforderlich; nicht bei ausreichenden Mitteln oder ohne
  konkrete Aussicht.

**Annahmen:** Tatsachen sind Eingaben, Wertungen ohne Voreinstellung.

## Nicht modelliert

* § 6 zweiter Satz (Ausnahme beim Massenzustrom) bei der Rechtsberatung.
* Die Gründe des § 3 Abs 2 (Z 1 bis 10) im Einzelnen, § 3 Abs 3 bis 5 und 8.
* § 2 Abs 5 (Grundversorgung im Einzelfall auf privatrechtlicher Grundlage).
* Kostenbeitrag und Anrechnung (§ 5 Abs 1, 3, 4), § 6 (Vertriebene), § 7 Abs 2 (Anrechnung), §§ 8 und 9.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 1 und 2, § 2 Abs 1 und 4, § 3 Abs 2a, 6 und 7, § 4 Abs 4, § 5 Abs 2, § 7 Abs 1 Oö. GVG 2006 | `sozialhilfe_ausschluss`, `integration_nur_nach_ermahnung`, `massnahme_medizin_zuerst`, `wohnsitz_und_aufenthalt`

namespace AustrianLawLean.OOeGrvG.Gesetz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen

/-- Die Tatsachen und Wertungen eines Falls. Jedes Feld ist Pflicht; es gibt keine stille Voreinstellung. -/
structure Fall where
  /-- § 1 Abs 1: Hauptwohnsitz und Aufenthalt in Oberösterreich (beides zugleich). -/
  hauptwohnsitzUndAufenthalt : Bool
  /-- § 2 Abs 4: Angehöriger des Personenkreises nach Art. 2 Abs 1 der Grundversorgungsvereinbarung (Eingabe). -/
  personenkreisGvV : Bool
  /-- § 2 Abs 1: hilfsbedürftig (Wertung). -/
  hilfsbeduerftig : Wertung
  /-- § 1 Abs 1 zweiter Satz: Die Art der Hilfeleistung erfordert den Aufenthalt außerhalb von Oberösterreich. -/
  ausserhalbErforderlich : Bool
  /-- § 7 Abs 1 Ausnahme: Asyl gewährt oder Aufenthaltsrecht nach § 8 AsylG 2005. -/
  asylOderAufenthalt8 : Bool

/-- § 1 (LOO40017364) und § 7 (LOO40017369) gelten seit 28. Oktober 2016, § 4 (LOO40017367) ebenso. -/
def stand1und7 : Datum := ⟨2016, 10, 28⟩

/-- § 2 (LOO40020559) gilt seit 1. Jänner 2020. -/
def stand2 : Datum := ⟨2020, 1, 1⟩

/-- § 3 (LOO40017731) gilt seit 1. April 2017. -/
def stand3 : Datum := ⟨2017, 4, 1⟩

/-- § 5 (LOO40014604) gilt seit 1. Jänner 2014. -/
def stand5 : Datum := ⟨2014, 1, 1⟩

/-- Ein Tag im geltenden Stand, für die Beispiele. -/
def heute : Datum := ⟨2026, 12, 28⟩

/-- § 1 Abs 1: Die Pflicht des Landes steht fest, wenn Hauptwohnsitz und Aufenthalt in Oberösterreich liegen, die Person zum
    Personenkreis gehört und hilfsbedürftig ist. Sie gilt nicht, wenn die Art der Hilfeleistung den Aufenthalt außerhalb
    erfordert. Einen Anspruch auf eine bestimmte Form oder einen bestimmten Ort gibt es nicht (Abs 2). -/
def pflichtDesLandes (stichtag : Datum) (f : Fall) : Wertung :=
  if Datum.lt stichtag stand2 then offen
  else if !f.hauptwohnsitzUndAufenthalt || !f.personenkreisGvV || f.ausserhalbErforderlich then nein
  else f.hilfsbeduerftig

/-- **Satz (Wohnsitz und Aufenthalt zugleich):** Fehlt der Hauptwohnsitz oder der Aufenthalt in Oberösterreich, besteht die
    Pflicht nach § 1 Abs 1 nicht. -/
theorem wohnsitz_und_aufenthalt (stichtag : Datum) (ht : Datum.lt stichtag stand2 = false) (f : Fall)
    (h : f.hauptwohnsitzUndAufenthalt = false) : pflichtDesLandes stichtag f = nein := by
  simp [pflichtDesLandes, ht, h]

/-- Ein hilfsbedürftiger Fremder des Personenkreises. -/
def beispiel : Fall :=
  { hauptwohnsitzUndAufenthalt := true, personenkreisGvV := true, hilfsbeduerftig := ja, ausserhalbErforderlich := false,
    asylOderAufenthalt8 := false }

example : pflichtDesLandes heute beispiel = ja ∧ pflichtDesLandes heute { beispiel with ausserhalbErforderlich := true } = nein ∧
    pflichtDesLandes heute { beispiel with personenkreisGvV := false } = nein ∧
    pflichtDesLandes ⟨2019, 12, 31⟩ beispiel = offen := by decide

/-- § 7 Abs 1: Sind Leistungen nach dem Oö. Sozialhilfegesetz 1998 und dem Oö. Mindestsicherungsgesetz für den Personenkreis
    ausgeschlossen? Ausgenommen sind Asylberechtigte und Personen mit Aufenthaltsrecht nach § 8 AsylG 2005. Über andere
    (spätere) Sozialhilfegesetze sagt die Bestimmung nichts. `nein` heißt nur: diese Bestimmung schließt nicht aus, nicht, dass ein
    Anspruch besteht; heute regelt § 4 Oö. Sozialhilfe-Ausführungsgesetz den Zugang selbst (nicht modelliert). -/
def sozialhilfeAusgeschlossen (stichtag : Datum) (f : Fall) : Wertung :=
  if Datum.lt stichtag stand1und7 then offen else ofBool (f.personenkreisGvV && !f.asylOderAufenthalt8)

/-- **Satz (Sozialhilfe-Ausschluss mit Ausnahme):** Asylberechtigte und Personen mit Aufenthaltsrecht nach § 8 AsylG sind vom
    Ausschluss ausgenommen. -/
theorem sozialhilfe_ausschluss (stichtag : Datum) (ht : Datum.lt stichtag stand1und7 = false) (f : Fall)
    (h : f.asylOderAufenthalt8 = true) : sozialhilfeAusgeschlossen stichtag f = nein := by
  simp [sozialhilfeAusgeschlossen, ofBool, ht, h]

example : sozialhilfeAusgeschlossen heute beispiel = ja ∧
    sozialhilfeAusgeschlossen heute { beispiel with asylOderAufenthalt8 := true } = nein ∧
    sozialhilfeAusgeschlossen ⟨2016, 10, 27⟩ beispiel = offen := by decide

/-- § 3 Abs 2a: Leistungen sind zu verweigern, einzuschränken oder zu entziehen, wenn Fremde mit Aufenthaltsrecht nach § 8 AsylG
    trotz nachweislicher vorheriger Ermahnung die Integrationserklärung nicht unterzeichnen oder nicht einhalten. Seit dem
    1. Jänner 2020 ist das Gesetz außer Kraft, auf das der Text für die Erklärung verweist: Stünde die Pflicht sonst fest, gibt das
    Modell `offen`. -/
def integrationPflicht (stichtag : Datum) (aufenthaltAsyl8 ermahnt nichtUnterzeichnetOderEingehalten : Bool) : Wertung :=
  if Datum.lt stichtag stand3 then offen
  else if !(aufenthaltAsyl8 && ermahnt && nichtUnterzeichnetOderEingehalten) then nein
  else if Datum.lt stichtag stand2 then ja
  else offen

/-- **Satz (Integration nur nach Ermahnung):** Ohne vorherige nachweisliche Ermahnung besteht die Pflicht nach § 3 Abs 2a nicht. -/
theorem integration_nur_nach_ermahnung (stichtag : Datum) (ht : Datum.lt stichtag stand3 = false) (a n : Bool) :
    integrationPflicht stichtag a false n = nein := by
  simp [integrationPflicht, ht]

example : integrationPflicht ⟨2019, 12, 31⟩ true true true = ja ∧ integrationPflicht heute true true true = offen ∧
    integrationPflicht heute true true false = nein ∧ integrationPflicht ⟨2017, 3, 31⟩ true true true = offen := by decide

/-- § 3 Abs 6 und 7: Voraussetzungen einer Maßnahme nach Abs 2 oder 2a, soweit dort genannt: Zugang zur medizinischen Versorgung
    gewährleistet, Anhörung (wenn sie ohne Aufschub möglich war) und Verhältnismäßigkeit. `nein`, wenn eine fehlt; `ja` sagt nur,
    dass diese Voraussetzungen erfüllt sind, ein Grund nach Abs 2 oder 2a muss dazukommen. `nein` betrifft die geplante Maßnahme (so
    ist sie nicht zulässig); die Pflicht des Abs 2a, eine zulässige Maßnahme zu treffen, bleibt. -/
def verfahrenErfuellt (stichtag : Datum) (medizinGewaehrleistet angehoertOderUnmoeglich : Bool) (verhaeltnismaessig : Wertung) : Wertung :=
  if Datum.lt stichtag stand3 then offen
  else und (ofBool medizinGewaehrleistet) (und (ofBool angehoertOderUnmoeglich) verhaeltnismaessig)

/-- **Satz (Medizin zuerst):** Ohne gewährleisteten Zugang zur medizinischen Versorgung sind die Voraussetzungen nicht erfüllt. -/
theorem massnahme_medizin_zuerst (stichtag : Datum) (ht : Datum.lt stichtag stand3 = false) (a : Bool) (v : Wertung) :
    verfahrenErfuellt stichtag false a v = nein := by
  unfold verfahrenErfuellt; rw [ht]; cases a <;> cases v <;> rfl

example : verfahrenErfuellt heute true true ja = ja ∧ verfahrenErfuellt heute true false ja = nein ∧
    verfahrenErfuellt heute true true offen = offen ∧ verfahrenErfuellt ⟨2017, 3, 31⟩ true true ja = offen := by decide

/-- § 4 Abs 1, 2 und 4: Unentgeltliche Rechtsberatung und -vertretung für die Beschwerde gegen einen Bescheid nach Abs 1
    (Antragsteller auf internationalen Schutz), soweit sie für einen wirksamen Rechtsschutz erforderlich ist. Kein Anspruch bei
    ausreichenden Mitteln oder ohne konkrete Aussicht auf Erfolg. -/
def rechtsberatungAnspruch (stichtag : Datum) (beschwerdeGegenBescheidAbs1 : Bool) (erforderlich : Wertung) (ausreichendeMittel : Bool)
    (aussicht : Wertung) : Wertung :=
  if Datum.lt stichtag stand1und7 then offen
  else und (ofBool beschwerdeGegenBescheidAbs1) (und erforderlich (und (ofBool (!ausreichendeMittel)) aussicht))

example : rechtsberatungAnspruch heute true ja true ja = nein ∧ rechtsberatungAnspruch heute true ja false ja = ja ∧
    rechtsberatungAnspruch heute true ja false offen = offen ∧ rechtsberatungAnspruch heute false ja false ja = nein ∧
    rechtsberatungAnspruch heute true nein false ja = nein ∧ rechtsberatungAnspruch ⟨2016, 10, 27⟩ true ja false ja = offen := by
  decide

/-- § 5 Abs 2: Ein angemessener Kostenersatz ist zu leisten, wenn nachträglich hervorkommt, dass während des Bezugs eigene Mittel
    vorhanden waren oder ein Dritter zu gleichartigen Leistungen verpflichtet war. -/
def kostenersatzPflicht (stichtag : Datum) (nachtraeglichEigeneMittel nachtraeglichDritter : Bool) : Wertung :=
  if Datum.lt stichtag stand5 then offen else ofBool (nachtraeglichEigeneMittel || nachtraeglichDritter)

example : kostenersatzPflicht heute false false = nein ∧ kostenersatzPflicht heute true false = ja ∧
    kostenersatzPflicht heute false true = ja ∧ kostenersatzPflicht ⟨2013, 12, 31⟩ true false = offen := by decide

end AustrianLawLean.OOeGrvG.Gesetz
