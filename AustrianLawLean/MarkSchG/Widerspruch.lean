import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MarkSchG.Schutzdauer
import AustrianLawLean.MarkSchG.Verfall

/-!
# Widerspruch gegen eine Markenregistrierung (§§ 29a bis 29c MSchG)

Frist, Grundlage, Gebühr, Benutzungseinrede und Ablauf des Widerspruchs vor dem Patentamt.

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 29a (`NOR40252858`), § 29b (`NOR40209572`), § 29c (`NOR40209573`). Dazu aus dem Patentamtsgebührengesetz (PAG, Gesetzesnummer `20003819`): § 23 (`NOR40113650`), § 28 (`NOR40209614`).

Zitate:
* **§ 29a MSchG:**
  * § 29a Abs 1 Satz 1: „Innerhalb von drei Monaten ab dem Tag der Veröffentlichung der Registrierung der Marke (§ 17 Abs. 5) kann gegen die Registrierung Widerspruch erhoben werden.“
  * § 29a Abs 1 Satz 2: „Dieser kann nur auf eine Marke unter den Voraussetzungen des § 30 Abs. 1 oder 2, eine notorisch bekannte Marke gemäß Art. 6 bis der Pariser Verbandsübereinkunft oder auf eine Ursprungsbezeichnung oder geografische Angabe gemäß § 32a gestützt werden.“
  * § 29a Abs 1a Satz 1: „Ein Widerspruch kann auf ein oder mehrere ältere Rechte gemäß Abs. 1 gestützt werden, vorausgesetzt, sie gehören demselben Inhaber oder Anmelder.“
  * § 29a Abs 1a Satz 2: „Wird ein Widerspruch auf eine ältere Unionsmarke gestützt, so gilt § 30 Abs. 4 sinngemäß.“
  * § 29a Abs 1a Satz 3: „Wird ein Widerspruch auf der Grundlage einer notorisch bekannten Marke erhoben, muss die notorische Bekanntheit gemäß Art. 6 bis der Pariser Verbandsübereinkunft am Anmelde- oder Prioritätstag vorgelegen sein.“
  * § 29a Abs 1a Satz 4: „Ein Widerspruch kann auf einen Teil oder die Gesamtheit der von einem älteren Recht umfassten Waren und Dienstleistungen gestützt und gegen einen Teil oder die Gesamtheit der Waren und Dienstleistungen der Marke gerichtet sein.“
  * § 29a Abs 2 Satz 1: „Bei Registrierung einer Marke nach dem Madrider Abkommen über die internationale Registrierung von Marken, BGBl. Nr. 400/1973, und dem Protokoll zum Madrider Abkommen über die internationale Registrierung von Marken, BGBl. III Nr. 32/1999, tritt die Veröffentlichung in dem vom Internationalen Büro der Weltorganisation für geistiges Eigentum herausgegebenen Veröffentlichungsblatt an die Stelle der nach Abs. 1 genannten Veröffentlichung.“
  * § 29a Abs 2 Satz 2: „Die Widerspruchsfrist beginnt mit dem ersten Tag des Monats, der dem Monat folgt, der als Ausgabemonat jenes Veröffentlichungsblattes angegeben ist, in dem die Veröffentlichung der international registrierten Marke enthalten ist.“
  * § 29a Abs 3 Satz 1: „Der begründete Widerspruch muss spätestens am letzten Tag der Frist im Patentamt eingelangt sein.“
  * § 29a Abs 3 Satz 2: „Er ist schriftlich zusammen mit allen Beilagen in zweifacher Ausfertigung einzubringen.“
  * § 29a Abs 3 Satz 3: „Die Einbringung der zweiten Ausfertigung entfällt, sofern der Antrag samt Beilagen ordnungsgemäß elektronisch eingereicht wird.“
  * § 29a Abs 4: „Wird die Entrichtung der Widerspruchsgebühr nicht innerhalb der Widerspruchsfrist veranlasst, so gilt der Widerspruch als nicht eingebracht.“
  * § 29a Abs 5: „Eine Wiedereinsetzung in die Frist zur Einbringung eines Widerspruchs und zur Entrichtung der Widerspruchsgebühr findet nicht statt.“
  * § 29a Abs 6: „Die Möglichkeiten einer Antragstellung an die Nichtigkeitsabteilung bleiben unberührt.“
* **§ 29b MSchG:**
  * § 29b Abs 1 Satz 1: „Der Markeninhaber ist nach Ablauf der Widerspruchsfrist über alle fristgerecht eingelangten Widersprüche in Kenntnis zu setzen und es ist ihm zur Erstattung einer schriftlichen Äußerung eine angemessene, aus rücksichtswürdigen Gründen verlängerbare Frist einzuräumen.“
  * § 29b Abs 1 Satz 2: „Innerhalb dieser Frist hat der Markeninhaber gegebenenfalls auch die Einrede der mangelnden Benutzung der widerspruchsbegründenden Marke (Abs. 3) zu erheben.“
  * § 29b Abs 1 Satz 3: „Bringt der Markeninhaber innerhalb der ihm gesetzten Frist keine Äußerung ein, so ist ohne weiteres Verfahren antragsgemäß die gänzliche oder teilweise Aufhebung der Marke zu verfügen, selbst wenn der Widerspruch auf einer Anmeldung beruht, die zum Entscheidungszeitpunkt noch nicht zur Registrierung geführt hat.“
  * § 29b Abs 1 Satz 4: „Die im § 35 Abs. 5 angeführten Bestimmungen über die Anfechtung sind im Widerspruchsverfahren anzuwenden, soweit im Folgenden nichts Gegenteiliges bestimmt ist.“
  * § 29b Abs 2 Satz 1: „Nach fristgerechter Äußerung des Markeninhabers trifft das nach § 35 Abs. 1 zuständige Mitglied wegen eines etwa notwendigen Schriftwechsels, Herbeischaffung der von den Parteien angebotenen Beweismittel sowie der Aufnahme von Beweisen die entsprechenden Verfügungen.“
  * § 29b Abs 2 Satz 2: „Es hat auf Antrag einer Partei, oder wenn es dies im Einzelfall zur Entscheidung über den Widerspruch für erforderlich hält, von Amts wegen eine mündliche Verhandlung anzuberaumen.“
  * § 29b Abs 2 Satz 3: „Das Mitglied hat unter freier Würdigung des vorliegenden Tatsachen- und Beweismaterials Beschluss zu fassen.“
  * § 29b Abs 3 Satz 1: „Sofern ein Widerspruch auf eine am Anmelde- oder Prioritätstag der Marke, gegen die er sich richtet, seit mehr als fünf Jahren registrierte Marke gestützt ist, kann ihm nur stattgegeben werden, wenn auf Verlangen des Markeninhabers innerhalb einer angemessenen Frist glaubhaft gemacht wird, dass ein § 33a entsprechender Verfallsgrund zum Anmelde- oder Prioritätstag der jüngeren Marke nicht vorliegt.“
  * § 29b Abs 3 Satz 2: „Die zum Nachweis der Markenbenutzung vorgelegten Unterlagen sind dem Markeninhaber zur Ermöglichung einer Stellungnahme zuzustellen.“
  * § 29b Abs 3 Satz 3: „Bringt der Markeninhaber innerhalb einer Frist von zwei Monaten ab Zustellung der zur Glaubhaftmachung der Benutzung vorgelegten Unterlagen bei der zuständigen Stelle einen § 33a entsprechenden Verfallsantrag gegen die Marke des Widersprechenden ein, und weist dies innerhalb einer angemessenen Frist nach, so ist das Widerspruchsverfahren zu unterbrechen und nach rechtskräftiger Entscheidung dieses Verfahrens von Amts wegen oder über Antrag aufzunehmen.“
  * § 29b Abs 3 Satz 4: „Die Marke des Widersprechenden gilt für das Widerspruchsverfahren nur für den Teil der Waren und Dienstleistungen als zu Recht bestehend, für den sie benutzt worden ist.“
  * § 29b Abs 3a Satz 1: „Bis zum Ablauf der Äußerungsfrist gemäß Abs. 1 oder gegebenenfalls der Frist zur Stellungnahme gemäß Abs. 3 ist über gemeinsamen Antrag der Parteien eine Frist zur Ermöglichung einer gütlichen Einigung auch ohne weitere Begründung im Ausmaß von insgesamt maximal sechs Monaten ab dem Antragszeitpunkt einzuräumen.“
  * § 29b Abs 3a Satz 2: „Offene Fristen gemäß Abs. 1 oder Abs. 3 enden, vorbehaltlich ihrer sonstigen Verlängerungsmöglichkeit bei Vorliegen rücksichtswürdiger Gründe, zeitgleich mit der Frist zur Ermöglichung einer gütlichen Einigung.“
  * § 29b Abs 4 Satz 1: „Ergänzend kann ein Widerspruchsverfahren gemäß § 190 ZPO unterbrochen werden, wenn der Widerspruch auf eine Anmeldung gestützt ist, bei einer streitverfangenen internationalen Registrierung die Gesetzmäßigkeitsprüfung (§ 20) noch nicht rechtskräftig abgeschlossen ist, eine der streitverfangenen Marken in ihrem Bestand angefochten oder die widerspruchsbegründende Marke selbst widerspruchsverfangen ist, oder mehrere Widersprüche gegen dieselbe Markenregistrierung eingereicht wurden.“
  * § 29b Abs 4 Satz 2: „Im letztgenannten Fall ist im Wege einer Vorprüfung unter Einbeziehung der schriftlichen Äußerungen darauf abzustellen, ob die Markenregistrierung aufgrund eines anderen oder mehrerer anderer Widersprüche voraussichtlich aufgehoben wird.“
  * § 29b Abs 5: „Die aus einem Widerspruch resultierende gänzliche oder teilweise Aufhebung einer Marke wirkt auf den Beginn der Schutzdauer zurück.“
  * § 29b Abs 6 Satz 1: „Soweit eine Marke rechtskräftig aufgehoben wurde oder einer internationalen Registrierung im Rahmen der Gesetzmäßigkeitsprüfung (§ 20) rechtskräftig der Schutz verweigert wurde oder soweit eine Marke aufgrund einer rechtskräftigen Entscheidung, mit der einem bei der Nichtigkeitsabteilung gestellten Löschungsantrag mit Wirkung auf den Beginn der Schutzdauer zurück stattgegeben wurde, gelöscht wurde, gilt ein anhängiges Widerspruchsverfahren gegen diese Marke im entsprechenden Umfang als erledigt und sind die Parteien darüber in Kenntnis zu setzen.“
  * § 29b Abs 6 Satz 2: „In gleicher Weise wird ein Widerspruchsverfahren beendet, wenn während des Verfahrens das Eintragungsverfahren bezüglich der widerspruchsbegründenden Anmeldung ohne Registrierung beendet wird oder die widerspruchsbegründende Marke oder Ursprungsbezeichnung oder geografische Angabe rechtsgültig ihren Schutz für Österreich verliert.“
  * § 29b Abs 7: „Die Parteien haben die Kosten des Widerspruchsverfahrens selbst zu tragen.“
* **§ 29c MSchG:**
  * § 29c Abs 1 Satz 1: „Das zuständige Mitglied hat die mündliche Verhandlung zu eröffnen und zu leiten.“
  * § 29c Abs 1 Satz 2: „Es hat sich von der Identität der Erschienenen zu überzeugen sowie ihre Parteistellung und die etwaige Vertretungsbefugnis zu prüfen.“
  * § 29c Abs 1 Satz 3: „Es hat die Verhandlung ohne Zulassung von Abschweifungen oder Weitläufigkeiten so zu führen, dass den Parteien das Recht auf Gehör gewahrt wird.“
  * § 29c Abs 1 Satz 4: „Als Verhandlungsleiter bestimmt das Mitglied die Reihenfolge, in der die Parteien zu hören, die Beweise aufzunehmen und die Ergebnisse früher aufgenommener Beweise oder Erhebungen vorzutragen und zu erörtern sind.“
  * § 29c Abs 1 Satz 5: „Es entscheidet über Beweisanträge und hat offensichtlich unerhebliche Anträge zurückzuweisen.“
  * § 29c Abs 1 Satz 6: „Ihm steht auch die Befugnis zu, die Verhandlung nach Bedarf zu unterbrechen und zu vertagen und den Zeitpunkt für die Fortsetzung der Verhandlung mündlich zu bestimmen.“
  * § 29c Abs 1 Satz 7: „Über die Verhandlung ist ein Protokoll aufzunehmen.“
  * § 29c Abs 2: „Das Gebührenanspruchsgesetz – GebAG ist anzuwenden.“
  * § 29c Abs 3 Satz 1: „Der jeweilige Zeitpunkt des Beginns der Fünfjahresfrist gemäß § 33a Abs. 1a wird für die jeweils betreffenden Waren und Dienstleistungen einer Marke in das Register eingetragen.“
  * § 29c Abs 3 Satz 2: „Für diese Zwecke gilt eine Ruhensanzeige als Beendigung des Verfahrens.“
* **§ 23 PAG:** „Für den Widerspruch gegen die Markenregistrierung ist eine Gebühr von 150 Euro zu zahlen.“
* **§ 28 Abs 1 Z 1 und 2 PAG (Auszug):** „den Antrag auf Anberaumung einer mündlichen Verhandlung vor der der Rechtsabteilung oder der Technischen Abteilung 210 Euro,“ „jeden vor der Nichtigkeitsabteilung zu verhandelnden Antrag 320 Euro,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Justiz, abgefragt am 31. Dezember 2026 (je Paragraph die ersten 10 Treffer). Die Rechtssätze sind im Wortlaut; Entscheidungen im Volltext
sind als solche genannt. Nicht abgefragt: VwGH und VfGH.
* **RS0134135:** »Zusammengefasst kann daher im Widerspruchsverfahren vor der Rechtsabteilung des Patentamts nur der Einwand der Nichtbenutzung der Widerspruchsmarke erhoben werden; andere Bedenken gegen die Eintragung der Widerspruchsmarke können – allenfalls aufgrund eines Löschungsantrags des Antragsgegners – nur von der Nichtigkeitsabteilung des Patentamts aufgegriffen werden.«
* **RW0000891:** »Der im Widerspruchsverfahren erhobene Einwand, die Widerspruchsmarke habe keine Kennzeichnungskraft und sie sei daher nicht schutzfähig, ist ohne rechtliche Belang, weil damit ein Löschungsgrund geltend gemacht wird, der nur im dafür vorgesehenen Verfahren geltend gemacht werden könnte.«
* **RW0001009:** »Wenn der Markeninhaber im Widerspruchsverfahren die Benutzung der Widerspruchsmarke bestreitet und der Widersprechende (Antragsteller) zum Beweis der Benutzung Unterlagen vorlegt, beginnt die zweimonatige Frist des § 29b Abs 3 MSchG mit der Zustellung der vorgelegten Unterlagen an den Markeninhaber (Antragsgegner). Diese Frist wird nicht dadurch verlängert, dass der Widersprechende zu einem späteren Zeitpunkt weitere Unterlagen vorlegt, die dem Markeninhaber später zugestellt werden. Verfallsanträge, die außerhalb der Frist erhoben und nachgewiesen werden, bewirken keine zwingende Unterbrechung des Widerspruchsverfahrens.«
* **RS0135435:** »In markenrechtlichen Widerspruchsverfahren richtet sich die Unterbrechung zwar nach § 29b Abs 3 und 4 MSchG iVm § 190 ZPO, die Zulässigkeit des Rechtsmittels gegen einen Beschluss, mit dem eine Unterbrechung des Verfahrens verweigert oder eine Fortsetzung angeordnet wird, aber nicht nach § 192 Abs 2 ZPO, sondern nach § 37 MSchG iVm § 139 PatG (Rekurs) bzw § 38 MSchG iVm § 62 AußStrG iVm § 140 Abs 2 PatG (Revisionsrekurs).«
* **RW0000810:** »Im Widerspruchsverfahren ist wegen des ausdrücklichen Zitats in § 29a Abs 1 MSchG ausschließlich auf die Voraussetzungen des § 30 Abs 1 MSchG abzustellen; die in § 30 Abs 2 (oder analog in § 10 Abs 2) MSchG genannten Tatbestände (Bekanntheit der Widerspruchsmarke) haben außer Betracht zu bleiben [unbekämpft gebliebene Entscheidung, gegen die der Revisionsrekurs zugelassen war; beachte aber 4 Ob 189/14v, 16.12.2014].«
* Im Volltext gelesen: **4Ob189/14v** (OGH 2014) sagt wie RW0000810, dass der Schutz der bekannten Marke im Widerspruch nicht
  geltend gemacht werden kann. Beide betreffen die frühere Fassung: § 29a Abs 1 nennt seit 14. Jänner 2019 auch § 30 Abs 2. **4Ob176/24x**
  (OGH 2025, Unterbrechung bei Angriff auf eine streitverfangene Marke).

## Gebühren

Die Patentamtsgebühren-Valorisierungsverordnung 2014 (patentamt.at) erhöht 150 auf 156 und 210 auf 219 Euro; das RIS zeigt die alten
Beträge. Die Gebührenseite des Patentamts (gelesen am 31. Dezember 2026) verlangt für den Widerspruch 230 Euro samt Schriftengebühr, 219
für die mündliche Verhandlung und 661 Euro je Antrag an die Nichtigkeitsabteilung. **Lesart:** Die erhöhten Beträge gelten weiter.

## Geltung

Widerspruch gibt es nur gegen seit dem 1. Juli 2010 veröffentlichte Marken (§ 77b Abs 1); die heutige Fassung von § 29a Abs 1 gilt seit dem
14. Jänner 2019 (§ 81c Abs 1), für frühere Veröffentlichungen antwortet das Modul offen.

## Spannungen

* § 29b Abs 3 Satz 1 verlangt den Nachweis, wenn der Widerspruch auf eine „seit mehr als fünf Jahren registrierte Marke“ gestützt ist; § 33a Abs 1a und Art 16 und
  44 Richtlinie (EU) 2015/2436 zählen erst ab dem Ende des Widerspruchsverfahrens. Im Zwischenraum ist `benutzungsnachweisNoetig` offen.

## Zweifel

* Für die Widerspruchsfrist und die Frist des § 29b Abs 3 Satz 3 wird Art 5 EuFrÜb angewendet (die Regel des Projekts für materielle
  Fristen); ob er beim Karfreitag verschiebt, ist offen.
* § 29b Abs 3a: Bei einem weiteren Antrag sind beide Lesarten gerechnet (sechs Monate ab dem ersten Antrag oder insgesamt).
* Internationale Marken: Ob die drei Monate ab dem Ersten am letzten Tag des dritten Monats oder am Ersten des vierten enden, ist offen.

## Nicht modelliert

* @nicht-modelliert 10002180/p29a/abs1a/satz4: Umfang des Widerspruchs (Teil oder alle Waren) ändert am Ergebnis je Ware nichts; die Eingaben gelten je Ware
* @nicht-modelliert 10002180/p29a/abs3/satz2: Schriftform und zweite Ausfertigung: Formvorschrift, deren Verletzung im Gesetz keine eigene Folge hat
* @nicht-modelliert 10002180/p29a/abs3/satz3: Entfall der zweiten Ausfertigung bei elektronischer Einreichung, gehört zur Formvorschrift des Satzes 2
* @nicht-modelliert 10002180/p29a/abs6: Vorbehalt: der Antrag an die Nichtigkeitsabteilung bleibt möglich; gerechnet in `Loeschung`, ohne eigene Voraussetzung
* @nicht-modelliert 10002180/p29b/abs1/satz1: angemessene, verlängerbare Äußerungsfrist wird vom Patentamt gesetzt; `widerspruchErfolg` nimmt ihre Einhaltung als Eingabe
* @nicht-modelliert 10002180/p29b/abs1/satz4: Verweis auf die Anfechtungsvorschriften; die Rechtsmittel stehen in `Verfahren.rechtsmittel`
* @nicht-modelliert 10002180/p29b/abs2/satz1: Verfahrensleitung des Patentamts ohne prüfbare Voraussetzung
* @nicht-modelliert 10002180/p29b/abs2/satz3: freie Beweiswürdigung, keine rechenbare Regel
* @nicht-modelliert 10002180/p29b/abs3/satz2: Zustellung der Unterlagen; ihr Zeitpunkt ist Eingabe von `zwingendeUnterbrechung`
* @nicht-modelliert 10002180/p29b/abs4/satz1: Unterbrechung nach Ermessen („kann“, RW0000863); kein Ja oder Nein aus dem Gesetz
* @nicht-modelliert 10002180/p29b/abs4/satz2: Vorprüfung bei mehreren Widersprüchen, Ermessen des Patentamts
* @nicht-modelliert 10002180/p29b/abs5: Rückwirkung der Aufhebung; `Verfall.wirkung` rechnet sie in der Gruppe der Nichtigkeit
* @nicht-modelliert 10002180/p29c/abs1: Leitung der mündlichen Verhandlung und Protokoll: Verfahrensablauf ohne prüfbare Rechtsfolge
* @nicht-modelliert 10002180/p29c/abs2: Verweis auf das Gebührenanspruchsgesetz für Zeugen und Sachverständige, eigenes Gesetz
* @nicht-modelliert 10002180/p29c/abs3/satz1: Eintragung des Fristbeginns ins Register; der Beginn ist Eingabe von `Verfall.schonfristBeginn`
* @nicht-modelliert 10002180/p29c/abs3/satz2: Ruhensanzeige als Beendigung; in `Verfall.schonfristBeginn` als Eingabe `Widerspruchsstand.erledigt` beschrieben

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29a, 29b, 29c MSchG 1970, §§ 23, 28 PAG, OGH RS0134135 | `marken_widerspruchsfrist_beispiele`, `widerspruchsfrist_international_beispiele`, `recht_und_einbringung_beispiele`, `verfahren_im_widerspruch_beispiele`

namespace AustrianLawLean.MarkSchG.Widerspruch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.MarkSchG.Schutzdauer (letzterTagMonat)
open AustrianLawLean.MarkSchG.Verfall (schonfristVorbei)

/-- Beginn der heutigen Fassung von § 29a Abs 1 (§ 81c Abs 1). -/
def neuesWiderspruchsrecht : Datum := ⟨2019, 1, 14⟩

/-- Lage einer Eingabe zur Widerspruchsfrist. -/
inductive Fristlage where
  /-- Vor dem Beginn der Frist. -/
  | zuFrueh
  | fristgerecht
  | verspaetet
  | offen
  deriving DecidableEq, Repr

private def Fristlage.aus : Wertung → Fristlage
  | .ja => .fristgerecht
  | .nein => .verspaetet
  | .offen => .offen

/-- Das Ende einer in Monaten bemessenen Frist vor der Rechtsabteilung nach Art 5 EuFrÜb: Samstag, Sonntag und Feiertag verschieben auf
    den nächsten Werktag, beim Karfreitag ist es offen. -/
def monatsfristEnde (rechnerisch : Datum) : Ende := Regel.art5.ende (argKalender .offen) rechnerisch.toTag

/-- § 29a Abs 1 Satz 1 und Abs 3 Satz 1: Drei Monate ab dem Tag der Veröffentlichung der Registrierung; der Widerspruch muss spätestens am
    letzten Tag eingelangt sein. Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, gilt der nächste Werktag (Art 5 EuFrÜb), beim
    Karfreitag offen. Veröffentlichungen vor dem 14. Jänner 2019 bleiben offen (andere Fassung).
    @key 10002180/p29a/abs1/satz1
    @key 10002180/p29a/abs3/satz1 -/
def widerspruchsfrist (veroeffentlicht eingelangt : Datum) : Fristlage :=
  if Datum.lt veroeffentlicht neuesWiderspruchsrecht then .offen
  else if Datum.lt eingelangt veroeffentlicht then .zuFrueh
  else Fristlage.aus ((monatsfristEnde (veroeffentlicht.plusMonate 3)).rechtzeitig eingelangt.toTag)

/-- § 29a Abs 2: Bei internationalen Marken tritt das Veröffentlichungsblatt der WIPO an die Stelle; die Frist beginnt am Ersten des Monats
    nach dem Ausgabemonat (`jahr`, `monat`). Ob sie am letzten Tag des dritten Monats oder erst am Ersten des vierten endet, ist offen
    (Lesart); auf beide Enden wird Art 5 EuFrÜb angewendet.
    @key 10002180/p29a/abs2/satz1
    @key 10002180/p29a/abs2/satz2 -/
def widerspruchsfristInternational (jahr monat : Nat) (eingelangt : Datum) : Fristlage :=
  let beginn : Datum := Datum.plusMonate ⟨jahr, monat, 1⟩ 1
  let frueh := letzterTagMonat (beginn.plusMonate 2)
  let spaet := beginn.plusMonate 3
  if Datum.lt beginn neuesWiderspruchsrecht || monat == 0 || 12 < monat then .offen
  else if Datum.lt eingelangt beginn then .zuFrueh
  else Fristlage.aus ((Ende.aus (monatsfristEnde frueh).frueh (monatsfristEnde spaet).spaet).rechtzeitig eingelangt.toTag)

/-- Worauf jemand einen Widerspruch stützen will. -/
inductive Recht where
  /-- Ältere Marke, § 30 Abs 1 oder 2 (auch die bekannte Marke). -/
  | aeltereMarke
  /-- Notorisch bekannte Marke (Art 6bis PVÜ); Bekanntheit am Anmelde- oder Prioritätstag. -/
  | notorisch (bekanntAmPrioritaetstag : Wertung)
  /-- Ursprungsbezeichnung oder geografische Angabe (§ 32a). -/
  | herkunftsangabe
  /-- Nicht registriertes Zeichen (§ 31). -/
  | unregistriertesZeichen
  /-- Name oder Firma (§ 32). -/
  | unternehmenskennzeichen
  /-- Werk (§ 32b) oder Muster (§ 32c). -/
  | werkOderMuster
  deriving DecidableEq, Repr

/-- § 29a Abs 1 Satz 2, Abs 1a: Taugt das Recht für einen Widerspruch? Nur ältere Marken, notorisch bekannte Marken und
    Herkunftsangaben; mehrere Rechte nur, wenn sie demselben Inhaber gehören (`gleicherInhaber`, bei einem Recht `.ja`). Geprüft wird nur
    die Art des Rechts, nicht ob es älter ist oder ob Gleichheit, Verwechslungsgefahr oder Bekanntheit vorliegen (§ 30 Abs 1 und 2,
    `Loeschung.Antrag30.grund`).
    @key 10002180/p29a/abs1/satz2
    @key 10002180/p29a/abs1a/satz1
    @key 10002180/p29a/abs1a/satz2
    @key 10002180/p29a/abs1a/satz3 -/
def rechtTaugt (r : Recht) (gleicherInhaber : Wertung) : Wertung :=
  und gleicherInhaber
    (match r with
     | .aeltereMarke | .herkunftsangabe => .ja
     | .notorisch w => w
     | .unregistriertesZeichen | .unternehmenskennzeichen | .werkOderMuster => .nein)

/-- § 29a Abs 3 und 4: Gilt der Widerspruch als eingebracht? Er muss begründet in der Frist einlangen und die Gebühr in der Frist
    veranlasst sein (`gebuehrInDerFrist`), sonst gilt er als nicht eingebracht. Eine Wiedereinsetzung gibt es nicht (Abs 5). Ein zweites
    Exemplar (Abs 3 Satz 2 und 3) ist nicht gerechnet.
    @key 10002180/p29a/abs4
    @key 10002180/p29a/abs5 -/
def widerspruchEingebracht (lage : Fristlage) (begruendet gebuehrInDerFrist : Wertung) : Wertung :=
  match lage with
  | .zuFrueh => .offen
  | .verspaetet => .nein
  | .fristgerecht => und begruendet gebuehrInDerFrist
  | .offen => und .offen (und begruendet gebuehrInDerFrist)

/-- § 29b Abs 3 Satz 1: Muss der Widersprechende die Benutzung glaubhaft machen? Nur, wenn der Inhaber es in der Frist verlangt und die
    Widerspruchsmarke am Anmelde- oder Prioritätstag der jüngeren seit mehr als fünf Jahren registriert war. Liegt da noch die Schonfrist
    (`schonfristBeginn` nach `Verfall.schonfristBeginn`; `none`: Widerspruchsverfahren der älteren Marke läuft), ist es offen: Der Wortlaut
    zählt ab der Registrierung, Art 16 und 44 Richtlinie (EU) 2015/2436 erst ab dem Ende des Widerspruchsverfahrens.
    @key 10002180/p29b/abs3/satz1 -/
def benutzungsnachweisNoetig (registriertAm prioJuengere : Datum) (schonfristBeginn : Option Datum) (verlangtInDerFrist : Bool) : Wertung :=
  if !verlangtInDerFrist || !Datum.lt (registriertAm.plusJahre 5) prioJuengere then .nein
  else match schonfristBeginn with
  | none => .offen
  | some b => if schonfristVorbei b prioJuengere = .ja then .ja else .offen

/-- § 29b Abs 1 und 3: Wird die Marke aufgehoben? Ohne Äußerung des Inhabers in der Frist antragsgemäß (Abs 1 Satz 3). Mit Äußerung,
    wenn der Widerspruchsgrund besteht und, falls ein Nachweis nötig ist, die Benutzung glaubhaft ist (nur für die benutzten Waren,
    Abs 3 Satz 4). Andere Einwände, etwa fehlende Unterscheidungskraft der älteren Marke, zählen im Widerspruch nicht (RS0134135,
    RW0000891).
    @key 10002180/p29b/abs1/satz2
    @key 10002180/p29b/abs1/satz3
    @key 10002180/p29b/abs3/satz4 -/
def widerspruchErfolg (aeusserungInDerFrist grundBesteht nachweisNoetig glaubhaft : Wertung) : Wertung :=
  oder (nicht aeusserungInDerFrist) (und grundBesteht (oder (nicht nachweisNoetig) glaubhaft))

/-- § 29b Abs 3 Satz 3: Muss das Verfahren unterbrochen werden, weil der Inhaber gegen die Widerspruchsmarke einen Verfallsantrag
    gestellt hat? Binnen zwei Monaten ab Zustellung der Unterlagen (spätere Unterlagen verlängern nicht, RW0001009) und in angemessener
    Frist nachgewiesen (`nachgewiesen`). Ein Antrag vor der Zustellung der Unterlagen ist offen: Der Satz nennt nur das Ende der Frist.
    @key 10002180/p29b/abs3/satz3 -/
def zwingendeUnterbrechung (zugestellt antragAm : Datum) (nachgewiesen : Wertung) : Wertung :=
  if Datum.lt antragAm zugestellt then und .offen nachgewiesen
  else und ((monatsfristEnde (zugestellt.plusMonate 2)).rechtzeitig antragAm.toTag) nachgewiesen

/-- § 29b Abs 3a: Ende der Frist für eine gütliche Einigung (frühestes und spätestes): auf gemeinsamen Antrag vor Ablauf der Äußerungs-
    oder Stellungnahmefrist, „insgesamt maximal sechs Monaten ab dem Antragszeitpunkt“; die offenen Fristen enden gleichzeitig. `frueher`:
    Tag des ersten Antrags und die damals gewährten Monate. Bei einem weiteren Antrag sagt das Gesetz nicht, ob die sechs Monate ab dem
    ersten Antrag laufen oder ob insgesamt sechs Monate gewährt werden können: beide Lesarten. Sonst `none` (dieser Absatz gibt dann
    nichts).
    @key 10002180/p29b/abs3a/satz1
    @key 10002180/p29b/abs3a/satz2 -/
def einigungsfristBis (antragAm : Datum) (gemeinsam vorFristablauf : Bool) (monate : Nat) (frueher : Option (Datum × Nat)) :
    Option (Datum × Datum) :=
  if !(gemeinsam && vorFristablauf) then none
  else match frueher with
  | none => some (antragAm.plusMonate (min monate 6), antragAm.plusMonate (min monate 6))
  | some (erster, gewaehrt) =>
    if 6 ≤ gewaehrt then none
    else
      let gesamt := antragAm.plusMonate (min monate (6 - gewaehrt))
      let abErstem := if Datum.lt (erster.plusMonate 6) (antragAm.plusMonate monate) then erster.plusMonate 6
        else antragAm.plusMonate monate
      some (if Datum.lt gesamt abErstem then (gesamt, abErstem) else (abErstem, gesamt))

/-- § 29b Abs 6: Ereignisse während eines Widerspruchsverfahrens. -/
inductive Ereignis where
  | angegriffeneRechtskraeftigAufgehobenOderVerweigert
  /-- Gelöscht durch die Nichtigkeitsabteilung mit Wirkung ab Schutzbeginn. -/
  | angegriffeneNichtig
  /-- Gelöscht mit Wirkung für die Zukunft (etwa Verzicht). -/
  | angegriffeneFuerDieZukunftGeloescht
  /-- Die widerspruchsbegründende Anmeldung wird nicht registriert, oder das ältere Recht verliert seinen Schutz für Österreich. -/
  | aelteresRechtFaelltWeg
  deriving DecidableEq, Repr

/-- § 29b Abs 6: Gilt das Verfahren als erledigt (im Umfang des Ereignisses)? Bei einer Löschung nur für die Zukunft sagt der Absatz
    nichts.
    @key 10002180/p29b/abs6/satz1
    @key 10002180/p29b/abs6/satz2 -/
def widerspruchErledigt : Ereignis → Wertung
  | .angegriffeneRechtskraeftigAufgehobenOderVerweigert | .angegriffeneNichtig | .aelteresRechtFaelltWeg => .ja
  | .angegriffeneFuerDieZukunftGeloescht => .offen

/-- § 29b Abs 2 Satz 2: Muss eine mündliche Verhandlung anberaumt werden? Auf Antrag ja; von Amts wegen, wenn für erforderlich gehalten.
    @key 10002180/p29b/abs2/satz2 -/
def muendlicheVerhandlung (parteiBeantragt : Bool) (fuerErforderlichGehalten : Wertung) : Wertung :=
  oder (ofBool parteiBeantragt) fuerErforderlichGehalten

/-! ## Gebühren -/

/-- § 23 Patentamtsgebührengesetz (150 Euro) in der erhöhten Höhe von 156 Euro, dazu 74 Euro Schriftengebühr (§ 14 TP 10
    Gebührengesetz): zusammen 230 Euro (Cent).
    @key 20003819/p23/t1 -/
def widerspruchsgebuehrCent : Nat := 15600 + 7400

/-- § 28 Abs 1 Z 1 Patentamtsgebührengesetz: 320 Euro je Marke vor der Nichtigkeitsabteilung, dazu 341 Euro Schriftengebühr je Antrag
    (§ 14 TP 10 Gebührengesetz) (Cent).
    @key 20003819/p28/abs1/z1
    @key 20003819/p28/abs2 -/
def nichtigkeitsantragCent (marken : Nat) : Nat := 32000 * marken + 34100

/-- § 28 Abs 1 Z 1: Antrag auf mündliche Verhandlung vor der Rechtsabteilung, erhöht von 210 auf 219 Euro (Cent).
    @key 20003819/p28/abs1/z1 -/
def muendlicheVerhandlungCent : Nat := 21900

/-- Veröffentlicht am 20. Jänner 2027: letzter Tag 20. April 2027; die Frist der Veröffentlichung vom 20. November 2026 endet am Montag,
    22. Februar 2027; fällt das Ende auf den Karfreitag (26. März 2027), ist der folgende Dienstag offen. -/
theorem marken_widerspruchsfrist_beispiele :
    widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 20⟩ = .fristgerecht ∧ widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 21⟩ = .verspaetet ∧
    widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 1, 20⟩ = .fristgerecht ∧ widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 1, 19⟩ = .zuFrueh ∧
    widerspruchsfrist ⟨2026, 11, 20⟩ ⟨2027, 2, 22⟩ = .fristgerecht ∧ widerspruchsfrist ⟨2026, 11, 20⟩ ⟨2027, 2, 23⟩ = .verspaetet ∧
    widerspruchsfrist ⟨2026, 12, 26⟩ ⟨2027, 3, 26⟩ = .fristgerecht ∧ widerspruchsfrist ⟨2026, 12, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧
    widerspruchsfrist ⟨2026, 12, 26⟩ ⟨2027, 3, 31⟩ = .verspaetet ∧
    widerspruchsfrist ⟨2019, 1, 13⟩ ⟨2019, 1, 20⟩ = .offen ∧ widerspruchsfrist ⟨2019, 1, 14⟩ ⟨2019, 1, 20⟩ = .fristgerecht := by
  decide +kernel

theorem widerspruchsfrist_international_beispiele :
    widerspruchsfristInternational 2027 1 ⟨2027, 4, 30⟩ = .fristgerecht ∧
    widerspruchsfristInternational 2027 1 ⟨2027, 5, 3⟩ = .offen ∧
    widerspruchsfristInternational 2027 1 ⟨2027, 5, 4⟩ = .verspaetet ∧
    widerspruchsfristInternational 2027 1 ⟨2027, 1, 31⟩ = .zuFrueh ∧
    widerspruchsfristInternational 2027 1 ⟨2027, 2, 1⟩ = .fristgerecht ∧
    widerspruchsfristInternational 2027 0 ⟨2027, 2, 1⟩ = .offen ∧ widerspruchsfristInternational 2027 13 ⟨2028, 2, 1⟩ = .offen ∧
    widerspruchsfristInternational 2027 12 ⟨2028, 1, 3⟩ = .fristgerecht ∧
    widerspruchsfristInternational 2018 11 ⟨2019, 1, 7⟩ = .offen := by decide +kernel

theorem recht_und_einbringung_beispiele :
    rechtTaugt .aeltereMarke .ja = .ja ∧ rechtTaugt .herkunftsangabe .ja = .ja ∧ rechtTaugt (.notorisch .ja) .ja = .ja ∧
    rechtTaugt (.notorisch .nein) .ja = .nein ∧ rechtTaugt .aeltereMarke .nein = .nein ∧ rechtTaugt .unternehmenskennzeichen .ja = .nein ∧
    rechtTaugt .unregistriertesZeichen .ja = .nein ∧ rechtTaugt .werkOderMuster .ja = .nein ∧
    widerspruchEingebracht .fristgerecht .ja .ja = .ja ∧ widerspruchEingebracht .fristgerecht .ja .nein = .nein ∧
    widerspruchEingebracht .fristgerecht .nein .ja = .nein ∧ widerspruchEingebracht .verspaetet .ja .ja = .nein ∧
    widerspruchEingebracht .offen .ja .ja = .offen ∧ widerspruchEingebracht .offen .ja .nein = .nein ∧
    widerspruchEingebracht .zuFrueh .ja .ja = .offen := by decide

theorem verfahren_im_widerspruch_beispiele :
    benutzungsnachweisNoetig ⟨2020, 5, 4⟩ ⟨2025, 5, 4⟩ (some ⟨2020, 8, 4⟩) true = .nein ∧
    benutzungsnachweisNoetig ⟨2020, 5, 4⟩ ⟨2025, 5, 5⟩ (some ⟨2020, 8, 4⟩) true = .offen ∧
    benutzungsnachweisNoetig ⟨2020, 5, 4⟩ ⟨2025, 8, 4⟩ (some ⟨2020, 8, 4⟩) true = .offen ∧
    benutzungsnachweisNoetig ⟨2020, 5, 4⟩ ⟨2025, 8, 5⟩ (some ⟨2020, 8, 4⟩) true = .ja ∧
    benutzungsnachweisNoetig ⟨2010, 1, 1⟩ ⟨2025, 5, 5⟩ none true = .offen ∧
    benutzungsnachweisNoetig ⟨2010, 1, 1⟩ ⟨2025, 5, 5⟩ (some ⟨2010, 4, 1⟩) false = .nein ∧
    widerspruchErfolg .nein .nein .ja .nein = .ja ∧ widerspruchErfolg .ja .nein .nein .ja = .nein ∧
    widerspruchErfolg .ja .ja .nein .nein = .ja ∧ widerspruchErfolg .ja .ja .ja .nein = .nein ∧
    widerspruchErfolg .ja .ja .ja .ja = .ja ∧ widerspruchErfolg .ja .ja .offen .ja = .ja ∧
    widerspruchErfolg .ja .ja .offen .nein = .offen ∧ widerspruchErfolg .offen .ja .ja .ja = .ja ∧
    widerspruchErfolg .offen .nein .nein .ja = .offen ∧
    zwingendeUnterbrechung ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ .ja = .ja ∧ zwingendeUnterbrechung ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ .ja = .nein ∧
    zwingendeUnterbrechung ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ .ja = .ja ∧ zwingendeUnterbrechung ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ .ja = .offen ∧
    zwingendeUnterbrechung ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ .nein = .nein ∧
    zwingendeUnterbrechung ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ .nein = .nein := by decide +kernel

theorem einigung_und_erledigung_beispiele :
    einigungsfristBis ⟨2027, 1, 4⟩ true true 6 none = some (⟨2027, 7, 4⟩, ⟨2027, 7, 4⟩) ∧
    einigungsfristBis ⟨2027, 1, 4⟩ true true 9 none = some (⟨2027, 7, 4⟩, ⟨2027, 7, 4⟩) ∧
    einigungsfristBis ⟨2027, 1, 4⟩ true true 2 none = some (⟨2027, 3, 4⟩, ⟨2027, 3, 4⟩) ∧
    einigungsfristBis ⟨2027, 1, 4⟩ false true 6 none = none ∧ einigungsfristBis ⟨2027, 1, 4⟩ true false 6 none = none ∧
    einigungsfristBis ⟨2027, 5, 4⟩ true true 4 (some (⟨2027, 1, 4⟩, 4)) = some (⟨2027, 7, 4⟩, ⟨2027, 7, 4⟩) ∧
    einigungsfristBis ⟨2027, 3, 4⟩ true true 4 (some (⟨2027, 1, 4⟩, 2)) = some (⟨2027, 7, 4⟩, ⟨2027, 7, 4⟩) ∧
    einigungsfristBis ⟨2027, 7, 4⟩ true true 2 (some (⟨2027, 1, 4⟩, 2)) = some (⟨2027, 7, 4⟩, ⟨2027, 9, 4⟩) ∧
    einigungsfristBis ⟨2027, 2, 4⟩ true true 2 (some (⟨2027, 1, 4⟩, 5)) = some (⟨2027, 3, 4⟩, ⟨2027, 4, 4⟩) ∧
    einigungsfristBis ⟨2027, 2, 4⟩ true true 2 (some (⟨2027, 1, 4⟩, 6)) = none ∧
    einigungsfristBis ⟨2027, 5, 4⟩ true true 3 (some (⟨2027, 1, 4⟩, 1)) = some (⟨2027, 7, 4⟩, ⟨2027, 8, 4⟩) ∧
    einigungsfristBis ⟨2027, 4, 20⟩ true true 2 (some (⟨2027, 1, 4⟩, 1)) = some (⟨2027, 6, 20⟩, ⟨2027, 6, 20⟩) ∧
    widerspruchErledigt .angegriffeneNichtig = .ja ∧ widerspruchErledigt .aelteresRechtFaelltWeg = .ja ∧
    widerspruchErledigt .angegriffeneRechtskraeftigAufgehobenOderVerweigert = .ja ∧
    widerspruchErledigt .angegriffeneFuerDieZukunftGeloescht = .offen ∧
    muendlicheVerhandlung true .nein = .ja ∧ muendlicheVerhandlung false .nein = .nein ∧ muendlicheVerhandlung false .ja = .ja ∧
    widerspruchsgebuehrCent = 23000 ∧ nichtigkeitsantragCent 1 = 66100 ∧ nichtigkeitsantragCent 2 = 98100 ∧
    muendlicheVerhandlungCent = 21900 := by decide +kernel

end AustrianLawLean.MarkSchG.Widerspruch
